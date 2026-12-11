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

enum class CfState { STOPPED, STARTING, ONLINE, ERROR }

/**
 * Cloudflare 快速隧道（quick tunnel）：不需要注册账号、不需要域名，
 * 启动后给一个随机的 https://xxx.trycloudflare.com 地址。
 * 只转发 HTTP/HTTPS，地址在重启后会变，适合临时演示网页。
 */
object CfEngine {
    private const val MAX_LOG = 300
    private const val MAX_FAIL = 15
    private val urlRegex = Regex("https://[a-z0-9-]+\\.trycloudflare\\.com")

    var state by mutableStateOf(CfState.STOPPED)
        private set
    var url by mutableStateOf("")
        private set
    var target by mutableStateOf("")
        private set
    var message by mutableStateOf("")
        private set

    val logs = mutableStateListOf<String>()

    private var proc: Process? = null
    private var gen = 0

    val running: Boolean get() = state == CfState.STARTING || state == CfState.ONLINE

    fun binary(ctx: Context) = File(ctx.applicationInfo.nativeLibraryDir, "libcloudflared.so")

    fun start(ctx: Context, targetUrl: String): String? {
        if (proc != null) return "已经在运行"
        val bin = binary(ctx)
        if (!bin.exists()) return "找不到 cloudflared 内核：${bin.absolutePath}"
        if (targetUrl.isBlank()) return "目标地址为空"
        gen++
        val g = gen
        logs.clear()
        url = ""
        target = targetUrl
        message = ""
        state = CfState.STARTING
        Thread { supervise(ctx, targetUrl, g) }.apply { isDaemon = true }.start()
        return null
    }

    fun stop() {
        gen++
        try {
            proc?.destroy()
        } catch (_: Exception) {
        }
        proc = null
        state = CfState.STOPPED
        url = ""
        message = ""
    }

    fun clearLogs() = logs.clear()

    private fun supervise(ctx: Context, targetUrl: String, g: Int) {
        val bin = binary(ctx)
        val ca = Dns.prepare(ctx)
        var fail = 0
        while (g == gen) {
            val pb = ProcessBuilder(
                bin.absolutePath, "tunnel", "--no-autoupdate",
                // 移动网络下 IPv6 与 QUIC(UDP) 常被掐断，强制走 IPv4 + HTTP/2 稳定得多
                "--protocol", "http2",
                "--edge-ip-version", "4",
                "--url", targetUrl
            )
            pb.directory(ctx.filesDir)
            pb.environment()["SSL_CERT_FILE"] = ca
            pb.environment()["HOME"] = ctx.filesDir.absolutePath
            pb.redirectErrorStream(true)
            add("$ ${bin.absolutePath} tunnel --protocol http2 --edge-ip-version 4 --url $targetUrl")

            val p = try {
                pb.start()
            } catch (e: Exception) {
                state = CfState.ERROR
                message = "启动失败：${e.message}"
                return
            }
            proc = p
            var got = false
            try {
                p.inputStream.bufferedReader().use { r ->
                    while (true) {
                        val line = r.readLine() ?: break
                        add(line)
                        if (!got) {
                            val m = urlRegex.find(line)
                            if (m != null) {
                                got = true
                                url = m.value
                                message = ""
                                state = CfState.ONLINE
                                fail = 0
                            }
                        }
                    }
                }
            } catch (_: Exception) {
            }
            try {
                p.waitFor()
            } catch (_: Exception) {
            }
            proc = null
            if (g != gen) return

            val waitMs: Long
            if (got) {
                // 之前通着，现在断了：稍等重连（快速隧道没有账号，重连会换新地址）
                state = CfState.STARTING
                url = ""
                waitMs = 2000
                message = "连接断开，正在重连…"
            } else {
                fail++
                // 3s,6s,12s,24s,48s,96s,120s…（429 限流时别太急躁）
                waitMs = minOf(3000L * (1L shl minOf(fail - 1, 5)), 120000L)
                message = "第 $fail 次分配失败（Cloudflare 限流时常见），" +
                    "${waitMs / 1000} 秒后重试"
                if (fail >= MAX_FAIL) {
                    state = CfState.ERROR
                    message = "多次分配失败，多半是 Cloudflare 对当前网络限流，请过几分钟再试"
                    add("多次失败，停止重试")
                    return
                }
            }
            try {
                Thread.sleep(waitMs)
            } catch (_: InterruptedException) {
                return
            }
        }
    }

    private fun add(line: String) {
        val t = SimpleDateFormat("HH:mm:ss", Locale.US).format(Date())
        logs.add("$t $line")
        while (logs.size > MAX_LOG) logs.removeAt(0)
    }
}
