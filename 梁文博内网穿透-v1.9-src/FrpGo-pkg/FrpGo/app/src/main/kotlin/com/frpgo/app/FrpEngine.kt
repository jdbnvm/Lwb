package com.frpgo.app

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

enum class EngState { STOPPED, RUNNING, ERROR }

/**
 * frpc 内核的进程管理。
 * 内核以 libfrpc.so 的形式随 APK 发布，解压在 nativeLibraryDir（可执行目录），
 * 因为 Android 10+ 禁止执行 app 私有数据目录里的文件。
 */
object FrpEngine {
    private const val MAX_LOG = 500

    var state by mutableStateOf(EngState.STOPPED)
        private set
    var starting by mutableStateOf(false)
        private set
    var connected by mutableStateOf(0)
        private set
    var startedAt by mutableStateOf(0L)
        private set
    var lastError by mutableStateOf("")
        private set
    var label by mutableStateOf("")
        private set

    val logs = mutableStateListOf<String>()

    private var proc: Process? = null
    private var gen = 0

    fun binary(ctx: Context) = File(ctx.applicationInfo.nativeLibraryDir, "libfrpc.so")

    fun isRunning(): Boolean = proc != null && state == EngState.RUNNING

    /** 启动内核。返回 null 表示发出成功，返回字符串表示错误信息。 */
    fun start(
        ctx: Context,
        server: ServerCfg,
        list: List<ProxyCfg>,
        custom: Boolean,
        customToml: String,
        keepLogs: Boolean = false,
    ): String? {
        if (proc != null) return "内核已经在运行"

        val bin = binary(ctx)
        if (!bin.exists()) return "找不到内核文件：${bin.absolutePath}"

        val text = if (custom) customToml else Toml.build(server, list)
        if (custom && text.isBlank()) return "自定义配置为空"

        val cfg = File(ctx.filesDir, "frpc.toml")
        cfg.writeText(text)

        gen++
        val g = gen
        if (!keepLogs) logs.clear()
        add("$ ${bin.absolutePath} -c ${cfg.absolutePath}")

        val pb = ProcessBuilder(bin.absolutePath, "-c", cfg.absolutePath)
        pb.directory(ctx.filesDir)
        pb.redirectErrorStream(true)
        val ca = Dns.prepare(ctx)
        pb.environment()["SSL_CERT_FILE"] = ca
        pb.environment()["HOME"] = ctx.filesDir.absolutePath

        val p = try {
            pb.start()
        } catch (e: Exception) {
            state = EngState.ERROR
            lastError = e.message ?: e.toString()
            add("启动失败：$lastError")
            return lastError
        }

        proc = p
        state = EngState.RUNNING
        starting = true
        connected = 0
        startedAt = System.currentTimeMillis()
        lastError = ""
        label = if (custom) "自定义配置" else "${server.addr}:${server.port}"

        Thread {
            try {
                p.inputStream.bufferedReader().use { r ->
                    while (true) {
                        val line = r.readLine() ?: break
                        add(line)
                        inspect(line)
                    }
                }
            } catch (_: Exception) {
                // 进程被停止时读流会抛异常，忽略
            }
            val code = try {
                p.waitFor()
            } catch (e: Exception) {
                -1
            }
            if (gen == g) {
                add("— 内核进程退出（code=$code）")
                proc = null
                starting = false
                connected = 0
                state = if (code == 0) EngState.STOPPED else EngState.ERROR
                if (code != 0 && lastError.isEmpty()) lastError = "内核退出，代码 $code"
            }
        }.apply { isDaemon = true }.start()

        return null
    }

    fun stop() {
        gen++
        val p = proc
        proc = null
        state = EngState.STOPPED
        starting = false
        connected = 0
        if (p != null) {
            add("正在停止内核…")
            try {
                p.destroy()
            } catch (_: Exception) {
            }
        }
    }

    fun clearLogs() = logs.clear()

    private fun inspect(line: String) {
        val l = line.lowercase(Locale.US)
        when {
            l.contains("login to server success") -> starting = false
            l.contains("start proxy success") -> connected += 1
            l.contains("login to server failed") ||
                l.contains("start error") ||
                l.contains("proxy added failed") -> {
                starting = false
                lastError = line.substringAfter(']').trim().ifEmpty { line }
            }
        }
    }

    private fun add(line: String) {
        val t = SimpleDateFormat("HH:mm:ss", Locale.US).format(Date())
        logs.add("$t $line")
        while (logs.size > MAX_LOG) logs.removeAt(0)
    }
}
