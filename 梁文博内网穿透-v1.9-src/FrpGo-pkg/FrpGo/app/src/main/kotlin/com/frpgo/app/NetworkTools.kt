package com.frpgo.app

import android.content.Context
import android.os.Build
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.sync.Semaphore
import kotlinx.coroutines.sync.withPermit
import kotlinx.coroutines.withContext
import java.io.IOException
import java.net.ConnectException
import java.net.Inet6Address
import java.net.InetSocketAddress
import java.net.NetworkInterface
import java.net.NoRouteToHostException
import java.net.Socket
import java.net.SocketTimeoutException
import java.net.UnknownHostException
import java.text.SimpleDateFormat
import java.util.Collections
import java.util.Date
import java.util.Locale
import java.util.concurrent.atomic.AtomicInteger

data class LocalAddress(
    val interfaceName: String,
    val address: String,
    val isIpv6: Boolean,
)

data class PortProbe(
    val host: String,
    val port: Int,
    val open: Boolean,
    val latencyMs: Long,
    val error: String = "",
)

object NetworkTools {
    val commonPorts: List<Int> = listOf(
        22, 80, 443, 1433, 1521, 2456, 3000, 3306, 3389, 4200, 5000,
        5173, 5432, 6379, 7777, 8000, 8080, 8443, 9000, 19132, 25565,
        27015, 27017,
    )

    private val sensitiveAssignment = Regex(
        "[\"']?(?:auth\\.token|access_token|auth_token|token|password|passwd|secret)[\"']?" +
            "\\s*[=:]\\s*(?:\"[^\"]*\"|'[^']*'|[^\\s,;&#}]+)",
        RegexOption.IGNORE_CASE,
    )

    fun localAddresses(): List<LocalAddress> {
        val interfaces = try {
            Collections.list(NetworkInterface.getNetworkInterfaces())
        } catch (_: Exception) {
            emptyList()
        }
        val result = mutableListOf<LocalAddress>()

        for (network in interfaces) {
            val usable = try {
                network.isUp && !network.isLoopback
            } catch (_: Exception) {
                false
            }
            if (!usable) continue

            val addresses = try {
                Collections.list(network.inetAddresses)
            } catch (_: Exception) {
                emptyList()
            }
            val interfaceName = network.name.orEmpty()
            for (address in addresses) {
                try {
                    if (address.isLoopbackAddress || address.isAnyLocalAddress) continue
                    if (address is Inet6Address && address.isLinkLocalAddress) continue
                    val host = address.hostAddress?.substringBefore('%')?.trim().orEmpty()
                    if (host.isEmpty()) continue
                    result += LocalAddress(interfaceName, host, address is Inet6Address)
                } catch (_: Exception) {
                    // 单个地址不可读时继续枚举其他地址。
                }
            }
        }

        return result.distinct().sortedWith(
            compareBy<LocalAddress> { if (it.isIpv6) 1 else 0 }
                .thenBy { interfaceRank(it.interfaceName) }
                .thenBy { it.interfaceName }
                .thenBy { it.address }
        )
    }

    fun preferredLocalHost(): String =
        localAddresses().firstOrNull { !it.isIpv6 }?.address ?: "127.0.0.1"

    fun cleanHost(input: String): String = input
        .filterNot { it.isWhitespace() }
        .removePrefix("[")
        .removeSuffix("]")

    suspend fun probeTcp(host: String, port: Int, timeoutMs: Int = 1200): PortProbe =
        withContext(Dispatchers.IO) {
            val target = cleanHost(host)
            val started = System.nanoTime()

            if (target.isEmpty()) {
                return@withContext PortProbe(target, port, false, 0, "主机为空")
            }
            if (port !in 1..65535) {
                return@withContext PortProbe(target, port, false, 0, "端口无效")
            }
            if (timeoutMs <= 0) {
                return@withContext PortProbe(target, port, false, 0, "超时时间无效")
            }

            try {
                Socket().use { socket ->
                    socket.connect(InetSocketAddress(target, port), timeoutMs)
                }
                PortProbe(target, port, true, elapsedMs(started))
            } catch (e: Exception) {
                PortProbe(target, port, false, elapsedMs(started), probeError(e))
            }
        }

    suspend fun scanTcp(
        host: String,
        ports: List<Int>,
        timeoutMs: Int = 450,
        parallelism: Int = 48,
        onProgress: (done: Int, total: Int) -> Unit = { _, _ -> },
    ): List<PortProbe> = withContext(Dispatchers.IO) {
        val validPorts = ports.filter { it in 1..65535 }.distinct().sorted()
        if (validPorts.isEmpty()) return@withContext emptyList()

        val target = cleanHost(host)
        val total = validPorts.size
        val semaphore = Semaphore(parallelism.coerceIn(1, total))
        val completed = AtomicInteger(0)

        validPorts.map { port ->
            async {
                try {
                    semaphore.withPermit { probeTcp(target, port, timeoutMs) }
                } finally {
                    val done = completed.incrementAndGet()
                    try {
                        onProgress(done, total)
                    } catch (_: Exception) {
                        // 进度展示失败不应中断扫描。
                    }
                }
            }
        }.awaitAll()
            .filter { it.open }
            .sortedBy { it.port }
    }

    fun diagnosticReport(ctx: Context): String {
        val server = try {
            Store.server(ctx)
        } catch (_: Exception) {
            ServerCfg()
        }
        val savedCfTarget = try {
            Store.cfTarget(ctx)
        } catch (_: Exception) {
            ""
        }
        val frpLogs = try {
            FrpEngine.logs.takeLast(8)
        } catch (_: Exception) {
            emptyList()
        }
        val cfLogs = try {
            CfEngine.logs.takeLast(8)
        } catch (_: Exception) {
            emptyList()
        }
        val secrets = listOf(server.token, server.token.trim())
            .filter { it.isNotBlank() }
            .distinct()
            .sortedByDescending { it.length }

        val report = buildString {
            appendLine("梁文博内网穿透 · 诊断报告")
            appendLine("版本：${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE})")
            appendLine(
                "时间：" + SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(Date())
            )
            appendLine("ABI：${Build.SUPPORTED_ABIS.joinToString(", ")}")

            val addresses = localAddresses()
            appendLine("本地 IP：")
            if (addresses.isEmpty()) {
                appendLine("  无可用地址")
            } else {
                for (item in addresses) {
                    appendLine("  ${item.interfaceName}: ${item.address}")
                }
            }

            append("FRP 状态：").append(FrpEngine.state)
            if (FrpEngine.starting) append("（正在连接）")
            appendLine("；已连接隧道：${FrpEngine.connected}")
            appendLine("FRP 服务器：${hostAndPort(server.addr, server.port)}")
            if (FrpEngine.lastError.isNotBlank()) {
                appendLine("FRP 错误：${FrpEngine.lastError}")
            }

            appendLine("Cloudflare 状态：${CfEngine.state}")
            appendLine("Cloudflare URL：${CfEngine.url.ifBlank { "未分配" }}")
            appendLine(
                "Cloudflare 目标：${CfEngine.target.ifBlank { savedCfTarget }.ifBlank { "未配置" }}"
            )
            if (CfEngine.message.isNotBlank()) {
                appendLine("Cloudflare 消息：${CfEngine.message}")
            }

            appendLine("FRP 最近 8 条日志：")
            if (frpLogs.isEmpty()) appendLine("  无")
            for (line in frpLogs) appendLine("  $line")

            appendLine("Cloudflare 最近 8 条日志：")
            if (cfLogs.isEmpty()) appendLine("  无")
            for (line in cfLogs) appendLine("  $line")
        }
        return redact(report, secrets)
    }

    private fun interfaceRank(name: String): Int =
        if (name.startsWith("wlan", ignoreCase = true) ||
            name.startsWith("eth", ignoreCase = true)
        ) 0 else 1

    private fun elapsedMs(started: Long): Long =
        (System.nanoTime() - started) / 1_000_000L

    private fun probeError(error: Exception): String = when (error) {
        is UnknownHostException -> "无法解析主机"
        is SocketTimeoutException -> "连接超时"
        is ConnectException -> "连接被拒绝"
        is NoRouteToHostException -> "主机不可达"
        is SecurityException -> "网络访问受限"
        is IOException -> shortError(error, "网络错误")
        else -> shortError(error, "连接失败")
    }

    private fun shortError(error: Exception, fallback: String): String =
        error.message?.lineSequence()?.firstOrNull()?.trim()?.take(100)
            ?.takeIf { it.isNotEmpty() } ?: fallback

    private fun hostAndPort(host: String, port: Int): String {
        val clean = cleanHost(host).ifEmpty { "未配置" }
        return if (':' in clean) "[$clean]:$port" else "$clean:$port"
    }

    private fun redact(text: String, secrets: List<String>): String {
        var result = text
        for (secret in secrets) {
            result = result.replace(secret, "[已隐藏]")
        }
        return sensitiveAssignment.replace(result) { _ -> "[敏感信息已隐藏]" }
    }
}
