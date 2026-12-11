package com.frpgo.app

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.widget.Toast
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Job
import kotlinx.coroutines.launch

private val ToolGreen = Color(0xFF2E7D32)
private val ToolRed = Color(0xFFC62828)

@Composable
fun NetworkToolsScreen(
    onBack: () -> Unit,
    onUseQuick: (String) -> Unit,
    onEditFrp: (String, Int) -> Unit,
    onShowKeepAlive: () -> Unit,
    onShowHelp: () -> Unit,
) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val addresses = remember { NetworkTools.localAddresses() }
    val openPorts = remember { mutableStateListOf<PortProbe>() }
    var host by remember { mutableStateOf("127.0.0.1") }
    var portText by remember { mutableStateOf("8080") }
    var rangeStart by remember { mutableStateOf("1") }
    var rangeEnd by remember { mutableStateOf("1024") }
    var probeResult by remember { mutableStateOf<PortProbe?>(null) }
    var testing by remember { mutableStateOf(false) }
    var scanning by remember { mutableStateOf(false) }
    var scanJob by remember { mutableStateOf<Job?>(null) }
    var progressDone by remember { mutableStateOf(0) }
    var progressTotal by remember { mutableStateOf(0) }
    var message by remember { mutableStateOf("") }

    fun copy(label: String, value: String) {
        val cm = ctx.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        cm.setPrimaryClip(ClipData.newPlainText(label, value))
        Toast.makeText(ctx, "已复制", Toast.LENGTH_SHORT).show()
    }

    fun quickTarget(port: Int): String {
        val h = NetworkTools.cleanHost(host)
        val authority = if (h.contains(':')) "[$h]" else h
        return "http://$authority:$port"
    }

    fun startScan(requested: List<Int>) {
        if (scanning) return
        val clean = NetworkTools.cleanHost(host)
        val ports = requested.distinct().filter { it in 1..65535 }
        if (clean.isBlank() || ports.isEmpty()) {
            message = "请填写有效主机和端口"
            return
        }
        host = clean
        openPorts.clear()
        probeResult = null
        progressDone = 0
        progressTotal = ports.size
        message = ""
        scanning = true
        scanJob = scope.launch {
            try {
                val found = NetworkTools.scanTcp(clean, ports, onProgress = { done, total ->
                    progressDone = done
                    progressTotal = total
                })
                openPorts.addAll(found)
                message = "扫描完成：发现 ${found.size} 个开放端口"
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                message = "扫描失败：${e.message ?: e.javaClass.simpleName}"
            } finally {
                scanning = false
            }
        }
    }

    Column(Modifier.fillMaxSize().background(MaterialTheme.colorScheme.background)) {
        Row(
            Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Text(
                "返回",
                modifier = Modifier.clickable(onClick = onBack).padding(8.dp),
                color = MaterialTheme.colorScheme.primary,
                fontSize = 14.sp
            )
            Text(
                "网络工具",
                fontSize = 18.sp,
                fontWeight = FontWeight.SemiBold,
                modifier = Modifier.padding(start = 6.dp)
            )
            Spacer(Modifier.weight(1f))
            TextButton(onClick = onShowHelp) { Text("说明") }
            TextButton(onClick = onShowKeepAlive) { Text("保活") }
        }

        LazyColumn(
            Modifier.weight(1f),
            contentPadding = PaddingValues(horizontal = 16.dp, vertical = 4.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item {
                Card(Modifier.fillMaxWidth(), shape = RoundedCornerShape(18.dp)) {
                    Column(Modifier.padding(16.dp)) {
                        Text("本机与局域网", fontSize = 16.sp, fontWeight = FontWeight.SemiBold)
                        Text(
                            "点地址可设为检测主机。本机服务用 127.0.0.1；转发电脑等其他设备时填对应局域网 IP。",
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.padding(vertical = 6.dp)
                        )
                        if (addresses.isEmpty()) {
                            Text("未发现非回环网络地址", fontSize = 12.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        } else {
                            addresses.forEach { a ->
                                Row(
                                    Modifier.fillMaxWidth().clickable { host = a.address }.padding(vertical = 5.dp),
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    Text(
                                        a.interfaceName,
                                        modifier = Modifier.width(76.dp),
                                        fontSize = 12.sp,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                    Text(
                                        a.address,
                                        modifier = Modifier.weight(1f),
                                        fontSize = 12.sp,
                                        fontFamily = FontFamily.Monospace
                                    )
                                    Text(if (a.isIpv6) "IPv6" else "IPv4", fontSize = 10.sp)
                                }
                            }
                            TextButton(onClick = {
                                copy("addresses", addresses.joinToString("\n") { "${it.interfaceName} ${it.address}" })
                            }) { Text("复制全部地址") }
                        }
                    }
                }
            }

            item {
                Card(Modifier.fillMaxWidth(), shape = RoundedCornerShape(18.dp)) {
                    Column(Modifier.padding(16.dp)) {
                        Text("TCP 端口检测", fontSize = 16.sp, fontWeight = FontWeight.SemiBold)
                        Spacer(Modifier.height(8.dp))
                        OutlinedTextField(
                            value = host,
                            onValueChange = { host = it },
                            label = { Text("主机 / IP") },
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )
                        Spacer(Modifier.height(8.dp))
                        OutlinedTextField(
                            value = portText,
                            onValueChange = { portText = it.filter(Char::isDigit).take(5) },
                            label = { Text("端口（1–65535）") },
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )
                        Spacer(Modifier.height(8.dp))
                        Row {
                            Button(
                                enabled = !testing,
                                onClick = {
                                    val clean = NetworkTools.cleanHost(host)
                                    val port = portText.toIntOrNull()
                                    if (clean.isBlank() || port == null || port !in 1..65535) {
                                        message = "主机或端口无效"
                                    } else {
                                        host = clean
                                        testing = true
                                        message = ""
                                        scope.launch {
                                            probeResult = NetworkTools.probeTcp(clean, port)
                                            testing = false
                                        }
                                    }
                                },
                                modifier = Modifier.weight(1f)
                            ) { Text(if (testing) "检测中…" else "检测延迟") }
                            Spacer(Modifier.width(8.dp))
                            OutlinedButton(
                                onClick = {
                                    portText.toIntOrNull()?.takeIf { it in 1..65535 }?.let { onUseQuick(quickTarget(it)) }
                                },
                                modifier = Modifier.weight(1f)
                            ) { Text("用于快速隧道", fontSize = 12.sp) }
                        }
                        probeResult?.let { r ->
                            Spacer(Modifier.height(10.dp))
                            Text(
                                if (r.open) "端口开放 · ${r.latencyMs} ms" else "未连通 · ${r.error}",
                                color = if (r.open) ToolGreen else ToolRed,
                                fontSize = 13.sp,
                                fontWeight = FontWeight.SemiBold
                            )
                            if (r.open) {
                                TextButton(onClick = { onEditFrp(r.host, r.port) }) {
                                    Text("用此端口添加 frp TCP 隧道")
                                }
                            }
                        }
                    }
                }
            }

            item {
                Card(Modifier.fillMaxWidth(), shape = RoundedCornerShape(18.dp)) {
                    Column(Modifier.padding(16.dp)) {
                        Text("端口扫描", fontSize = 16.sp, fontWeight = FontWeight.SemiBold)
                        Text(
                            "扫描上方主机的 TCP 端口。请只扫描自己的设备或已获授权的主机。",
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.padding(vertical = 6.dp)
                        )
                        Row {
                            OutlinedTextField(
                                value = rangeStart,
                                onValueChange = { rangeStart = it.filter(Char::isDigit).take(5) },
                                label = { Text("起始") },
                                singleLine = true,
                                modifier = Modifier.weight(1f)
                            )
                            Spacer(Modifier.width(8.dp))
                            OutlinedTextField(
                                value = rangeEnd,
                                onValueChange = { rangeEnd = it.filter(Char::isDigit).take(5) },
                                label = { Text("结束") },
                                singleLine = true,
                                modifier = Modifier.weight(1f)
                            )
                        }
                        Spacer(Modifier.height(8.dp))
                        Row {
                            OutlinedButton(
                                enabled = !scanning,
                                onClick = { startScan(NetworkTools.commonPorts) },
                                modifier = Modifier.weight(1f)
                            ) { Text("常用端口", fontSize = 12.sp) }
                            Spacer(Modifier.width(8.dp))
                            Button(
                                enabled = !scanning,
                                onClick = {
                                    val start = rangeStart.toIntOrNull()
                                    val end = rangeEnd.toIntOrNull()
                                    when {
                                        start == null || end == null || start !in 1..65535 || end !in 1..65535 || start > end ->
                                            message = "端口范围无效"
                                        end - start + 1 > 2048 -> message = "单次最多扫描 2048 个端口"
                                        else -> startScan((start..end).toList())
                                    }
                                },
                                modifier = Modifier.weight(1f)
                            ) { Text("扫描范围", fontSize = 12.sp) }
                        }
                        if (scanning) {
                            Spacer(Modifier.height(8.dp))
                            Text("已检测 $progressDone / $progressTotal，发现 ${openPorts.size} 个", fontSize = 12.sp)
                            TextButton(onClick = { scanJob?.cancel() }) { Text("取消扫描") }
                        }
                        if (message.isNotBlank()) {
                            Text(message, fontSize = 11.sp, color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(top = 6.dp))
                        }
                    }
                }
            }

            items(openPorts, key = { it.port }) { result ->
                Card(Modifier.fillMaxWidth(), shape = RoundedCornerShape(14.dp)) {
                    Row(Modifier.padding(horizontal = 14.dp, vertical = 8.dp), verticalAlignment = Alignment.CenterVertically) {
                        Column(Modifier.weight(1f)) {
                            Text("${result.port} · ${serviceName(result.port)}", fontWeight = FontWeight.SemiBold, fontSize = 14.sp)
                            Text("开放 · ${result.latencyMs} ms", color = ToolGreen, fontSize = 11.sp)
                        }
                        TextButton(onClick = { onUseQuick(quickTarget(result.port)) }) { Text("快速", fontSize = 12.sp) }
                        TextButton(onClick = { onEditFrp(result.host, result.port) }) { Text("frp", fontSize = 12.sp) }
                    }
                }
            }

            item {
                Card(Modifier.fillMaxWidth(), shape = RoundedCornerShape(18.dp)) {
                    Column(Modifier.padding(16.dp)) {
                        Text("连接诊断", fontSize = 16.sp, fontWeight = FontWeight.SemiBold)
                        Text(
                            "生成可发给节点服务商的诊断报告，包含网络地址、运行状态和最近日志，不包含服务器 Token。",
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.padding(vertical = 6.dp)
                        )
                        OutlinedButton(onClick = { copy("diagnostic", NetworkTools.diagnosticReport(ctx)) }) {
                            Text("复制脱敏诊断报告")
                        }
                    }
                }
            }
            item { Spacer(Modifier.height(24.dp)) }
        }
    }
}

private fun serviceName(port: Int): String = when (port) {
    22 -> "SSH"
    53 -> "DNS"
    80, 8080, 8081, 8000, 8008 -> "HTTP"
    443, 8443 -> "HTTPS"
    1080 -> "SOCKS"
    3000, 5173 -> "Web 开发"
    3306 -> "MySQL"
    5432 -> "PostgreSQL"
    6379 -> "Redis"
    27017 -> "MongoDB"
    25565 -> "Minecraft"
    3389 -> "RDP"
    5900 -> "VNC"
    else -> "TCP 服务"
}
