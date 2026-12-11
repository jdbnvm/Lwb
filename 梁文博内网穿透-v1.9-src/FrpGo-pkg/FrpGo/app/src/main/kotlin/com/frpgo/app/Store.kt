package com.frpgo.app

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject

/** 服务器端配置 */
data class ServerCfg(
    val addr: String = "",
    val port: Int = 7000,
    val token: String = "",
    val tls: Boolean = false,
    val protocol: String = "tcp",
    val encryption: Boolean = false,
    val compression: Boolean = false,
)

/** 一条隧道（frp proxy） */
data class ProxyCfg(
    val id: Long = 0L,
    val name: String = "",
    val type: String = "tcp",
    val localIP: String = "127.0.0.1",   // 相对手机而言，本机服务就是 127.0.0.1
    val localPort: Int = 0,
    val remotePort: Int = 0,
    val domains: String = "",            // http/https 类型用，逗号分隔
)

/** 保存下来的服务器节点（自己加或从服务商后台抄来的） */
data class NodePreset(
    val name: String = "",
    val addr: String = "",
    val port: Int = 7000,
    val token: String = "",
)

/** 把界面里的配置生成 frp v0.52+ 的 TOML */
object Toml {
    private fun q(s: String): String =
        "\"" + s.replace("\\", "\\\\").replace("\"", "\\\"") + "\""

    fun build(s: ServerCfg, list: List<ProxyCfg>): String {
        val sb = StringBuilder()
        sb.append("# 由梁文博内网穿透生成\n")
        sb.append("serverAddr = ").append(q(s.addr.trim())).append('\n')
        sb.append("serverPort = ").append(s.port).append('\n')
        sb.append("transport.protocol = ").append(q(s.protocol.ifBlank { "tcp" })).append('\n')
        sb.append("transport.heartbeatInterval = 30\n")
        sb.append("transport.heartbeatTimeout = 90\n")
        sb.append("transport.dialServerTimeout = 10\n")
        sb.append("transport.dialServerKeepalive = 30\n")
        sb.append("transport.tcpMuxKeepaliveInterval = 30\n")
        if (s.tls && s.protocol != "quic") {
            sb.append("transport.tls.enable = true\n")
        }
        if (s.token.isNotBlank()) {
            sb.append("auth.method = \"token\"\n")
            sb.append("auth.token = ").append(q(s.token.trim())).append('\n')
        }
        sb.append("loginFailExit = false\n")
        sb.append("log.level = \"info\"\n")
        sb.append("log.to = \"console\"\n")

        for (p in list) {
            sb.append("\n[[proxies]]\n")
            sb.append("name = ").append(q(p.name)).append('\n')
            sb.append("type = ").append(q(p.type)).append('\n')
            sb.append("localIP = ").append(q(p.localIP.ifBlank { "127.0.0.1" })).append('\n')
            sb.append("localPort = ").append(p.localPort).append('\n')
            if (s.encryption) sb.append("transport.useEncryption = true\n")
            if (s.compression) sb.append("transport.useCompression = true\n")
            when (p.type) {
                "tcp", "udp" -> sb.append("remotePort = ").append(p.remotePort).append('\n')
                "http", "https" -> {
                    val ds = p.domains.split(",", " ").filter { it.isNotBlank() }
                    if (ds.isNotEmpty()) {
                        sb.append("customDomains = [")
                        sb.append(ds.joinToString(", ") { q(it.trim()) })
                        sb.append("]\n")
                    }
                }
            }
        }
        return sb.toString()
    }
}

/** 配置持久化（SharedPreferences + JSON） */
object Store {
    private const val FILE = "frpgo"
    private fun p(ctx: Context) = ctx.getSharedPreferences(FILE, Context.MODE_PRIVATE)

    fun server(ctx: Context): ServerCfg {
        val raw = p(ctx).getString("server", null) ?: return ServerCfg()
        return try {
            val o = JSONObject(raw)
            ServerCfg(
                addr = o.optString("addr", ""),
                port = o.optInt("port", 7000),
                token = o.optString("token", ""),
                tls = o.optBoolean("tls", false),
                protocol = o.optString("protocol", "tcp"),
                encryption = o.optBoolean("encryption", false),
                compression = o.optBoolean("compression", false),
            )
        } catch (e: Exception) {
            ServerCfg()
        }
    }

    fun saveServer(ctx: Context, s: ServerCfg) {
        val o = JSONObject()
        o.put("addr", s.addr); o.put("port", s.port)
        o.put("token", s.token); o.put("tls", s.tls)
        o.put("protocol", s.protocol)
        o.put("encryption", s.encryption); o.put("compression", s.compression)
        p(ctx).edit().putString("server", o.toString()).apply()
    }

    fun proxies(ctx: Context): List<ProxyCfg> {
        val raw = p(ctx).getString("proxies", null) ?: return emptyList()
        return try {
            val arr = JSONArray(raw)
            (0 until arr.length()).map { i ->
                val o = arr.getJSONObject(i)
                ProxyCfg(
                    id = o.optLong("id", i.toLong()),
                    name = o.optString("name", ""),
                    type = o.optString("type", "tcp"),
                    localIP = o.optString("localIP", "127.0.0.1"),
                    localPort = o.optInt("localPort", 0),
                    remotePort = o.optInt("remotePort", 0),
                    domains = o.optString("domains", ""),
                )
            }
        } catch (e: Exception) {
            emptyList()
        }
    }

    fun saveProxies(ctx: Context, list: List<ProxyCfg>) {
        val arr = JSONArray()
        for (x in list) {
            arr.put(JSONObject().apply {
                put("id", x.id); put("name", x.name); put("type", x.type)
                put("localIP", x.localIP); put("localPort", x.localPort)
                put("remotePort", x.remotePort); put("domains", x.domains)
            })
        }
        p(ctx).edit().putString("proxies", arr.toString()).apply()
    }

    fun customMode(ctx: Context): Boolean = p(ctx).getBoolean("custom", false)
    fun saveCustomMode(ctx: Context, on: Boolean) = p(ctx).edit().putBoolean("custom", on).apply()
    fun customToml(ctx: Context): String = p(ctx).getString("customToml", "") ?: ""
    fun saveCustomToml(ctx: Context, txt: String) = p(ctx).edit().putString("customToml", txt).apply()

    // ---- Cloudflare 快速隧道 ----
    /** 完整目标地址，如 http://127.0.0.1:8080 或 http://192.168.1.5:3000/api */
    fun cfTarget(ctx: Context): String {
        val t = p(ctx).getString("cfTarget", null)
        if (!t.isNullOrBlank()) return t
        // 兼容 1.3 及以前只存端口的老配置
        val old = p(ctx).getInt("cfPort", 0)
        return if (old in 1..65535) "http://127.0.0.1:$old" else "http://127.0.0.1:8080"
    }

    fun saveCfTarget(ctx: Context, v: String) = p(ctx).edit().putString("cfTarget", v).apply()

    // ---- 保活：记住哪些隧道处于"应该运行"的状态 ----
    fun frpWanted(ctx: Context): Boolean = p(ctx).getBoolean("frpWanted", false)
    fun setFrpWanted(ctx: Context, v: Boolean) = p(ctx).edit().putBoolean("frpWanted", v).apply()
    fun cfWanted(ctx: Context): Boolean = p(ctx).getBoolean("cfWanted", false)
    fun setCfWanted(ctx: Context, v: Boolean) = p(ctx).edit().putBoolean("cfWanted", v).apply()
    fun overlayOn(ctx: Context): Boolean = p(ctx).getBoolean("overlay", false)
    fun setOverlayOn(ctx: Context, v: Boolean) = p(ctx).edit().putBoolean("overlay", v).apply()

    // ---- 节点库 ----
    fun nodes(ctx: Context): List<NodePreset> {
        val raw = p(ctx).getString("nodes", null) ?: return emptyList()
        return try {
            val arr = JSONArray(raw)
            (0 until arr.length()).map { i ->
                val o = arr.getJSONObject(i)
                NodePreset(
                    name = o.optString("name", ""),
                    addr = o.optString("addr", ""),
                    port = o.optInt("port", 7000),
                    token = o.optString("token", ""),
                )
            }
        } catch (e: Exception) {
            emptyList()
        }
    }

    fun saveNodes(ctx: Context, list: List<NodePreset>) {
        val arr = JSONArray()
        for (n in list) {
            arr.put(JSONObject().apply {
                put("name", n.name); put("addr", n.addr); put("port", n.port); put("token", n.token)
            })
        }
        p(ctx).edit().putString("nodes", arr.toString()).apply()
    }
}
