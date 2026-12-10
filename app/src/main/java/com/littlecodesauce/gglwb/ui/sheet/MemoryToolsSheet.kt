package com.littlecodesauce.gglwb.ui.sheet

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.TextRange
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.core.MemoryMathOp
import com.littlecodesauce.gglwb.core.NextTab
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Ui
import com.littlecodesauce.gglwb.engine.Formatter
import com.littlecodesauce.gglwb.model.MemoryItem
import com.littlecodesauce.gglwb.model.ValueType
import com.littlecodesauce.gglwb.ui.components.GgSegmentTab
import com.littlecodesauce.gglwb.ui.components.GgTextField
import com.littlecodesauce.gglwb.ui.components.NextSheetCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.monoStyle
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.Rose
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * 内存辅助工具：面向游戏辅助场景的高频内存操作合集。
 * - 指针链解析：基址 + 多级偏移实时解析，可一键并入保存列表并冻结；
 * - 批量四则运算：按条目自身类型执行 加/减/乘/除/设为，兼容加密条目；
 * - 内存快照：记录当前数值，稍后对比并把发生变化的地址载入搜索结果；
 * - 一键冻结 / 解冻与地址批量复制。
 */
@Composable
fun MemoryToolsSheet(ui: Ui) {
    val scope = rememberCoroutineScope()
    val clipboard = LocalClipboardManager.current

    var baseTf by remember { mutableStateOf(TextFieldValue("", TextRange(0))) }
    var offsetsTf by remember { mutableStateOf(TextFieldValue("", TextRange(0))) }
    var pointerAddr by remember { mutableStateOf<Long?>(null) }
    var pointerValue by remember { mutableLongStateOf(0L) }
    var pointerResult by remember { mutableStateOf<String?>(null) }

    var mathOp by remember { mutableIntStateOf(0) }
    var mathValueTf by remember { mutableStateOf(TextFieldValue("", TextRange(0))) }

    val listCount = when (ui.tab) {
        NextTab.SEARCH_LIST -> ui.results.size
        NextTab.SAVED_LIST -> ui.saved.size
        NextTab.MEMORY -> ui.memoryRows.size
        else -> 0
    }
    val checkedCount = ui.selectedCount
    val effectiveCount = if (checkedCount > 0) checkedCount else listCount

    val snapshotTimeText = remember(ui.snapshotTimeMs) {
        if (ui.snapshotTimeMs > 0L) {
            SimpleDateFormat("HH:mm:ss", Locale.getDefault()).format(Date(ui.snapshotTimeMs))
        } else ""
    }

    fun currentTargets(): List<MemoryItem> {
        return Session.checkedItems().ifEmpty {
            when (ui.tab) {
                NextTab.SEARCH_LIST -> ui.results
                NextTab.SAVED_LIST -> ui.saved
                NextTab.MEMORY -> ui.memoryRows
                else -> emptyList()
            }
        }
    }

    fun resolvePointer() {
        if (!ui.attachedOk) {
            Session.toast(tr("请先附加目标进程"))
            return
        }
        val base = parsePointerBase(baseTf.text)
        val offsets = parsePointerOffsets(offsetsTf.text)
        if (base == null) {
            Session.toast(tr("基址格式错误，例如 0x7FF6A0C0"))
            return
        }
        if (offsets == null || offsets.isEmpty()) {
            Session.toast(tr("偏移格式错误，例如 0x10, 0x20, -0x8"))
            return
        }
        scope.launch {
            val engine = Session.engineForMcp()
            val addr = withContext(Dispatchers.IO) { engine.readPointerChain(base, offsets) }
            if (addr == null) {
                pointerAddr = null
                pointerResult = tr("解析失败：指针链不可读或中间节点为空")
            } else {
                val value = withContext(Dispatchers.IO) { engine.read(addr, ValueType.DWORD) }
                pointerAddr = addr
                pointerValue = value
                pointerResult = buildString {
                    append(tr("最终地址: ")).append("0x")
                    append(java.lang.Long.toHexString(addr).uppercase())
                    append("\n")
                    append(tr("当前值(Dword): ")).append(Formatter.signed(value, 4))
                }
            }
        }
    }

    NextSheetCard(
        title = tr("内存辅助工具"),
        subtitle = tr("批量运算 · 指针链 · 快照对比 · 一键冻结"),
        onDismiss = Session::closeSheet,
        maxBodyHeight = 780
    ) {
        Column(Modifier.verticalScroll(rememberScrollState())) {
            Text(
                text = tr("目标进程：") + (ui.target?.label ?: tr("未附加")),
                color = if (ui.attachedOk) Rose.Green else Rose.TextDim,
                fontSize = fsp(11f),
                modifier = Modifier.padding(start = 4.dp, bottom = 8.dp)
            )

            // ---------- 指针链解析 ----------
            MemSection(
                title = tr("指针链解析"),
                desc = tr("基址 + 多级偏移（支持 0x10 / 16 / -0x8），解析后可保存并冻结")
            ) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(tr("基址"), color = Rose.TextSecond, fontSize = fsp(12f))
                    Spacer(Modifier.width(8.dp))
                    GgTextField(
                        value = baseTf,
                        onValueChange = { baseTf = it },
                        placeholder = "0x7FF6A0C0",
                        modifier = Modifier.weight(1f).height(36.dp),
                        textStyle = monoStyle(14, Rose.Text),
                        cursorColor = Rose.Primary,
                        suppressSystemKeyboard = false
                    )
                }
                Spacer(Modifier.height(6.dp))
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(tr("偏移"), color = Rose.TextSecond, fontSize = fsp(12f))
                    Spacer(Modifier.width(8.dp))
                    GgTextField(
                        value = offsetsTf,
                        onValueChange = { offsetsTf = it },
                        placeholder = "0x10, 0x20, -0x8",
                        modifier = Modifier.weight(1f).height(36.dp),
                        textStyle = monoStyle(14, Rose.Text),
                        cursorColor = Rose.Primary,
                        suppressSystemKeyboard = false
                    )
                }
                Spacer(Modifier.height(8.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    RoseButton(
                        label = tr("解析指针链"),
                        filled = true,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) { resolvePointer() }
                    RoseButton(
                        label = tr("保存并冻结"),
                        enabled = pointerAddr != null,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) {
                        val addr = pointerAddr ?: return@RoseButton
                        Session.saveExternalItem(
                            MemoryItem(
                                address = addr,
                                value = pointerValue,
                                flags = ValueType.DWORD,
                                freeze = true
                            ),
                            freezeAtCurrentValue = true
                        )
                        Session.closeSheet()
                    }
                }
                pointerResult?.let {
                    Spacer(Modifier.height(8.dp))
                    Text(
                        text = it,
                        style = monoStyle(12, Rose.Green),
                        lineHeight = fsp(17f)
                    )
                }
            }

            Spacer(Modifier.height(10.dp))

            // ---------- 批量运算 ----------
            MemSection(
                title = tr("批量四则运算"),
                desc = tr("优先对已勾选项目生效；未勾选时对当前列表全部生效，加密条目自动重编码")
            ) {
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    MemoryMathOp.entries.forEachIndexed { index, op ->
                        GgSegmentTab(
                            label = tr(op.title),
                            selected = mathOp == index,
                            modifier = Modifier.weight(1f),
                            onClick = { mathOp = index }
                        )
                    }
                }
                Spacer(Modifier.height(8.dp))
                Row(verticalAlignment = Alignment.CenterVertically) {
                    GgTextField(
                        value = mathValueTf,
                        onValueChange = { mathValueTf = it },
                        placeholder = tr("运算数值，例如 100 / 0.5 / 0x10"),
                        modifier = Modifier.weight(1f).height(38.dp),
                        textStyle = monoStyle(14, Rose.Text),
                        cursorColor = Rose.Primary,
                        suppressSystemKeyboard = false
                    )
                    Spacer(Modifier.width(8.dp))
                    RoseButton(
                        label = tr("执行"),
                        filled = true,
                        enabled = effectiveCount > 0,
                        modifier = Modifier.width(84.dp).height(38.dp)
                    ) {
                        Session.batchMath(
                            currentTargets(),
                            MemoryMathOp.entries[mathOp],
                            mathValueTf.text
                        )
                    }
                }
                Spacer(Modifier.height(6.dp))
                Text(
                    text = if (checkedCount > 0) {
                        tr("当前已勾选") + " $checkedCount " + tr("项")
                    } else {
                        tr("当前列表") + " $listCount " + tr("项（未勾选）")
                    },
                    color = Rose.TextDim,
                    fontSize = fsp(10.5f)
                )
            }

            Spacer(Modifier.height(10.dp))

            // ---------- 内存快照 ----------
            MemSection(
                title = tr("内存快照对比"),
                desc = tr("记录当前数值快照，稍后重新读取并把变化的地址载入搜索结果")
            ) {
                Text(
                    text = if (ui.snapshotCount > 0) {
                        tr("快照") + "：${ui.snapshotCount} " + tr("项") +
                            (if (snapshotTimeText.isNotEmpty()) " · $snapshotTimeText" else "")
                    } else {
                        tr("尚未记录快照")
                    },
                    color = if (ui.snapshotCount > 0) Rose.Primary else Rose.TextDim,
                    fontSize = fsp(11f)
                )
                Spacer(Modifier.height(8.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    RoseButton(
                        label = tr("记录当前快照"),
                        filled = true,
                        enabled = effectiveCount > 0,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) { Session.captureMemorySnapshot() }
                    RoseButton(
                        label = tr("对比并载入变化"),
                        enabled = ui.snapshotCount > 0,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) { Session.compareMemorySnapshot() }
                }
            }

            Spacer(Modifier.height(10.dp))

            // ---------- 冻结 / 解冻 / 复制地址 ----------
            MemSection(
                title = tr("冻结与地址"),
                desc = tr("冻结会自动并入保存列表并锁值；解冻仅影响当前列表对应地址")
            ) {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    RoseButton(
                        label = tr("冻结当前列表"),
                        filled = true,
                        enabled = effectiveCount > 0,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) { Session.freezeAllVisible(true) }
                    RoseButton(
                        label = tr("解冻当前列表"),
                        enabled = effectiveCount > 0,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) { Session.freezeAllVisible(false) }
                }
                Spacer(Modifier.height(8.dp))
                RoseButton(
                    label = tr("复制当前列表地址"),
                    enabled = effectiveCount > 0,
                    modifier = Modifier.fillMaxWidth().height(36.dp)
                ) {
                    val targets = currentTargets()
                    if (targets.isEmpty()) {
                        Session.toast(tr("当前列表没有地址"))
                    } else {
                        val text = targets.joinToString("\n") {
                            "0x" + java.lang.Long.toHexString(it.address).uppercase()
                        }
                        clipboard.setText(AnnotatedString(text))
                        Session.toast(tr("已复制") + " ${targets.size} " + tr("个地址"))
                    }
                }
            }

            Spacer(Modifier.height(12.dp))
        }
    }
}

@Composable
private fun MemSection(
    title: String,
    desc: String? = null,
    content: @Composable ColumnScope.() -> Unit
) {
    Column(
        Modifier
            .fillMaxWidth()
            .background(Rose.CardHigh, GgShapes.Lg)
            .border(GgBorder.Thin, Rose.Divider, GgShapes.Lg)
            .padding(12.dp)
    ) {
        Text(
            text = title,
            color = Rose.Text,
            fontSize = fsp(13.5f),
            fontWeight = FontWeight.SemiBold
        )
        if (desc != null) {
            Spacer(Modifier.height(3.dp))
            Text(
                text = desc,
                color = Rose.TextDim,
                fontSize = fsp(10.5f),
                lineHeight = fsp(15f)
            )
        }
        Spacer(Modifier.height(8.dp))
        content()
    }
}

private fun parsePointerBase(text: String): Long? {
    val s = text.trim()
    if (s.isEmpty()) return null
    return runCatching {
        if (s.startsWith("0x", true)) {
            java.lang.Long.parseLong(s.substring(2), 16)
        } else {
            java.lang.Long.parseLong(s)
        }
    }.getOrNull()
}

private fun parsePointerOffsetToken(token: String): Long? {
    val raw = token.trim()
    if (raw.isEmpty()) return null
    val negative = raw.startsWith("-")
    val body = raw.removePrefix("+").removePrefix("-")
    if (body.isEmpty()) return null
    val hex = body.startsWith("0x", true) ||
        body.any { it in 'a'..'f' || it in 'A'..'F' }
    val value = runCatching {
        if (hex) {
            java.lang.Long.parseLong(body.removePrefix("0x").removePrefix("0X"), 16)
        } else {
            java.lang.Long.parseLong(body)
        }
    }.getOrNull() ?: return null
    return if (negative) -value else value
}

private fun parsePointerOffsets(text: String): LongArray? {
    val tokens = text.split(',', '，', ';', '；', ' ', '\n', '\t').filter { it.isNotBlank() }
    if (tokens.isEmpty()) return null
    val out = LongArray(tokens.size)
    for (i in tokens.indices) {
        out[i] = parsePointerOffsetToken(tokens[i]) ?: return null
    }
    return out
}
