package com.frpgo.app

import android.content.Context
import android.net.ConnectivityManager
import java.io.File

/**
 * Android 应用沙箱里没有 /etc/resolv.conf，Go 编译的静态内核（frpc / cloudflared）
 * 找不到它就会去问 127.0.0.1:53，必然失败。
 *
 * 解决办法：把内核二进制里硬编码的 "/etc/resolv.conf" 换成同样长度的相对文件名
 * "resolv.conf.zzz1"，再把进程工作目录设成 App 私有目录，并在这里生成该文件。
 * 内核于是读到系统给的真实 DNS 服务器。
 */
object Dns {
    const val RESOLV = "resolv.conf.zzz1"
    const val HOSTS = "hosts.zzzz"
    const val CACERT = "cacert.pem"

    private val FALLBACK = listOf("223.5.5.5", "119.29.29.29")

    /** 写好 DNS/hosts/CA 文件，返回 CA 文件路径（供 SSL_CERT_FILE 用） */
    fun prepare(ctx: Context): String {
        val dir = ctx.filesDir

        val ca = File(dir, CACERT)
        if (!ca.exists() || ca.length() < 1000L) {
            try {
                ctx.assets.open(CACERT).use { input ->
                    ca.outputStream().use { output -> input.copyTo(output) }
                }
            } catch (_: Exception) {
                // 拷不出来也不致命，连接失败时日志里会体现
            }
        }

        val servers = servers(ctx)
        val sb = StringBuilder()
        sb.append("# written by 梁文博内网穿透 from the device's active network\n")
        servers.forEach { sb.append("nameserver ").append(it).append('\n') }
        sb.append("options timeout:2 attempts:2\n")
        File(dir, RESOLV).writeText(sb.toString())

        File(dir, HOSTS).writeText("127.0.0.1 localhost\n::1 localhost\n")

        return ca.absolutePath
    }

    fun caPath(ctx: Context) = File(ctx.filesDir, CACERT).absolutePath

    private fun servers(ctx: Context): List<String> {
        val out = LinkedHashSet<String>()
        try {
            val cm = ctx.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
            val nw = cm.activeNetwork
            val lp = nw?.let { cm.getLinkProperties(it) }
            lp?.dnsServers?.forEach { a ->
                val h = a?.hostAddress
                if (!h.isNullOrBlank()) out.add(h)
            }
        } catch (_: Exception) {
        }
        if (out.isEmpty()) out.addAll(FALLBACK)
        return out.toList()
    }
}
