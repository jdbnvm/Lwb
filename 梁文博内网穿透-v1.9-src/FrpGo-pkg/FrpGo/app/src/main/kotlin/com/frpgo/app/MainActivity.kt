package com.frpgo.app

import android.Manifest
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Card
import androidx.compose.material3.FloatingActionButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import androidx.compose.animation.Crossfade
import androidx.compose.animation.animateContentSize
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.scale

class MainActivity : ComponentActivity() {

    override fun onStart() {
        super.onStart()
        // 悬浮窗开着的话，每次回到 App 都确保它在显示（进程被杀后可能丢过）
        try {
            if (Store.overlayOn(this) && Settings.canDrawOverlays(this)) {
                OverlayService.start(this)
            }
        } catch (_: Exception) {
        }
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 1)
        }
        setContent {
            val dark = isSystemInDarkTheme()
            SideEffect { applySystemBars(dark) }
            MaterialTheme(colorScheme = if (dark) FrpDark else FrpLight) {
                RootScreen()
            }
        }
    }

    /** 状态栏底色跟随主题，并切换图标明暗，避免暗色下看不清 */
    private fun applySystemBars(dark: Boolean) {
        val w = window
        w.statusBarColor = android.graphics.Color.TRANSPARENT
        if (Build.VERSION.SDK_INT >= 30) {
            val c = w.insetsController ?: return
            c.setSystemBarsAppearance(
                if (dark) 0 else android.view.WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS,
                android.view.WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
            )
        } else {
            @Suppress("DEPRECATION")
            w.decorView.systemUiVisibility =
                if (dark) 0 else android.view.View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
        }
    }
}

/** 与图标同一套配色：深海军蓝 + 青色 */
private val FrpDark = darkColorScheme(
    primary = Color(0xFF57C7F0),
    onPrimary = Color(0xFF04222F),
    primaryContainer = Color(0xFF123E5A),
    onPrimaryContainer = Color(0xFFD2ECFB),
    secondary = Color(0xFF7FD1A6),
    onSecondary = Color(0xFF04261A),
    background = Color(0xFF0C1726),
    onBackground = Color(0xFFE7EEF7),
    surface = Color(0xFF12243A),
    onSurface = Color(0xFFE7EEF7),
    surfaceVariant = Color(0xFF1B3047),
    onSurfaceVariant = Color(0xFF9DB0C6),
    outline = Color(0xFF2A4560),
    error = Color(0xFFFF6B6B),
    onError = Color(0xFF2B0000),
)

private val FrpLight = lightColorScheme(
    primary = Color(0xFF0E6E9E),
    onPrimary = Color.White,
    primaryContainer = Color(0xFFCFE9FA),
    onPrimaryContainer = Color(0xFF04364F),
    secondary = Color(0xFF2A7F5B),
    onSecondary = Color.White,
    background = Color(0xFFF4F7FB),
    onBackground = Color(0xFF151C25),
    surface = Color(0xFFFFFFFF),
    onSurface = Color(0xFF151C25),
    surfaceVariant = Color(0xFFE6ECF4),
    onSurfaceVariant = Color(0xFF55637A),
    outline = Color(0xFFC3CEDD),
    error = Color(0xFFC62828),
)

private val Green = Color(0xFF2E7D32)
private val Red = Color(0xFFC62828)
private val Gray = Color(0xFF8A8A8A)
private val Blue = Color(0xFF1565C0)
private val Orange = Color(0xFFE07B00)
private val Purple = Color(0xFF6A1B9A)

@Composable
fun RootScreen() {
    val ctx = LocalContext.current
    var showLogs by remember { mutableStateOf(false) }
    var showNetworkTools by remember { mutableStateOf(false) }
    var serverCfg by remember { mutableStateOf(Store.server(ctx)) }
    val proxies = remember { mutableStateListOf<ProxyCfg>().also { l -> l.addAll(Store.proxies(ctx)) } }
    var adding by remember { mutableStateOf(false) }
    var editing by remember { mutableStateOf<ProxyCfg?>(null) }
    var showServerCfg by remember { mutableStateOf(false) }
    var showKeepAlive by remember { mutableStateOf(false) }
    var showHelp by remember { mutableStateOf(false) }
    var notice by remember { mutableStateOf<String?>(null) }
    var cfTargetText by remember { mutableStateOf(Store.cfTarget(ctx)) }
    var customMode by remember { mutableStateOf(Store.customMode(ctx)) }
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    fun flash(msg: String) {
        scope.launch { snackbar.showSnackbar(msg) }
    }

    fun saveAll() {
        Store.saveServer(ctx, serverCfg)
        Store.saveProxies(ctx, proxies.toList())
    }

    var now by remember { mutableStateOf(System.currentTimeMillis()) }
    LaunchedEffect(FrpEngine.state) {
        while (true) {
            delay(1000)
            now = System.currentTimeMillis()
        }
    }

    if (showNetworkTools) {
        NetworkToolsScreen(
            onBack = { showNetworkTools = false },
            onUseQuick = { target ->
                cfTargetText = target
                Store.saveCfTarget(ctx, target)
                showNetworkTools = false
                flash("已填入快速隧道目标")
            },
            onEditFrp = { host, port ->
                editing = ProxyCfg(
                    id = System.currentTimeMillis(),
                    name = "local-$port",
                    type = "tcp",
                    localIP = host,
                    localPort = port,
                    remotePort = port,
                )
                showNetworkTools = false
            },
            onShowKeepAlive = {
                showNetworkTools = false
                showKeepAlive = true
            },
            onShowHelp = {
                showNetworkTools = false
                showHelp = true
            },
        )
        return
    }

    if (showLogs) {
        LogScreen(onBack = { showLogs = false })
        return
    }

    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        snackbarHost = { SnackbarHost(snackbar) },
        floatingActionButton = {
            FloatingActionButton(onClick = { adding = true }) {
                Text("+", fontSize = 26.sp, fontWeight = FontWeight.Medium)
            }
        },
        bottomBar = {
            Row(
                Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                val frpRunning = FrpEngine.state == EngState.RUNNING
                val cfRunning = CfEngine.running
                val btnSrc = remember { MutableInteractionSource() }
                val pressed by btnSrc.collectIsPressedAsState()
                val btnScale by animateFloatAsState(if (pressed) 0.97f else 1f, label = "btnScale")
                Button(
                    onClick = {
                        saveAll()
                        customMode = Store.customMode(ctx)
                        if (cfRunning) {
                            CfService.stop(ctx)
                        } else if (frpRunning) {
                            FrpService.stop(ctx)
                        } else if (!customMode && serverCfg.addr.isBlank()) {
                            notice = "先填服务器地址（右上角「设置」），或改用上面的快速隧道"
                        } else {
                            Store.setFrpWanted(ctx, true)
                            FrpService.start(ctx)
                        }
                    },
                    modifier = Modifier.weight(1f).height(50.dp).scale(btnScale),
                    interactionSource = btnSrc,
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (frpRunning) Red else MaterialTheme.colorScheme.primary
                    )
                ) {
                    Text(if (frpRunning) "停止 frp 隧道" else "启动 frp 隧道", fontSize = 15.sp)
                }
                Spacer(Modifier.width(10.dp))
                OutlinedButton(onClick = { showLogs = true }, modifier = Modifier.height(50.dp)) {
                    Text("日志")
                }
            }
        }
    ) { pad ->
        Column(Modifier.padding(pad).fillMaxSize()) {
            Row(
                Modifier.fillMaxWidth().padding(horizontal = 20.dp, vertical = 12.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column(Modifier.weight(1f)) {
                    Text("梁文博内网穿透", fontSize = 19.sp, fontWeight = FontWeight.Bold)
                    Text(
                        "增强版 · 双模式 + 网络工具",
                        fontSize = 11.sp,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                Text(
                    "工具",
                    modifier = Modifier.clickable { showNetworkTools = true }.padding(8.dp),
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    fontSize = 14.sp
                )
                Text(
                    "设置",
                    modifier = Modifier.clickable { showServerCfg = true }.padding(8.dp),
                    color = MaterialTheme.colorScheme.primary,
                    fontSize = 14.sp
                )
            }

            LazyColumn(
                Modifier.weight(1f),
                contentPadding = PaddingValues(horizontal = 16.dp, vertical = 4.dp)
            ) {
                item {
                    QuickCard(
                        targetText = cfTargetText,
                        onTargetChange = { s -> cfTargetText = s },
                        onToggle = {
                            if (CfEngine.running) {
                                CfService.stop(ctx)
                            } else {
                                val t = normalizeTarget(cfTargetText)
                                if (t == null) {
                                    notice = "请填写本地地址，例如 http://127.0.0.1:8080"
                                } else {
                                    cfTargetText = t
                                    Store.saveCfTarget(ctx, t)
                                    Store.setCfWanted(ctx, true)
                                    CfService.start(ctx)
                                }
                            }
                        },
                        onCopy = {
                            if (CfEngine.url.isNotEmpty()) {
                                val cm = ctx.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                                cm.setPrimaryClip(ClipData.newPlainText("url", CfEngine.url))
                                flash("地址已复制")
                            }
                        }
                    )
                }
                item { Spacer(Modifier.height(14.dp)) }
                item { StatusCard(serverCfg, proxies.size, now, customMode) }
                item { Spacer(Modifier.height(18.dp)) }
                item { SectionLabel("frp 隧道 · ${proxies.size} 条") }
                if (proxies.isEmpty()) {
                    item { EmptyHint() }
                }
                items(proxies, key = { it.id }) { p ->
                    ProxyCard(
                        p = p,
                        modifier = Modifier.animateItem(),
                        onClick = { editing = p },
                        onDelete = {
                            proxies.remove(p)
                            saveAll()
                        }
                    )
                    Spacer(Modifier.height(10.dp))
                }
                item { Spacer(Modifier.height(2.dp)) }
                item {
                    OutlinedButton(onClick = { adding = true }, modifier = Modifier.fillMaxWidth()) {
                        Text("+ 添加隧道")
                    }
                }
                item { Spacer(Modifier.height(80.dp)) }
            }
        }
    }

    if (adding) {
        EditProxyDialog(
            initial = null,
            onDismiss = { adding = false },
            onSave = { p ->
                proxies.add(p)
                saveAll()
                adding = false
            }
        )
    }

    editing?.let { target ->
        EditProxyDialog(
            initial = target,
            onDismiss = { editing = null },
            onSave = { p ->
                val idx = proxies.indexOfFirst { it.id == p.id }
                if (idx >= 0) proxies[idx] = p else proxies.add(p)
                saveAll()
                editing = null
            }
        )
    }

    if (showServerCfg) {
        ServerDialog(
            initial = serverCfg,
            onDismiss = { showServerCfg = false },
            onSave = { s ->
                serverCfg = s
                customMode = Store.customMode(ctx)
                saveAll()
                showServerCfg = false
            }
        )
    }

    if (showKeepAlive) {
        KeepAliveDialog(ctx) { showKeepAlive = false }
    }

    if (showHelp) {
        HelpDialog { showHelp = false }
    }

    notice?.let { msg ->
        AlertDialog(
            onDismissRequest = { notice = null },
            confirmButton = { TextButton(onClick = { notice = null }) { Text("知道了") } },
            text = { Text(msg) }
        )
    }
}

/** 免费、免注册的 Cloudflare 快速隧道卡片 */
@Composable
fun QuickCard(
    targetText: String,
    onTargetChange: (String) -> Unit,
    onToggle: () -> Unit,
    onCopy: () -> Unit,
) {
    val st = CfEngine.state
    val color = when (st) {
        CfState.ONLINE -> Green
        CfState.STARTING -> Orange
        CfState.ERROR -> Red
        else -> Gray
    }
    Card(Modifier.fillMaxWidth().animateContentSize(), shape = RoundedCornerShape(18.dp)) {
        Column(Modifier.padding(16.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                PulseDot(color, pulsing = st == CfState.STARTING)
                Spacer(Modifier.width(8.dp))
                Text("快速隧道", fontSize = 16.sp, fontWeight = FontWeight.SemiBold)
                Spacer(Modifier.width(6.dp))
                Text(
                    "免费 · 免注册",
                    fontSize = 10.sp,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
                Spacer(Modifier.weight(1f))
                Text(
                    when (st) {
                        CfState.ONLINE -> "在线"
                        CfState.STARTING -> "连接中"
                        CfState.ERROR -> "失败"
                        else -> "未启用"
                    },
                    fontSize = 12.sp,
                    color = color
                )
            }
            Spacer(Modifier.height(10.dp))
            Text(
                "把手机上的服务暴露成公网 https 地址。可填完整地址，如 http://127.0.0.1:8080、192.168.1.5:3000 或带路径的 URL。",
                fontSize = 11.sp,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
            Spacer(Modifier.height(10.dp))

            if (st == CfState.ONLINE && CfEngine.url.isNotEmpty()) {
                Text(
                    CfEngine.url,
                    fontSize = 13.sp,
                    fontFamily = FontFamily.Monospace,
                    lineHeight = 18.sp
                )
                Spacer(Modifier.height(10.dp))
                Row {
                    OutlinedButton(onClick = onCopy, modifier = Modifier.height(38.dp)) {
                        Text("复制地址", fontSize = 12.sp)
                    }
                    Spacer(Modifier.width(8.dp))
                    OutlinedButton(onClick = onToggle, modifier = Modifier.height(38.dp)) {
                        Text("停止", fontSize = 12.sp)
                    }
                }
            } else {
                OutlinedTextField(
                    value = targetText,
                    onValueChange = onTargetChange,
                    label = { Text("本地地址") },
                    placeholder = { Text("http://127.0.0.1:8080") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(8.dp))
                Button(
                    onClick = onToggle,
                    modifier = Modifier.fillMaxWidth().height(48.dp),
                    colors = ButtonDefaults.buttonColors(
                        containerColor = if (CfEngine.running) Red else MaterialTheme.colorScheme.primary
                    )
                ) {
                    Text(
                        if (CfEngine.running) "停止" else "生成公网地址",
                        fontSize = 13.sp
                    )
                }
                if (CfEngine.message.isNotEmpty()) {
                    Spacer(Modifier.height(8.dp))
                    Text(
                        CfEngine.message,
                        fontSize = 11.sp,
                        color = if (st == CfState.ERROR) Red else MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }
        }
    }
}

@Composable
fun StatusCard(server: ServerCfg, total: Int, now: Long, customMode: Boolean) {
    val st = FrpEngine.state
    val color = when (st) {
        EngState.RUNNING -> Green
        EngState.ERROR -> Red
        EngState.STOPPED -> Gray
    }
    val title = when (st) {
        EngState.RUNNING -> if (FrpEngine.starting) "连接中…" else "运行中"
        EngState.ERROR -> "出错"
        EngState.STOPPED -> "已停止"
    }
    Card(Modifier.fillMaxWidth().animateContentSize(), shape = RoundedCornerShape(18.dp)) {
        Column(Modifier.padding(18.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                PulseDot(color, pulsing = st == EngState.RUNNING && FrpEngine.starting)
                Spacer(Modifier.width(9.dp))
                Text(title, fontSize = 17.sp, fontWeight = FontWeight.SemiBold)
                Spacer(Modifier.weight(1f))
                if (st == EngState.RUNNING && FrpEngine.startedAt > 0) {
                    Text(
                        fmtDuration(now - FrpEngine.startedAt),
                        fontSize = 12.sp,
                        fontFamily = FontFamily.Monospace,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }
            Spacer(Modifier.height(14.dp))
            val serverLine = when {
                customMode -> "自定义配置文件"
                server.addr.isBlank() -> "未设置服务器"
                else -> "${server.addr}:${server.port}"
            }
            InfoRow("服务器", serverLine)
            Spacer(Modifier.height(6.dp))
            InfoRow("传输", "${server.protocol.uppercase()}${if (server.encryption) " · 加密" else ""}${if (server.compression) " · 压缩" else ""}")
            Spacer(Modifier.height(6.dp))
            InfoRow("已连隧道", "${FrpEngine.connected} / $total")
            val last = FrpEngine.logs.lastOrNull()
            if (last != null) {
                Spacer(Modifier.height(12.dp))
                Text(
                    last,
                    fontSize = 11.sp,
                    fontFamily = FontFamily.Monospace,
                    maxLines = 3,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            if (st == EngState.ERROR && FrpEngine.lastError.isNotBlank()) {
                Spacer(Modifier.height(8.dp))
                Text(FrpEngine.lastError, fontSize = 12.sp, color = Red, maxLines = 3)
            }
        }
    }
}

@Composable
private fun InfoRow(k: String, v: String) {
    Row {
        Text(
            k,
            fontSize = 13.sp,
            color = MaterialTheme.colorScheme.onSurfaceVariant,
            modifier = Modifier.width(76.dp)
        )
        Text(v, fontSize = 13.sp, fontFamily = FontFamily.Monospace)
    }
}

@Composable
fun SectionLabel(text: String) {
    Text(
        text,
        fontSize = 13.sp,
        fontWeight = FontWeight.Medium,
        color = MaterialTheme.colorScheme.onSurfaceVariant,
        modifier = Modifier.padding(start = 4.dp, bottom = 10.dp)
    )
}

@Composable
fun EmptyHint() {
    Column(Modifier.fillMaxWidth().padding(vertical = 14.dp)) {
        Text("还没有 frp 隧道", fontSize = 14.sp)
        Spacer(Modifier.height(6.dp))
        Text(
            "frp 适合 TCP/UDP（游戏、SSH、数据库）：需要一台 frps 服务器。\n只是要分享网页的话，用上面的「快速隧道」更省事。",
            fontSize = 12.sp,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
    }
}

fun typeColor(t: String): Color = when (t) {
    "tcp" -> Blue
    "udp" -> Orange
    else -> Purple
}

fun describe(p: ProxyCfg): String = when (p.type) {
    "tcp", "udp" -> "本地 ${p.localIP.ifBlank { "127.0.0.1" }}:${p.localPort} → 远程 :${p.remotePort}"
    "http", "https" -> "本地 :${p.localPort} → ${p.domains.ifBlank { "（未填域名）" }}"
    else -> "本地 :${p.localPort}"
}

@Composable
fun ProxyCard(
    p: ProxyCfg,
    modifier: Modifier = Modifier,
    onClick: () -> Unit,
    onDelete: () -> Unit
) {
    Card(modifier.fillMaxWidth().clickable(onClick = onClick), shape = RoundedCornerShape(14.dp)) {
        Row(Modifier.padding(14.dp), verticalAlignment = Alignment.CenterVertically) {
            Box(
                Modifier.size(42.dp)
                    .background(typeColor(p.type).copy(alpha = 0.14f), RoundedCornerShape(11.dp)),
                contentAlignment = Alignment.Center
            ) {
                Text(
                    p.type.uppercase(),
                    fontSize = 11.sp,
                    fontWeight = FontWeight.Bold,
                    color = typeColor(p.type)
                )
            }
            Spacer(Modifier.width(12.dp))
            Column(Modifier.weight(1f)) {
                Text(p.name, fontSize = 15.sp, fontWeight = FontWeight.SemiBold)
                Text(
                    describe(p),
                    fontSize = 12.sp,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            Text(
                "删除",
                modifier = Modifier.clickable(onClick = onDelete).padding(8.dp),
                fontSize = 12.sp,
                color = Red
            )
        }
    }
}

@Composable
fun EditProxyDialog(initial: ProxyCfg?, onDismiss: () -> Unit, onSave: (ProxyCfg) -> Unit) {
    val base = initial ?: ProxyCfg(id = System.currentTimeMillis())
    var name by remember { mutableStateOf(base.name) }
    var type by remember { mutableStateOf(base.type.ifBlank { "tcp" }) }
    var localIP by remember { mutableStateOf(base.localIP.ifBlank { "127.0.0.1" }) }
    var localPort by remember { mutableStateOf(if (base.localPort > 0) base.localPort.toString() else "") }
    var remotePort by remember { mutableStateOf(if (base.remotePort > 0) base.remotePort.toString() else "") }
    var domains by remember { mutableStateOf(base.domains) }

    val lp = localPort.toIntOrNull() ?: 0
    val rp = remotePort.toIntOrNull() ?: 0
    val needRemote = type == "tcp" || type == "udp"
    val valid = lp in 1..65535 && (!needRemote || rp in 1..65535)

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text(if (initial == null) "添加隧道" else "编辑隧道") },
        text = {
            Column(Modifier.verticalScroll(rememberScrollState())) {
                OutlinedTextField(
                    value = name,
                    onValueChange = { name = it },
                    label = { Text("名称（如 ssh、web、mc）") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(10.dp))
                Text("类型", fontSize = 12.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(6.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    listOf("tcp", "udp", "http", "https").forEach { t ->
                        val sel = type == t
                        Box(
                            Modifier
                                .background(
                                    if (sel) MaterialTheme.colorScheme.primary
                                    else MaterialTheme.colorScheme.surfaceVariant,
                                    RoundedCornerShape(8.dp)
                                )
                                .clickable { type = t }
                                .padding(horizontal = 12.dp, vertical = 7.dp)
                        ) {
                            Text(
                                t.uppercase(),
                                fontSize = 12.sp,
                                color = if (sel) MaterialTheme.colorScheme.onPrimary
                                else MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                }
                Spacer(Modifier.height(10.dp))
                OutlinedTextField(
                    value = localIP,
                    onValueChange = { localIP = it },
                    label = { Text("本地 IP") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Row {
                    TextButton(onClick = { localIP = "127.0.0.1" }) { Text("本机 127.0.0.1") }
                    TextButton(onClick = { localIP = NetworkTools.preferredLocalHost() }) { Text("手机局域网 IP") }
                }
                Spacer(Modifier.height(10.dp))
                OutlinedTextField(
                    value = localPort,
                    onValueChange = { s -> localPort = s.filter { it.isDigit() }.take(5) },
                    label = { Text("本地端口") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(10.dp))
                if (needRemote) {
                    OutlinedTextField(
                        value = remotePort,
                        onValueChange = { s -> remotePort = s.filter { it.isDigit() }.take(5) },
                        label = { Text("远程端口（服务器上对外开放的端口）") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                } else {
                    OutlinedTextField(
                        value = domains,
                        onValueChange = { domains = it },
                        label = { Text("自定义域名（逗号分隔，可留空）") },
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            }
        },
        confirmButton = {
            TextButton(
                enabled = valid,
                onClick = {
                    onSave(
                        base.copy(
                            name = name.ifBlank { "tunnel$lp" },
                            type = type,
                            localIP = localIP.ifBlank { "127.0.0.1" },
                            localPort = lp,
                            remotePort = rp,
                            domains = domains.trim()
                        )
                    )
                }
            ) { Text("保存") }
        },
        dismissButton = { TextButton(onClick = onDismiss) { Text("取消") } }
    )
}

@Composable
fun ServerDialog(initial: ServerCfg, onDismiss: () -> Unit, onSave: (ServerCfg) -> Unit) {
    val ctx = LocalContext.current
    var addr by remember { mutableStateOf(initial.addr) }
    var port by remember { mutableStateOf(initial.port.toString()) }
    var token by remember { mutableStateOf(initial.token) }
    var tls by remember { mutableStateOf(initial.tls) }
    var protocol by remember { mutableStateOf(initial.protocol) }
    var encryption by remember { mutableStateOf(initial.encryption) }
    var compression by remember { mutableStateOf(initial.compression) }
    var custom by remember { mutableStateOf(Store.customMode(ctx)) }
    var tomlText by remember { mutableStateOf(Store.customToml(ctx)) }
    val nodes = remember { mutableStateListOf<NodePreset>().also { it.addAll(Store.nodes(ctx)) } }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("frp 服务器设置") },
        text = {
            Column(Modifier.verticalScroll(rememberScrollState())) {
                if (nodes.isNotEmpty()) {
                    Text("我的节点（点一下填入）", fontSize = 12.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(6.dp))
                    Row(Modifier.horizontalScroll(rememberScrollState())) {
                        nodes.forEach { n ->
                            Box(
                                Modifier
                                    .background(MaterialTheme.colorScheme.surfaceVariant, RoundedCornerShape(8.dp))
                                    .clickable {
                                        addr = n.addr
                                        port = n.port.toString()
                                        token = n.token
                                    }
                                    .padding(horizontal = 10.dp, vertical = 6.dp)
                            ) {
                                Text(n.name.ifBlank { n.addr }, fontSize = 12.sp)
                            }
                            Spacer(Modifier.width(8.dp))
                        }
                    }
                    Spacer(Modifier.height(12.dp))
                }
                OutlinedTextField(
                    value = addr,
                    onValueChange = { addr = it },
                    label = { Text("服务器地址（frps 的 IP 或域名）") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(10.dp))
                OutlinedTextField(
                    value = port,
                    onValueChange = { s -> port = s.filter { it.isDigit() }.take(5) },
                    label = { Text("服务端口（默认 7000）") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(10.dp))
                OutlinedTextField(
                    value = token,
                    onValueChange = { token = it },
                    label = { Text("Token（服务器设置了才需要）") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(9.dp))
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Switch(checked = tls, onCheckedChange = { tls = it })
                    Spacer(Modifier.width(10.dp))
                    Text("服务器启用了 TLS", fontSize = 13.sp)
                }
                Spacer(Modifier.height(10.dp))
                Text("传输协议", fontSize = 12.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(6.dp))
                Row(Modifier.horizontalScroll(rememberScrollState())) {
                    listOf("tcp", "websocket", "quic", "kcp", "wss").forEach { p ->
                        val selected = protocol == p
                        Box(
                            Modifier
                                .background(
                                    if (selected) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.surfaceVariant,
                                    RoundedCornerShape(8.dp)
                                )
                                .clickable {
                                    protocol = p
                                    if (p == "wss") tls = true
                                }
                                .padding(horizontal = 11.dp, vertical = 7.dp)
                        ) {
                            Text(
                                p.uppercase(),
                                fontSize = 11.sp,
                                color = if (selected) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                        Spacer(Modifier.width(7.dp))
                    }
                }
                Text(
                    "需服务端支持对应协议；WebSocket/WSS 适合严格防火墙，QUIC/KCP 使用 UDP。",
                    fontSize = 10.sp,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(vertical = 6.dp)
                )
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Switch(checked = encryption, onCheckedChange = { encryption = it })
                    Spacer(Modifier.width(10.dp))
                    Text("代理流量加密", fontSize = 13.sp)
                }
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Switch(checked = compression, onCheckedChange = { compression = it })
                    Spacer(Modifier.width(10.dp))
                    Text("代理流量压缩", fontSize = 13.sp)
                }
                Spacer(Modifier.height(4.dp))
                TextButton(
                    onClick = {
                        val nm = addr.trim()
                        if (nm.isNotEmpty()) {
                            val i = nodes.indexOfFirst { it.addr == nm }
                            val np = NodePreset(
                                name = nm,
                                addr = nm,
                                port = port.toIntOrNull() ?: 7000,
                                token = token.trim()
                            )
                            if (i >= 0) nodes[i] = np else nodes.add(np)
                            Store.saveNodes(ctx, nodes.toList())
                        }
                    }
                ) { Text("保存当前为节点", fontSize = 12.sp) }
                Spacer(Modifier.height(8.dp))
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Switch(checked = custom, onCheckedChange = { custom = it })
                    Spacer(Modifier.width(10.dp))
                    Text("使用自定义 frpc.toml", fontSize = 13.sp)
                }
                if (custom) {
                    Spacer(Modifier.height(8.dp))
                    Text(
                        "开启后忽略上面表单，直接运行下面的配置（适用于各厂商定制节点）",
                        fontSize = 11.sp,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    Spacer(Modifier.height(8.dp))
                    OutlinedTextField(
                        value = tomlText,
                        onValueChange = { tomlText = it },
                        textStyle = androidx.compose.ui.text.TextStyle(
                            fontSize = 12.sp,
                            fontFamily = FontFamily.Monospace
                        ),
                        modifier = Modifier.fillMaxWidth().height(190.dp),
                        placeholder = {
                            Text(
                                "serverAddr = \"1.2.3.4\"\nserverPort = 7000\n...",
                                fontSize = 11.sp
                            )
                        }
                    )
                }
            }
        },
        confirmButton = {
            TextButton(
                enabled = custom || addr.isNotBlank(),
                onClick = {
                    Store.saveCustomMode(ctx, custom)
                    Store.saveCustomToml(ctx, tomlText)
                    onSave(
                        ServerCfg(
                            addr = addr.trim(),
                            port = port.toIntOrNull() ?: 7000,
                            token = token.trim(),
                            tls = tls,
                            protocol = protocol,
                            encryption = encryption,
                            compression = compression,
                        )
                    )
                }
            ) { Text("保存") }
        },
        dismissButton = { TextButton(onClick = onDismiss) { Text("取消") } }
    )
}

@Composable
fun LogScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    var tab by remember { mutableStateOf(0) }
    val lines = if (tab == 0) FrpEngine.logs else CfEngine.logs
    val listState = rememberLazyListState()

    LaunchedEffect(tab, lines.size) {
        if (lines.isNotEmpty()) listState.scrollToItem(lines.size - 1)
    }

    Column(Modifier.fillMaxSize()) {
        Row(
            Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Text(
                "返回",
                modifier = Modifier.clickable(onClick = onBack).padding(8.dp),
                color = MaterialTheme.colorScheme.primary,
                fontSize = 14.sp
            )
            Text(
                "内核日志",
                fontSize = 16.sp,
                fontWeight = FontWeight.SemiBold,
                modifier = Modifier.padding(start = 8.dp)
            )
            Spacer(Modifier.weight(1f))
            Text(
                "复制",
                modifier = Modifier.clickable {
                    val cm = ctx.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                    cm.setPrimaryClip(ClipData.newPlainText("log", lines.joinToString("\n")))
                }.padding(8.dp),
                color = MaterialTheme.colorScheme.primary,
                fontSize = 14.sp
            )
            Text(
                "清空",
                modifier = Modifier.clickable {
                    if (tab == 0) FrpEngine.clearLogs() else CfEngine.clearLogs()
                }.padding(8.dp),
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                fontSize = 14.sp
            )
        }

        Row(Modifier.padding(horizontal = 16.dp, vertical = 4.dp)) {
            listOf("frpc", "cloudflare").forEachIndexed { i, label ->
                val sel = tab == i
                Box(
                    Modifier
                        .background(
                            if (sel) MaterialTheme.colorScheme.primary
                            else MaterialTheme.colorScheme.surfaceVariant,
                            RoundedCornerShape(8.dp)
                        )
                        .clickable { tab = i }
                        .padding(horizontal = 12.dp, vertical = 6.dp)
                ) {
                    Text(
                        label,
                        fontSize = 12.sp,
                        color = if (sel) MaterialTheme.colorScheme.onPrimary
                        else MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                Spacer(Modifier.width(8.dp))
            }
        }

        if (lines.isEmpty()) {
            Text(
                "还没有日志，启动对应隧道后会显示实时输出",
                fontSize = 12.sp,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                modifier = Modifier.padding(20.dp)
            )
        } else {
            LazyColumn(
                Modifier.weight(1f),
                state = listState,
                contentPadding = PaddingValues(12.dp)
            ) {
                items(lines) { line ->
                    Text(
                        line,
                        fontSize = 11.sp,
                        fontFamily = FontFamily.Monospace,
                        color = when {
                            line.contains("[E]", true) || line.contains("error", true) -> Red
                            line.contains("success", true) || line.contains("Registered", true) -> Green
                            else -> MaterialTheme.colorScheme.onSurface
                        },
                        modifier = Modifier.padding(vertical = 1.dp)
                    )
                }
            }
        }
    }
}

@Composable
private fun HelpBlock(title: String, body: String) {
    Column {
        Text(title, fontSize = 13.sp, fontWeight = FontWeight.SemiBold)
        Spacer(Modifier.height(3.dp))
        Text(
            body,
            fontSize = 12.sp,
            lineHeight = 18.sp,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
    }
}

@Composable
fun HelpDialog(onDismiss: () -> Unit) {
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("说明与常见问题") },
        text = {
            Column(
                Modifier.verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                HelpBlock(
                    "这是什么",
                    "把手机（或手机能访问到的设备）上的服务，通过一条隧道暴露到公网。\n" +
                        "· 快速隧道：Cloudflare 免账号隧道，只支持 HTTP/HTTPS，地址随机、断线会变。\n" +
                        "· frp：连你自己的 frps 或免费服务商节点，支持 TCP/UDP，适合游戏、SSH、数据库。"
                )
                HelpBlock(
                    "打开地址报 1033？",
                    "隧道断开了。快速隧道断线后会换新地址，回来看卡片是不是「在线」，" +
                        "用「复制地址」重新取一次；一直重连就等一会儿。"
                )
                HelpBlock(
                    "一直「第 N 次分配失败」/ 429？",
                    "Cloudflare 按出口 IP 限流，运营商共享 IP 很容易被用光。" +
                        "换成 WiFi 或等几分钟再试。App 会自动退避重试（3 秒起，最长 2 分钟一次，共 15 次）。"
                )
                HelpBlock(
                    "打开是 502 / Bad Gateway？",
                    "隧道通了但回源失败：你填的地址上没服务，或端口写错，或服务只绑定了本机其他地址。" +
                        "先在手机浏览器打开同一个本地地址确认它是通的。"
                )
                HelpBlock(
                    "地址为什么会变？能固定吗？",
                    "快速隧道不挂账号，每次重连都是新隧道，所以域名会变。" +
                        "要固定域名得用 Cloudflare 命名隧道（免费，但需要一个域名），或者自建 frps。"
                )
                HelpBlock(
                    "息屏 / 后台还能用吗？",
                    "默认可以：前台服务 + CPU/WiFi 唤醒锁 + 悬浮窗保活。若被系统清掉，" +
                        "到「保活」里开启电池白名单和自启动，悬浮窗会实时显示状态。"
                )
                HelpBlock(
                    "本地地址能填什么？",
                    "可以填完整地址，如 http://127.0.0.1:8080、192.168.1.5:3000、带路径的 URL。" +
                        "填局域网 IP 时，隧道转发的是手机能访问到的另一台设备。只写数字会当作端口处理。"
                )
                HelpBlock(
                    "网络工具怎么用？",
                    "顶部「工具」可查看手机 IP、检测 TCP 端口与延迟、扫描常用端口或自定义范围。" +
                        "开放端口可一键填入快速隧道，或打开 frp 编辑页。诊断报告默认不包含 Token。"
                )
                HelpBlock(
                    "高级传输与自动重连",
                    "frp 设置支持 TCP、WebSocket、QUIC、KCP、WSS，以及代理加密和压缩；" +
                        "这些协议需要服务端支持。frpc 异常退出后前台服务会按 3 秒至 60 秒的递增间隔自动重连。"
                )
                HelpBlock(
                    "实现原理（内核）",
                    "APK 内置 frp 0.72.0 的 frpc 和 cloudflared（arm64），以 lib*.so 形式随包发布。" +
                        "Android 10 起只有 nativeLibraryDir 允许执行，所以只能放在那里运行。"
                )
                HelpBlock(
                    "实现原理（DNS 与证书）",
                    "Android 沙箱里没有 /etc/resolv.conf，Go 内核解析域名会退回去问 127.0.0.1:53 而失败。" +
                        "做法是把二进制里这个路径替换成同长度的相对文件名，启动前把手机当前网络的真实 DNS " +
                        "写进 App 私有目录，并让进程以该目录为工作目录。TLS 证书则通过 SSL_CERT_FILE 指定内置 CA。"
                )
                HelpBlock(
                    "实现原理（连接与保活）",
                    "连接强制走 IPv4 + HTTP/2：移动网络下 IPv6 和 QUIC 常被掐断。" +
                        "保活由前台服务、唤醒锁、开机广播、每 15 分钟守护任务和悬浮窗共同完成。"
                )
                HelpBlock(
                    "版本兼容",
                    "内置 frp 0.72.0，服务端版本最好接近；cloudflared 为 2026.12.0。"
                )
            }
        },
        confirmButton = { TextButton(onClick = onDismiss) { Text("知道了") } }
    )
}

@Composable
fun KeepAliveDialog(ctx: Context, onDismiss: () -> Unit) {
    var tick by remember { mutableStateOf(0) }
    LaunchedEffect(Unit) {
        while (true) {
            delay(900)
            tick++
        }
    }
    val notif = remember(tick) { KeepAlive.hasNotifPermission(ctx) }
    val battery = remember(tick) { KeepAlive.isIgnoringBattery(ctx) }
    val overlayPerm = remember(tick) { Settings.canDrawOverlays(ctx) }
    var overlayOn by remember { mutableStateOf(Store.overlayOn(ctx)) }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("后台保活") },
        text = {
            Column(Modifier.verticalScroll(rememberScrollState())) {
                KeepRow(
                    "通知权限",
                    if (notif) "已允许" else "未允许，前台服务通知会看不到",
                    notif
                ) { KeepAlive.openNotifSettings(ctx) }

                KeepRow(
                    "电池优化",
                    if (battery) "已加入白名单，不易被冻结" else "仍受系统限制，长时间后台会被清理",
                    battery
                ) { KeepAlive.requestIgnoreBattery(ctx) }

                KeepRow(
                    "悬浮窗",
                    when {
                        !overlayPerm -> "未授权，点右侧去开启"
                        overlayOn -> "正在显示，点右侧关闭"
                        else -> "已授权，点右侧显示"
                    },
                    overlayPerm && overlayOn
                ) {
                    if (!overlayPerm) {
                        try {
                            ctx.startActivity(
                                Intent(
                                    Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                                    Uri.parse("package:${ctx.packageName}")
                                ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            )
                        } catch (_: Exception) {
                        }
                    } else if (overlayOn) {
                        OverlayService.stop(ctx)
                        Store.setOverlayOn(ctx, false)
                        overlayOn = false
                    } else {
                        OverlayService.start(ctx)
                        Store.setOverlayOn(ctx, true)
                        overlayOn = true
                    }
                }

                KeepRow("自启动 / 后台运行", "国产 ROM 需在应用信息里手动允许", false) {
                    KeepAlive.openAppDetails(ctx)
                }

                Spacer(Modifier.height(10.dp))
                Text(
                    "已内置：常驻通知的前台服务、CPU/WiFi 唤醒锁、开机自启、每 15 分钟守护任务。" +
                        "开关开得越全，被系统清理的概率越低，耗电也会相应增加。",
                    fontSize = 11.sp,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        },
        confirmButton = { TextButton(onClick = onDismiss) { Text("完成") } }
    )
}

@Composable
private fun KeepRow(title: String, status: String, ok: Boolean, onAction: () -> Unit) {
    Row(
        Modifier.fillMaxWidth().padding(vertical = 5.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Column(Modifier.weight(1f)) {
            Text(title, fontSize = 14.sp)
            Text(status, fontSize = 11.sp, color = if (ok) Green else Orange)
        }
        TextButton(onClick = onAction) { Text(if (ok) "更改" else "去开启", fontSize = 12.sp) }
    }
}

/** 把用户输入补成完整 URL；返回 null 表示不合法 */
fun normalizeTarget(input: String): String? {
    val s = input.trim()
    if (s.isEmpty()) return null
    if (s.all { it.isDigit() }) {
        val p = s.toIntOrNull() ?: return null
        return if (p in 1..65535) "http://127.0.0.1:$p" else null
    }
    val withScheme =
        if (s.startsWith("http://", true) || s.startsWith("https://", true)) s else "http://$s"
    return try {
        val u = java.net.URI(withScheme)
        if (u.host.isNullOrBlank()) null else withScheme
    } catch (e: Exception) {
        null
    }
}

/** 状态圆点，连接中会呼吸闪动 */
@Composable
fun PulseDot(color: Color, pulsing: Boolean) {
    val transition = rememberInfiniteTransition(label = "pulse")
    val a by transition.animateFloat(
        initialValue = if (pulsing) 0.35f else 1f,
        targetValue = 1f,
        animationSpec = infiniteRepeatable(
            animation = tween(if (pulsing) 900 else 1),
            repeatMode = RepeatMode.Reverse
        ),
        label = "dotAlpha"
    )
    Box(
        Modifier
            .size(10.dp)
            .alpha(if (pulsing) a else 1f)
            .background(color, RoundedCornerShape(50))
    )
}

fun fmtDuration(ms: Long): String {
    if (ms <= 0) return "00:00:00"
    val s = ms / 1000
    return String.format("%02d:%02d:%02d", s / 3600, (s % 3600) / 60, s % 60)
}
