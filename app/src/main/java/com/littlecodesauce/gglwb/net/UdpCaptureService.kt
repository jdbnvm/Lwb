package com.littlecodesauce.gglwb.net

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.provider.MediaStore
import android.widget.Toast
import androidx.core.app.NotificationCompat
import com.littlecodesauce.gglwb.MainActivity
import com.littlecodesauce.gglwb.engine.Shell
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import java.io.BufferedReader
import java.io.DataOutputStream
import java.io.File
import java.io.FileOutputStream
import java.io.InputStreamReader
import java.io.OutputStream
import java.net.InetAddress
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** 单条 UDP 报文（payloadHexPreview 为负载前若干字节的十六进制） */
data class UdpPacket(
    val timeMs: Long,
    val srcIp: String,
    val srcPort: Int,
    val dstIp: String,
    val dstPort: Int,
    val length: Int,
    val payloadHexPreview: String
)

/** 抓包运行状态与统计 */
data class CaptureState(
    val running: Boolean = false,
    val packets: List<UdpPacket> = emptyList(),
    val total: Long = 0L,
    val bytes: Long = 0L,
    val pcapPath: String? = null,
    val error: String? = null
)

/**
 * UDP 抓包状态中心：持有过滤条件、pcap 文件写入器与 UI 可观察状态。
 * 抓包进程由 [UdpCaptureService] 通过 su 启动。
 */
object UdpCaptureHub {

    private const val MAX_UI_PACKETS = 500
    private const val PCAP_SNAPLEN = 262144
    private const val PCAP_MAGIC = 0xa1b2c3d4.toInt()

    private val _state = MutableStateFlow(CaptureState())
    val state: StateFlow<CaptureState> = _state.asStateFlow()

    @Volatile var uid: Int? = null
        private set
    @Volatile var pid: Int? = null
        private set
    @Volatile var fd: Int? = null
        private set
    @Volatile var localPort: Int? = null
        private set
    @Volatile var remotePort: Int? = null
        private set

    private var pcapFile: File? = null
    private var pcapOut: FileOutputStream? = null

    /** 抓包会话代次，避免旧服务实例销毁时误关新会话的 pcap */
    private var generation = 0L

    /** 本地端口 -> 所属 uid（来自 /proc/net/udp、udp6） */
    private var portUid: Map<Int, Int> = emptyMap()

    /** 由 pid/fd 反查出的本地端口 */
    private var fdPorts: Set<Int> = emptySet()

    @Synchronized
    fun start(
        context: Context,
        uid: Int?,
        pid: Int?,
        fd: Int?,
        localPort: Int?,
        remotePort: Int?
    ) {
        stop(context)
        generation += 1L
        val dir = (context.getExternalFilesDir(null) ?: context.filesDir).also { it.mkdirs() }
        val stamp = SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(Date())
        val file = File(dir, "udp_capture_$stamp.pcap")
        val out = FileOutputStream(file)
        writePcapHeader(out)
        pcapFile = file
        pcapOut = out

        this.uid = uid
        this.pid = pid
        this.fd = fd
        this.localPort = localPort
        this.remotePort = remotePort
        portUid = emptyMap()
        fdPorts = emptySet()

        _state.value = CaptureState(
            running = true,
            packets = emptyList(),
            total = 0L,
            bytes = 0L,
            pcapPath = file.absolutePath,
            error = null
        )
        UdpCaptureService.start(context, generation, uid, pid, fd, localPort, remotePort)
    }

    @Synchronized
    fun stop(context: Context) {
        UdpCaptureService.stop(context)
        finishSession()
    }

    @Synchronized
    fun clear() {
        _state.update { it.copy(packets = emptyList(), total = 0L, bytes = 0L) }
    }

    @Synchronized
    internal fun finishSession(error: String? = null, generation: Long = this.generation) {
        if (generation > 0L && generation != this.generation) return
        runCatching { pcapOut?.flush() }
        runCatching { pcapOut?.close() }
        pcapOut = null
        _state.update {
            it.copy(running = false, error = error ?: it.error)
        }
    }

    @Synchronized
    internal fun reportError(message: String) {
        _state.update { it.copy(error = message) }
    }

    @Synchronized
    internal fun configure(uid: Int?, pid: Int?, fd: Int?, localPort: Int?, remotePort: Int?) {
        this.uid = uid
        this.pid = pid
        this.fd = fd
        this.localPort = localPort
        this.remotePort = remotePort
    }

    /** 按当前过滤条件刷新 uid / fd 对应的本地端口集合（供抓包线程周期调用） */
    @Synchronized
    fun refreshFilters() {
        val wantedUid = uid
        if (wantedUid != null && wantedUid >= 0) {
            val map = HashMap<Int, Int>()
            for (path in listOf("/proc/net/udp", "/proc/net/udp6")) {
                runCatching {
                    val text = Shell.readFile(path)
                    if (text.isBlank()) return@runCatching
                    text.lineSequence().drop(1).forEach { line ->
                        val cols = line.trim().split(Regex("\\s+"))
                        if (cols.size < 8) return@forEach
                        val local = cols[1]
                        val portHex = local.substringAfterLast(':', "")
                        val port = portHex.toIntOrNull(16) ?: return@forEach
                        val owner = cols[7].toIntOrNull() ?: return@forEach
                        map[port] = owner
                    }
                }
            }
            portUid = map
        } else {
            portUid = emptyMap()
        }

        val wantedPid = pid
        val wantedFd = fd
        if (wantedPid != null && wantedPid > 0 && wantedFd != null && wantedFd >= 0) {
            val inode = runCatching { resolveSocketInode(wantedPid, wantedFd) }.getOrNull()
            if (inode == null) {
                reportError("无法解析 /proc/$wantedPid/fd/$wantedFd 的 socket inode，FD 过滤未生效")
                fdPorts = emptySet()
            } else {
                val ports = HashSet<Int>()
                for (path in listOf("/proc/net/udp", "/proc/net/udp6")) {
                    runCatching {
                        val text = Shell.readFile(path)
                        if (text.isBlank()) return@runCatching
                        text.lineSequence().drop(1).forEach { line ->
                            val cols = line.trim().split(Regex("\\s+"))
                            if (cols.size < 10) return@forEach
                            if (cols[9] != inode) return@forEach
                            val port = cols[1].substringAfterLast(':', "").toIntOrNull(16) ?: return@forEach
                            ports.add(port)
                        }
                    }
                }
                fdPorts = ports
                if (ports.isEmpty()) {
                    reportError("在 /proc/net/udp(6) 中未找到 inode=$inode 对应的本地端口，FD 过滤未生效")
                }
            }
        } else {
            fdPorts = emptySet()
        }
    }

    private fun resolveSocketInode(pid: Int, fd: Int): String? {
        val result = Shell.runAs("readlink /proc/$pid/fd/$fd")
        val link = result.out.joinToString("").trim()
        val match = Regex("""socket:\[(\d+)]""").find(link) ?: return null
        return match.groupValues[1]
    }

    /** 解析抓包进程输出的一行；返回 null 表示格式不符或被过滤 */
    @Synchronized
    internal fun parseAndFilter(line: String, nowMs: Long): Pair<UdpPacket, ByteArray>? {
        val trimmed = line.trim()
        if (trimmed.isEmpty()) return null
        val parts = trimmed.split(' ')
        if (parts.size != 3) return null
        val timeMs = parts[0].toLongOrNull() ?: nowMs
        val frameLen = parts[1].toIntOrNull() ?: return null
        val hex = parts[2]
        if (hex.length != frameLen * 2) return null
        val frame = ByteArray(frameLen)
        for (i in 0 until frameLen) {
            val hi = Character.digit(hex[i * 2], 16)
            val lo = Character.digit(hex[i * 2 + 1], 16)
            if (hi < 0 || lo < 0) return null
            frame[i] = ((hi shl 4) or lo).toByte()
        }
        val packet = parseFrame(frame, timeMs) ?: return null
        if (!accept(packet)) return null
        return packet to frame
    }

    private fun accept(packet: UdpPacket): Boolean {
        val lp = localPort
        val rp = remotePort
        if (lp != null || rp != null) {
            val hit = (lp != null && (packet.srcPort == lp || packet.dstPort == lp)) ||
                (rp != null && (packet.srcPort == rp || packet.dstPort == rp))
            if (!hit) return false
        }
        val wantedUid = uid
        if (wantedUid != null && wantedUid >= 0) {
            if (portUid[packet.srcPort] != wantedUid) return false
        }
        val wantedFd = fd
        if (wantedFd != null && wantedFd >= 0 && fdPorts.isNotEmpty()) {
            if (packet.srcPort !in fdPorts) return false
        }
        return true
    }

    private fun parseFrame(frame: ByteArray, timeMs: Long): UdpPacket? {
        if (frame.size < 14) return null
        var off = 14
        var etherType = u16(frame, 12)
        if (etherType == 0x8100 || etherType == 0x88A8) {
            if (frame.size < 18) return null
            etherType = u16(frame, 16)
            off = 18
        }
        return when (etherType) {
            0x0800 -> parseIpv4(frame, off, timeMs)
            0x86DD -> parseIpv6(frame, off, timeMs)
            else -> null
        }
    }

    private fun parseIpv4(frame: ByteArray, off: Int, timeMs: Long): UdpPacket? {
        if (frame.size < off + 20) return null
        if ((frame[off].toInt() ushr 4) != 4) return null
        val ihl = (frame[off].toInt() and 0x0f) * 4
        if (ihl < 20 || frame.size < off + ihl + 8) return null
        if ((frame[off + 9].toInt() and 0xff) != 17) return null
        val srcIp = "${frame[off + 12].toInt() and 0xff}.${frame[off + 13].toInt() and 0xff}." +
            "${frame[off + 14].toInt() and 0xff}.${frame[off + 15].toInt() and 0xff}"
        val dstIp = "${frame[off + 16].toInt() and 0xff}.${frame[off + 17].toInt() and 0xff}." +
            "${frame[off + 18].toInt() and 0xff}.${frame[off + 19].toInt() and 0xff}"
        return buildPacket(frame, off + ihl, srcIp, dstIp, timeMs)
    }

    private fun parseIpv6(frame: ByteArray, off: Int, timeMs: Long): UdpPacket? {
        if (frame.size < off + 40) return null
        if ((frame[off].toInt() ushr 4) != 6) return null
        var next = frame[off + 6].toInt() and 0xff
        var cursor = off + 40
        for (depth in 0 until 8) {
            when (next) {
                17 -> {
                    if (frame.size < cursor + 8) return null
                    val srcIp = ipv6Text(frame, off + 8)
                    val dstIp = ipv6Text(frame, off + 24)
                    return buildPacket(frame, cursor, srcIp, dstIp, timeMs)
                }
                0, 43, 60 -> {
                    if (frame.size < cursor + 2) return null
                    val hdrNext = frame[cursor].toInt() and 0xff
                    val hdrLen = ((frame[cursor + 1].toInt() and 0xff) + 1) * 8
                    cursor += hdrLen
                    next = hdrNext
                }
                44 -> {
                    if (frame.size < cursor + 8) return null
                    next = frame[cursor].toInt() and 0xff
                    cursor += 8
                }
                else -> return null
            }
        }
        return null
    }

    private fun buildPacket(
        frame: ByteArray,
        udpOff: Int,
        srcIp: String,
        dstIp: String,
        timeMs: Long
    ): UdpPacket? {
        if (frame.size < udpOff + 8) return null
        val srcPort = u16(frame, udpOff)
        val dstPort = u16(frame, udpOff + 2)
        val udpLen = u16(frame, udpOff + 4)
        val payloadOff = udpOff + 8
        val payloadLen = (udpLen - 8).coerceAtLeast(0)
        val available = (frame.size - payloadOff).coerceAtLeast(0)
        val previewLen = minOf(payloadLen, available, 32)
        return UdpPacket(
            timeMs = timeMs,
            srcIp = srcIp,
            srcPort = srcPort,
            dstIp = dstIp,
            dstPort = dstPort,
            length = udpLen,
            payloadHexPreview = hexOf(frame, payloadOff, previewLen)
        )
    }

    private fun ipv6Text(frame: ByteArray, off: Int): String {
        val bytes = frame.copyOfRange(off, off + 16)
        return runCatching { InetAddress.getByAddress(bytes).hostAddress ?: "::" }.getOrDefault("::")
    }

    private fun u16(buf: ByteArray, off: Int): Int =
        ((buf[off].toInt() and 0xff) shl 8) or (buf[off + 1].toInt() and 0xff)

    private fun hexOf(buf: ByteArray, off: Int, len: Int): String {
        if (len <= 0) return ""
        val sb = StringBuilder(len * 2)
        for (i in 0 until len) {
            val b = buf[off + i].toInt() and 0xff
            sb.append(HEX[b ushr 4]).append(HEX[b and 0x0f])
        }
        return sb.toString()
    }

    /** 把已过滤报文写入 pcap 并更新状态 */
    @Synchronized
    internal fun record(packet: UdpPacket, frame: ByteArray) {
        val out = pcapOut ?: return
        runCatching {
            writePcapRecord(out, packet.timeMs, frame)
            out.flush()
        }.onFailure { e ->
            reportError("写入 pcap 失败: ${e.message}")
        }
        _state.update { st ->
            val list = (st.packets + packet).takeLast(MAX_UI_PACKETS)
            st.copy(packets = list, total = st.total + 1, bytes = st.bytes + packet.length)
        }
    }

    private fun writePcapHeader(out: OutputStream) {
        writeLeInt(out, PCAP_MAGIC)
        writeLeShort(out, 2)
        writeLeShort(out, 4)
        writeLeInt(out, 0)
        writeLeInt(out, 0)
        writeLeInt(out, PCAP_SNAPLEN)
        writeLeInt(out, 1) // LINKTYPE_ETHERNET
        out.flush()
    }

    private fun writePcapRecord(out: OutputStream, timeMs: Long, frame: ByteArray) {
        val sec = (timeMs / 1000L).toInt()
        val usec = ((timeMs % 1000L) * 1000L).toInt()
        writeLeInt(out, sec)
        writeLeInt(out, usec)
        writeLeInt(out, frame.size)
        writeLeInt(out, frame.size)
        out.write(frame)
    }

    private fun writeLeInt(out: OutputStream, value: Int) {
        out.write(value and 0xff)
        out.write((value ushr 8) and 0xff)
        out.write((value ushr 16) and 0xff)
        out.write((value ushr 24) and 0xff)
    }

    private fun writeLeShort(out: OutputStream, value: Int) {
        out.write(value and 0xff)
        out.write((value ushr 8) and 0xff)
    }

    /**
     * 导出 pcap：Android 10+ 复制到 MediaStore.Downloads（Download/GGLwb），
     * 低版本或 MediaStore 失败时返回原始文件。
     */
    fun exportPcap(context: Context): File? {
        val file = pcapFile ?: _state.value.pcapPath?.let { File(it) }
        if (file == null || !file.isFile || file.length() <= 0L) {
            _state.update { it.copy(error = "当前没有可导出的 pcap 文件") }
            toast(context, "没有可导出的 pcap 文件")
            return null
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val ok = runCatching { copyToDownloads(context, file) }.isSuccess
            if (ok) {
                toast(context, "已导出到 Download/GGLwb/${file.name}")
                return file
            }
            _state.update { it.copy(error = "MediaStore 导出失败，已保留原文件") }
        }
        toast(context, "已导出: ${file.absolutePath}")
        return file
    }

    private fun copyToDownloads(context: Context, file: File) {
        val resolver = context.contentResolver
        val values = ContentValues().apply {
            put(MediaStore.Downloads.DISPLAY_NAME, file.name)
            put(MediaStore.Downloads.MIME_TYPE, "application/vnd.tcpdump.pcap")
            put(MediaStore.Downloads.RELATIVE_PATH, "Download/GGLwb")
            put(MediaStore.Downloads.IS_PENDING, 1)
        }
        val collection = MediaStore.Downloads.EXTERNAL_CONTENT_URI
        val uri = resolver.insert(collection, values) ?: error("MediaStore insert 返回空")
        try {
            resolver.openOutputStream(uri)?.use { output ->
                file.inputStream().use { input -> input.copyTo(output) }
            } ?: error("无法打开 MediaStore 输出流")
            val done = ContentValues().apply { put(MediaStore.Downloads.IS_PENDING, 0) }
            resolver.update(uri, done, null, null)
        } catch (t: Throwable) {
            runCatching { resolver.delete(uri, null, null) }
            throw t
        }
    }

    private fun toast(context: Context, message: String) {
        runCatching {
            Handler(Looper.getMainLooper()).post {
                runCatching { Toast.makeText(context.applicationContext, message, Toast.LENGTH_SHORT).show() }
            }
        }
    }

    private val HEX = "0123456789abcdef".toCharArray()
}

/**
 * UDP 抓包前台服务：以 su 启动 libudp_capture.so，逐行读取抓包结果，
 * 过滤后写入 [UdpCaptureHub] 与 pcap 文件。
 */
class UdpCaptureService : Service() {

    private var process: Process? = null
    private var worker: Thread? = null
    private var sessionGeneration = -1L

    @Volatile
    private var stopping = false

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            stopCapture()
            stopSelf()
            return START_NOT_STICKY
        }
        startForegroundNotification()
        sessionGeneration = intent?.getLongExtra(EXTRA_GENERATION, -1L) ?: -1L
        val uid = intent?.getIntExtra(EXTRA_UID, -1)?.takeIf { it >= 0 }
        val pid = intent?.getIntExtra(EXTRA_PID, -1)?.takeIf { it >= 0 }
        val fd = intent?.getIntExtra(EXTRA_FD, -1)?.takeIf { it >= 0 }
        val localPort = intent?.getIntExtra(EXTRA_LOCAL_PORT, -1)?.takeIf { it >= 0 }
        val remotePort = intent?.getIntExtra(EXTRA_REMOTE_PORT, -1)?.takeIf { it >= 0 }
        startCapture(uid, pid, fd, localPort, remotePort)
        return START_STICKY
    }

    override fun onDestroy() {
        stopCapture()
        super.onDestroy()
    }

    @Synchronized
    private fun startCapture(uid: Int?, pid: Int?, fd: Int?, localPort: Int?, remotePort: Int?) {
        if (worker?.isAlive == true) return
        stopping = false
        UdpCaptureHub.configure(uid, pid, fd, localPort, remotePort)
        val gen = sessionGeneration
        worker = Thread({ runCapture(gen) }, "gg-udp-capture").apply {
            isDaemon = true
            start()
        }
    }

    private fun runCapture(gen: Long) {
        val bin = File(applicationInfo.nativeLibraryDir, "libudp_capture.so")
        if (!bin.isFile) {
            UdpCaptureHub.reportError("抓包程序缺失: ${bin.absolutePath}")
            UdpCaptureHub.finishSession(
                error = "抓包程序缺失: ${bin.absolutePath}",
                generation = gen
            )
            return
        }
        var proc: Process? = null
        try {
            // 与全局 Root 检测共用 su 候选路径，避免 "su" 不在 PATH 时误报未授权。
            val p = Shell.startRootProcess()
            if (p == null) {
                UdpCaptureHub.finishSession("未找到 su，无法以 Root 启动抓包", gen)
                return
            }
            proc = p
            process = p
            val command = "chmod 755 ${quote(bin.absolutePath)} 2>/dev/null; " +
                "exec ${quote(bin.absolutePath)}\n"
            DataOutputStream(p.outputStream).use { out ->
                out.write(command.toByteArray())
                out.flush()
            }
            UdpCaptureHub.refreshFilters()
            val unmatched = StringBuilder()
            BufferedReader(InputStreamReader(p.inputStream)).use { reader ->
                var lastRefresh = System.currentTimeMillis()
                while (true) {
                    val line = reader.readLine() ?: break
                    val now = System.currentTimeMillis()
                    if (now - lastRefresh >= 3000L) {
                        UdpCaptureHub.refreshFilters()
                        lastRefresh = now
                    }
                    val parsed = UdpCaptureHub.parseAndFilter(line, now)
                    if (parsed != null) {
                        UdpCaptureHub.record(parsed.first, parsed.second)
                    } else if (line.isNotBlank() && line.trim().split(' ').size != 3) {
                        if (unmatched.length < 400) unmatched.append(line.trim()).append('\n')
                    }
                }
            }
            val code = runCatching { p.waitFor() }.getOrDefault(-1)
            if (stopping) {
                UdpCaptureHub.finishSession(generation = gen)
            } else {
                val tail = unmatched.toString().trim()
                UdpCaptureHub.finishSession(
                    "抓包进程已退出（code=$code）" + if (tail.isNotEmpty()) ": $tail" else "",
                    gen
                )
            }
        } catch (t: Throwable) {
            UdpCaptureHub.finishSession(
                if (stopping) null else "启动抓包失败: ${t.message}",
                gen
            )
        } finally {
            runCatching { proc?.destroy() }
            process = null
        }
    }

    private fun stopCapture() {
        stopping = true
        UdpCaptureHub.finishSession(generation = sessionGeneration)
        runCatching { process?.destroy() }
        worker?.let { runCatching { it.join(800) } }
        worker = null
    }

    private fun startForegroundNotification() {
        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            nm.createNotificationChannel(
                NotificationChannel(CHANNEL_ID, "UDP 抓包", NotificationManager.IMPORTANCE_LOW)
            )
        }
        val openIntent = PendingIntent.getActivity(
            this, 0,
            Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_menu_manage)
            .setContentTitle("UDP 抓包运行中")
            .setContentText("正在按过滤条件捕获 UDP 报文")
            .setOngoing(true)
            .setContentIntent(openIntent)
            .build()
        runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                startForeground(
                    NOTIFY_ID,
                    notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC
                )
            } else {
                startForeground(NOTIFY_ID, notification)
            }
        }
    }

    private fun quote(s: String): String = "'" + s.replace("'", "'\\''") + "'"

    companion object {
        private const val CHANNEL_ID = "udp_capture"
        private const val NOTIFY_ID = 2057
        private const val ACTION_STOP = "com.littlecodesauce.gglwb.UDP_CAPTURE_STOP"
        private const val EXTRA_UID = "uid"
        private const val EXTRA_PID = "pid"
        private const val EXTRA_FD = "fd"
        private const val EXTRA_LOCAL_PORT = "local_port"
        private const val EXTRA_REMOTE_PORT = "remote_port"
        private const val EXTRA_GENERATION = "generation"

        fun start(
            context: Context,
            generation: Long,
            uid: Int?,
            pid: Int?,
            fd: Int?,
            localPort: Int?,
            remotePort: Int?
        ) {
            val intent = Intent(context, UdpCaptureService::class.java).apply {
                putExtra(EXTRA_GENERATION, generation)
                uid?.let { putExtra(EXTRA_UID, it) }
                pid?.let { putExtra(EXTRA_PID, it) }
                fd?.let { putExtra(EXTRA_FD, it) }
                localPort?.let { putExtra(EXTRA_LOCAL_PORT, it) }
                remotePort?.let { putExtra(EXTRA_REMOTE_PORT, it) }
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun stop(context: Context) {
            runCatching {
                context.stopService(Intent(context, UdpCaptureService::class.java))
            }
        }
    }
}

