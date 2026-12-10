package com.littlecodesauce.gglwb.ui.sheet

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.engine.BpPatchCore
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgInputBox
import com.littlecodesauce.gglwb.ui.components.GgTextField
import com.littlecodesauce.gglwb.ui.components.NextSheetCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.monoStyle
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgControlHeight
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose
import kotlinx.coroutines.launch

/**
 * 断点语义分析与一键补丁（移植自 GGLwb 的 BpAnalyzeSheet + BpPatchCore）。
 *
 * - 展示最新命中的 PC / 模块偏移 / 指令 / 命中值来源寄存器
 * - 反汇编 PC 前后各 8 条，按语义着色标注（写内存 / 读内存 / 条件跳转 / 常量 / 调用）
 * - 给出补丁候选，一键汇编写回并自动备份到保存列表（note 前缀 patch备份），可回滚
 * - 额外支持手写汇编补丁
 */
@Composable
fun BpAnalyzeSheet(bpId: Int, onDismiss: () -> Unit) {
    val scope = rememberCoroutineScope()
    var loading by remember { mutableStateOf(true) }
    var report by remember { mutableStateOf<BpPatchCore.BpAnalysis?>(null) }
    var error by remember { mutableStateOf<String?>(null) }
    var hint by remember { mutableStateOf<String?>(null) }
    var busy by remember { mutableStateOf(false) }
    var customAsm by remember { mutableStateOf(TextFieldValue("")) }

    suspend fun reload() {
        loading = true
        error = null
        when (val outcome = BpPatchCore.analyzeBp(bpId)) {
            is BpPatchCore.Outcome.Ok -> {
                @Suppress("UNCHECKED_CAST")
                report = outcome.value as BpPatchCore.BpAnalysis
                if (customAsm.text.isBlank()) {
                    val best = report?.patchCandidates?.firstOrNull()?.patchAsm.orEmpty()
                    if (best.isNotBlank()) customAsm = TextFieldValue(best)
                }
            }
            is BpPatchCore.Outcome.Err -> {
                report = null
                error = "${outcome.code}: ${outcome.message}"
            }
        }
        loading = false
    }

    LaunchedEffect(bpId) { reload() }

    fun applyPatch(address: Long, asm: String) {
        if (busy) return
        busy = true
        hint = null
        scope.launch {
            val arch = report?.hit?.arch
            when (val outcome = BpPatchCore.patchAt(address, asm, arch, "断点#$bpId 语义补丁")) {
                is BpPatchCore.Outcome.Ok -> {
                    @Suppress("UNCHECKED_CAST")
                    val rec = outcome.value as BpPatchCore.PatchRecord
                    hint = tr("已写入 ") + BpPatchCore.hex(rec.address) + "  " + rec.newBytes.size + tr(" 字节，原字节已备份")
                    reload()
                }
                is BpPatchCore.Outcome.Err -> hint = "${outcome.code}: ${outcome.message}"
            }
            busy = false
        }
    }

    fun rollback(address: Long) {
        if (busy) return
        busy = true
        hint = null
        scope.launch {
            when (val outcome = BpPatchCore.rollback(address)) {
                is BpPatchCore.Outcome.Ok -> {
                    @Suppress("UNCHECKED_CAST")
                    val rec = outcome.value as BpPatchCore.RollbackRecord
                    hint = tr("已回滚 ") + BpPatchCore.hex(rec.address) + "  " + rec.restoredBytes.size + tr(" 字节")
                    reload()
                }
                is BpPatchCore.Outcome.Err -> hint = "${outcome.code}: ${outcome.message}"
            }
            busy = false
        }
    }

    NextSheetCard(
        title = tr("断点语义分析与补丁"),
        subtitle = "#$bpId" + (report?.hit?.let { "  " + it.bpAddressHex + "  " + it.disasm } ?: ""),
        onDismiss = onDismiss,
        maxBodyHeight = 780
    ) {
        Column(
            modifier = Modifier.verticalScroll(rememberScrollState()),
            verticalArrangement = Arrangement.spacedBy(GgSpacing.Md)
        ) {
            if (loading) {
                Text(tr("正在分析断点命中…"), color = Rose.TextSecond, fontSize = fsp(12f))
            }
            error?.let {
                Text(it, color = Rose.Red, fontSize = fsp(12f))
            }

            report?.let { rp ->
                // 命中摘要
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(GgShapes.Md)
                        .background(Rose.CardHigh)
                        .border(GgBorder.Thin, Rose.Divider, GgShapes.Md)
                        .padding(GgSpacing.Lg),
                    verticalArrangement = Arrangement.spacedBy(GgSpacing.Xs)
                ) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        GgBadge(rp.hit.bpTypeLabel, monospace = true)
                        Spacer(Modifier.width(GgSpacing.Sm))
                        GgBadge(rp.hit.modeBadge, textColor = Rose.Green, monospace = true)
                        Spacer(Modifier.width(GgSpacing.Sm))
                        GgBadge(rp.hit.arch.displayName, textColor = Rose.Yellow)
                        Spacer(Modifier.weight(1f))
                        Text(
                            tr("命中 ") + rp.hit.totalHits + " / " + rp.hit.hitGroups + tr(" 组"),
                            style = monoStyle(11, Rose.TextSecond)
                        )
                    }
                    Text("PC  " + rp.hit.pcHex, style = monoStyle(13, Rose.Text, weight = FontWeight.SemiBold))
                    Text(
                        (rp.hit.module.ifBlank { "?" }) + " + " + rp.hit.moduleOffsetHex,
                        style = monoStyle(11.5f.toInt(), Rose.TextSecond)
                    )
                    Text(
                        tr("指令 ") + rp.hit.insnHex + "   " + rp.hit.disasm,
                        style = monoStyle(11, Rose.Primary)
                    )
                    Text(
                        tr("线程 ") + rp.hit.tid + "   " + tr("命中值来自 ") +
                            (rp.hit.matchedRegs.joinToString(" ").ifBlank { tr("无寄存器匹配") }),
                        style = monoStyle(11, Rose.TextSecond)
                    )
                }

                // 反汇编上下文
                Text(tr("指令上下文（★ 为命中点）"), color = Rose.TextSecond, fontSize = fsp(12f))
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(GgShapes.Md)
                        .background(Rose.CardHigh)
                        .border(GgBorder.Thin, Rose.Divider, GgShapes.Md),
                    verticalArrangement = Arrangement.spacedBy(2.dp)
                ) {
                    rp.instructions.forEach { insn ->
                        val rowBg = if (insn.starred) Rose.Primary.copy(alpha = 0.16f) else Rose.CardHigh
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .background(rowBg)
                                .horizontalScroll(rememberScrollState())
                                .padding(horizontal = GgSpacing.Md, vertical = 3.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Text(
                                text = (if (insn.starred) "★ " else "  ") + BpPatchCore.hex(insn.address),
                                style = monoStyle(10, if (insn.starred) Rose.Primary else Rose.TextDim)
                            )
                            Spacer(Modifier.width(GgSpacing.Md))
                            Text(
                                text = insn.text.ifBlank { insn.machineCode },
                                style = monoStyle(
                                    12,
                                    if (insn.starred) Rose.Text else Rose.TextSecond,
                                    weight = if (insn.starred) FontWeight.SemiBold else FontWeight.Normal
                                )
                            )
                            if (insn.semanticTag.isNotBlank()) {
                                Spacer(Modifier.width(GgSpacing.Sm))
                                GgBadge(
                                    insn.semanticTag,
                                    textColor = Rose.Yellow,
                                    fontSize = 10f,
                                    verticalPadding = 2.dp,
                                    horizontalPadding = 6.dp,
                                    translate = false
                                )
                            }
                        }
                    }
                }

                // 补丁候选
                if (rp.patchCandidates.isEmpty()) {
                    Text(tr("未生成补丁候选，可直接在下方手写汇编"), color = Rose.TextDim, fontSize = fsp(11.5f))
                } else {
                    Text(tr("补丁候选"), color = Rose.TextSecond, fontSize = fsp(12f))
                    rp.patchCandidates.forEach { cand ->
                        Column(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(GgShapes.Md)
                                .background(Rose.CardHigh)
                                .border(GgBorder.Thin, Rose.Divider, GgShapes.Md)
                                .padding(GgSpacing.Lg),
                            verticalArrangement = Arrangement.spacedBy(5.dp)
                        ) {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Text(BpPatchCore.hex(cand.address), style = monoStyle(12, Rose.Text, weight = FontWeight.SemiBold))
                                Spacer(Modifier.width(GgSpacing.Sm))
                                GgBadge(
                                    cand.risk,
                                    textColor = if (cand.risk.contains("高") || cand.risk.contains("high", true)) Rose.Red else Rose.Yellow,
                                    fontSize = 10f,
                                    translate = false
                                )
                            }
                            Text(cand.suggestion, color = Rose.TextSecond, fontSize = fsp(11.5f))
                            Text(
                                cand.currentAsm + "  →  " + cand.patchAsm,
                                style = monoStyle(11.5f.toInt(), Rose.Primary)
                            )
                            Row {
                                RoseButton(
                                    label = tr("应用补丁"),
                                    filled = true,
                                    enabled = !busy,
                                    modifier = Modifier.height(GgControlHeight.Chip)
                                ) { applyPatch(cand.address, cand.patchAsm) }
                                Spacer(Modifier.width(GgSpacing.Md))
                                RoseButton(
                                    label = tr("回滚"),
                                    enabled = !busy,
                                    modifier = Modifier.height(GgControlHeight.Chip)
                                ) { rollback(cand.address) }
                            }
                        }
                    }
                }

                // 手写汇编补丁
                Text(tr("自定义汇编补丁"), color = Rose.TextSecond, fontSize = fsp(12f))
                GgInputBox(height = GgControlHeight.Row, shape = GgShapes.Md) {
                    BasicTextField(
                        value = customAsm,
                        onValueChange = { customAsm = it },
                        modifier = Modifier.weight(1f),
                        textStyle = monoStyle(13, Rose.Text),
                        singleLine = true,
                        cursorBrush = SolidColor(Rose.Primary)
                    )
                }
                Row {
                    RoseButton(
                        label = tr("写入命中指令"),
                        filled = true,
                        enabled = !busy,
                        modifier = Modifier.height(GgControlHeight.Chip)
                    ) { applyPatch(rp.hit.pc, customAsm.text) }
                    Spacer(Modifier.width(GgSpacing.Md))
                    RoseButton(
                        label = tr("重新分析"),
                        enabled = !busy,
                        modifier = Modifier.height(GgControlHeight.Chip)
                    ) {
                        scope.launch { reload() }
                    }
                }
                hint?.let {
                    Text(it, color = Rose.Green, fontSize = fsp(11.5f))
                }
            }

            Spacer(Modifier.height(GgSpacing.Xs))
            Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.End) {
                RoseButton(tr("关闭"), Modifier.width(88.dp).height(GgControlHeight.Chip)) { onDismiss() }
            }
        }
    }
}
