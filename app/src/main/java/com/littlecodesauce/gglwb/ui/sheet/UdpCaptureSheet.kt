package com.littlecodesauce.gglwb.ui.sheet

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextRange
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Ui
import com.littlecodesauce.gglwb.net.UdpCaptureHub
import com.littlecodesauce.gglwb.net.UdpPacket
import com.littlecodesauce.gglwb.ui.components.GgTextField
import com.littlecodesauce.gglwb.ui.components.NextSheetCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.monoStyle
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.Rose
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** UDP 抓包设置与实时报文列表 */
@Composable
fun UdpCaptureSheet(ui: Ui) {
    val context = LocalContext.current
    val state by UdpCaptureHub.state.collectAsState()

    var uidTf by remember { mutableStateOf(TextFieldValue("")) }
    var pidTf by remember { mutableStateOf(TextFieldValue("")) }
    var fdTf by remember { mutableStateOf(TextFieldValue("")) }
    var localPortTf by remember { mutableStateOf(TextFieldValue("")) }
    var remotePortTf by remember { mutableStateOf(TextFieldValue("")) }

    fun textOf(tf: TextFieldValue): String = tf.text.trim()

    NextSheetCard(
        title = "UDP 抓包",
        onDismiss = { Session.popSheet() },
        maxBodyHeight = 760
    ) {
        Column(
            Modifier
                .fillMaxWidth()
                .verticalScroll(rememberScrollState())
        ) {
            Text(
                tr("需要 Root。当前为 AF_PACKET 用户态抓包（非内核 kprobe），不接管网络、不影响应用联网；抓包文件可导出 pcap 用 Wireshark 打开。"),
                color = Rose.TextSecond,
                fontSize = fsp(12.5f)
            )
            Spacer(Modifier.height(10.dp))

            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                NumField("UID", uidTf, Modifier.weight(1f)) { uidTf = it }
                NumField("PID", pidTf, Modifier.weight(1f)) { pidTf = it }
                NumField("FD", fdTf, Modifier.weight(1f)) { fdTf = it }
            }
            Spacer(Modifier.height(8.dp))
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                NumField("本地端口", localPortTf, Modifier.weight(1f)) { localPortTf = it }
                NumField("远端端口", remotePortTf, Modifier.weight(1f)) { remotePortTf = it }
            }

            Spacer(Modifier.height(12.dp))
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                RoseButton(
                    label = "开始抓包",
                    modifier = Modifier.weight(1f).height(40.dp),
                    enabled = !state.running,
                    filled = true
                ) {
                    val fd = textOf(fdTf).toIntOrNull()
                    val pid = textOf(pidTf).toIntOrNull()
                    if (fd != null && pid == null) {
                        Session.toast("FD 过滤需要同时填写 PID")
                    } else {
                        UdpCaptureHub.start(
                            context = context,
                            uid = textOf(uidTf).toIntOrNull(),
                            pid = pid,
                            fd = fd,
                            localPort = textOf(localPortTf).toIntOrNull(),
                            remotePort = textOf(remotePortTf).toIntOrNull()
                        )
                    }
                }
                RoseButton(
                    label = "停止",
                    modifier = Modifier.weight(1f).height(40.dp),
                    enabled = state.running
                ) {
                    UdpCaptureHub.stop(context)
                }
            }
            Spacer(Modifier.height(8.dp))
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                RoseButton(
                    label = "清空",
                    modifier = Modifier.weight(1f).height(40.dp)
                ) {
                    UdpCaptureHub.clear()
                }
                RoseButton(
                    label = "导出 PCAP",
                    modifier = Modifier.weight(1f).height(40.dp)
                ) {
                    UdpCaptureHub.exportPcap(context)
                }
            }

            Spacer(Modifier.height(10.dp))
            Text(
                tr("已抓包 ${state.total} 条 · ${formatBytes(state.bytes)} · ${if (state.running) "运行中" else "已停止"}"),
                style = monoStyle(12, if (state.running) Rose.Green else Rose.TextSecond)
            )
            state.error?.let { err ->
                Spacer(Modifier.height(4.dp))
                Text(tr(err), color = Rose.Red, fontSize = fsp(12f))
            }
            state.pcapPath?.let { path ->
                Spacer(Modifier.height(4.dp))
                Text(
                    path,
                    style = monoStyle(11, Rose.TextDim),
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }

            Spacer(Modifier.height(8.dp))
            if (state.packets.isEmpty()) {
                Text(tr("暂无匹配的 UDP 报文"), color = Rose.TextDim, fontSize = fsp(12f))
            } else {
                LazyColumn(Modifier.fillMaxWidth().heightIn(max = 220.dp)) {
                    items(state.packets.asReversed()) { pkt ->
                        PacketRow(pkt)
                    }
                }
            }
        }
    }
}

@Composable
private fun NumField(
    label: String,
    value: TextFieldValue,
    modifier: Modifier = Modifier,
    onChange: (TextFieldValue) -> Unit
) {
    Column(modifier) {
        Text(tr(label), color = Rose.TextSecond, fontSize = fsp(12f))
        Spacer(Modifier.height(2.dp))
        Box(
            Modifier
                .fillMaxWidth()
                .height(34.dp),
            contentAlignment = androidx.compose.ui.Alignment.CenterStart
        ) {
            GgTextField(
                value = value,
                onValueChange = { input ->
                    val filtered = input.text.filter { it.isDigit() }
                    onChange(TextFieldValue(filtered, TextRange(filtered.length)))
                },
                modifier = Modifier.fillMaxWidth(),
                placeholder = tr("不限"),
                textStyle = monoStyle(15, Rose.Text),
                cursorColor = Rose.Primary,
                suppressSystemKeyboard = false
            )
        }
        Box(Modifier.fillMaxWidth().height(1.dp).background(Rose.Divider))
    }
}

@Composable
private fun PacketRow(pkt: UdpPacket) {
    val time = remember(pkt.timeMs) {
        SimpleDateFormat("HH:mm:ss.SSS", Locale.US).format(Date(pkt.timeMs))
    }
    Column(Modifier.fillMaxWidth().padding(vertical = 4.dp)) {
        Text(
            "$time  ${pkt.srcIp}:${pkt.srcPort} → ${pkt.dstIp}:${pkt.dstPort}  ${pkt.length}B",
            style = monoStyle(11, Rose.Text),
            maxLines = 1,
            overflow = TextOverflow.Ellipsis
        )
        if (pkt.payloadHexPreview.isNotEmpty()) {
            Text(
                pkt.payloadHexPreview,
                style = monoStyle(10, Rose.TextSecond),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
        }
    }
}

private fun formatBytes(bytes: Long): String = when {
    bytes >= 1024L * 1024L -> String.format(Locale.US, "%.1f MB", bytes / (1024.0 * 1024.0))
    bytes >= 1024L -> String.format(Locale.US, "%.1f KB", bytes / 1024.0)
    else -> "$bytes B"
}
