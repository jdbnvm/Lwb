package com.littlecodesauce.gglwb.engine

import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.model.AsmArch
import com.littlecodesauce.gglwb.model.MemoryItem
import com.littlecodesauce.gglwb.model.ValueType
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * 「断点命中 → 语义分析 → 一键汇编补丁」闭环核心（移植自 GGLwb 内核的 BpPatchCore）。
 *
 * - [analyzeBp]：取断点最新命中，反汇编 PC 前 8 条 + 后 8 条，按规则做语义标注并生成补丁候选；
 * - [patchAt]：读原字节 → 保存列表备份（note = "patch备份 原字节=…"）→ 汇编并写入；
 * - [rollback]：按地址从保存列表找回备份条目，写回原字节并删除条目。
 *
 * 调试页 UI 与 MCP 工具（bp_analyze / bp_patch / patch_rollback）共用同一实现。
 */
internal object BpPatchCore {

    /** 备份条目 note 前缀，回滚时以此定位 */
    const val BACKUP_NOTE_PREFIX = "patch备份"

    sealed class Outcome<out T> {
        data class Ok<T>(val value: T) : Outcome<T>()
        data class Err(val code: String, val message: String) : Outcome<Nothing>()
    }

    /** 单条指令的语义标注结果 */
    data class SemInsn(
        val address: Long,
        val machineCode: String,
        val mnemonic: String,
        val text: String,
        val semanticTag: String,
        val starred: Boolean
    )

    /** 补丁候选 */
    data class PatchCandidate(
        val address: Long,
        val currentAsm: String,
        val suggestion: String,
        val patchAsm: String,
        val risk: String
    )

    /** 最新命中摘要 */
    data class HitSummary(
        val bpId: Int,
        val bpAddress: Long,
        val bpTypeLabel: String,
        val modeBadge: String,
        val totalHits: Long,
        val hitGroups: Int,
        val pc: Long,
        val module: String,
        val moduleOffsetHex: String,
        val insnHex: String,
        val disasm: String,
        val count: Long,
        val tid: Int,
        val arch: AsmArch,
        /** 值等于断点监视地址的寄存器（Wn 归一化为 Xn） */
        val matchedRegs: List<String>
    ) {
        val pcHex: String get() = hex(pc)
        val bpAddressHex: String get() = hex(bpAddress)
    }

    /** 一次断点分析的完整报告 */
    data class BpAnalysis(
        val hit: HitSummary,
        val instructions: List<SemInsn>,
        val patchCandidates: List<PatchCandidate>
    )

    data class PatchRecord(
        val address: Long,
        val newBytes: ByteArray,
        val originalBytes: ByteArray,
        val note: String
    )

    data class RollbackRecord(
        val address: Long,
        val restoredBytes: ByteArray,
        val note: String
    )

    fun hex(value: Long): String = "0x" + java.lang.Long.toUnsignedString(value, 16).uppercase()

    private fun isAttached(): Boolean = Session.ui.value.target != null

    private fun engine(): MemoryEngine = Session.engineForMcp()

    // ============ 语义分析 ============

    suspend fun analyzeBp(bpId: Int): Outcome<BpAnalysis> {
        if (bpId <= 0) return Outcome.Err("BAD_ARGUMENT", "bpId must be a positive breakpoint id")
        if (!isAttached()) return Outcome.Err("NOT_ATTACHED", "Engine is not attached to a target process")
        if (!AsmEngineManager.status.capstoneReady) {
            return Outcome.Err("ASM_PACK_MISSING", "Capstone disassembler unavailable")
        }
        val bp = withContext(Dispatchers.IO) {
            engine().bpSnapshot().firstOrNull { it.id == bpId }
        } ?: return Outcome.Err("BP_NOT_FOUND", "Breakpoint #$bpId not found")

        val hit = bp.hits.lastOrNull()
            ?: return Outcome.Err("NO_HITS", "Breakpoint #$bpId has no hits yet")

        val arch = AsmEngineManager.archFromString(hit.arch)
        val step = arch.fixedStep.coerceIn(1, 8)
        val matchedRegs = hit.gprs
            .filter { it.value == bp.address }
            .map { normalizeRegName(it.name) }
            .toSet()

        val hitSummary = HitSummary(
            bpId = bp.id,
            bpAddress = bp.address,
            bpTypeLabel = bp.type.label,
            modeBadge = bp.mode.label,
            totalHits = bp.totalHits,
            hitGroups = bp.hits.size,
            pc = hit.pc,
            module = hit.moduleName,
            moduleOffsetHex = hex(hit.moduleOffset),
            insnHex = hit.insnHex.uppercase(),
            disasm = hit.disasmText,
            count = hit.count,
            tid = hit.tid,
            arch = arch,
            matchedRegs = matchedRegs.sorted()
        )

        val backStart = (hit.pc - 8L * step).coerceAtLeast(0L)
        val backBytes = if (backStart < hit.pc) {
            withContext(Dispatchers.IO) { engine().readBlock(backStart, (hit.pc - backStart).toInt()) }
        } else ByteArray(0)
        val fwdBytes = withContext(Dispatchers.IO) { engine().readBlock(hit.pc, 9 * step) }

        val byteAt = HashMap<Long, Byte>(backBytes.size + fwdBytes.size)
        for (i in backBytes.indices) byteAt[backStart + i] = backBytes[i]
        for (i in fwdBytes.indices) byteAt[hit.pc + i] = fwdBytes[i]

        val windows = ArrayList<Pair<Long, Int>>(2)
        if (backBytes.isNotEmpty()) windows += backStart to backBytes.size
        if (fwdBytes.isNotEmpty()) windows += hit.pc to fwdBytes.size
        if (windows.isEmpty()) {
            return Outcome.Err("READ_FAILED", "Could not read memory around PC ${hex(hit.pc)}")
        }

        val decoded = HashMap<Long, String>()
        for ((base, len) in windows) {
            val bytes = ByteArray(len) { byteAt[base + it]!! }
            decoded += withContext(Dispatchers.IO) {
                AsmEngineManager.disassembleBlockMap(arch, base, bytes, len / step + 2)
            }
        }
        if (decoded.isEmpty()) {
            return Outcome.Err("ASM_FAILED", "Disassembly returned empty around PC ${hex(hit.pc)}")
        }

        val instructions = decoded.entries.sortedBy { it.key }.map { (addr, text) ->
            val nextDecoded = decoded.keys.filter { it > addr }.minOrNull()
            val len = if (nextDecoded != null) (nextDecoded - addr).toInt().coerceIn(1, 8) else step
            val mc = StringBuilder()
            for (i in 0 until len) {
                val b = byteAt[addr + i]
                if (b != null) mc.append("%02X".format(b.toInt() and 0xFF))
            }
            val mnemonic = text.trim().substringBefore(' ').substringBefore('\t').uppercase()
            val (tag, starred) = tagInstruction(mnemonic, text, matchedRegs)
            SemInsn(
                address = addr,
                machineCode = mc.toString(),
                mnemonic = mnemonic,
                text = text,
                semanticTag = tag,
                starred = starred
            )
        }

        val candidates = ArrayList<PatchCandidate>()
        for (insn in instructions) {
            when {
                insn.starred -> candidates += PatchCandidate(
                    insn.address, insn.text,
                    "NOP（跳过对命中地址的写入）", "NOP",
                    "中：跳过写入会改变游戏状态，出现异常可用回滚恢复"
                )
                insn.semanticTag == "条件跳转点" -> candidates += PatchCandidate(
                    insn.address, insn.text,
                    "NOP（绕过条件判断）", "NOP",
                    "低-中：绕过游戏逻辑判断，效果最直接"
                )
                insn.semanticTag == "常量设置点" -> candidates += PatchCandidate(
                    insn.address, insn.text,
                    "改常量（建议修改立即数后重汇编写入；NOP 会残留旧值）", "NOP",
                    "高：NOP 后寄存器保留旧值，可能崩溃或逻辑错乱"
                )
                insn.semanticTag == "函数调用" -> candidates += PatchCandidate(
                    insn.address, insn.text,
                    "NOP（跳过函数调用）", "NOP",
                    "中-高：被调函数的副作用全部消失，可能崩溃"
                )
            }
        }
        return Outcome.Ok(BpAnalysis(hitSummary, instructions, candidates))
    }

    // ============ 语义标注规则 ============

    private fun tagInstruction(mnemonic: String, text: String, matchedRegs: Set<String>): Pair<String, Boolean> {
        return when {
            mnemonic.startsWith("STR") || mnemonic.startsWith("STUR") ||
                mnemonic.startsWith("STP") || mnemonic.startsWith("STNP") || mnemonic.startsWith("STX") -> {
                val base = memOperandBase(text)
                "内存写入点" to (base != null && normalizeRegName(base) in matchedRegs)
            }
            mnemonic.startsWith("LDR") || mnemonic.startsWith("LDUR") ||
                mnemonic.startsWith("LDP") || mnemonic.startsWith("LDNP") || mnemonic.startsWith("LDX") ->
                "内存读取点" to false
            mnemonic == "CBZ" || mnemonic == "CBNZ" || mnemonic == "TBZ" || mnemonic == "TBNZ" ||
                mnemonic.startsWith("B.") -> "条件跳转点" to false
            (mnemonic == "MOVZ" || mnemonic == "MOVK") && text.contains('#') -> "常量设置点" to false
            mnemonic == "BL" || mnemonic == "BLR" || mnemonic == "BLRAA" || mnemonic == "BLRAB" ->
                "函数调用" to false
            else -> "" to false
        }
    }

    private fun memOperandBase(text: String): String? {
        val l = text.indexOf('[')
        if (l < 0) return null
        val r = text.indexOf(']', l)
        val seg = text.substring(l + 1, if (r > l) r else text.length)
        return seg.substringBefore(',').trim().removePrefix("#").ifEmpty { null }
    }

    private fun normalizeRegName(raw: String): String {
        val up = raw.trim().uppercase()
        return if (up.length >= 2 && up[0] == 'W' && up[1].isDigit()) "X" + up.substring(1) else up
    }

    // ============ 一键补丁（带备份） ============

    suspend fun patchAt(address: Long, asm: String, arch: AsmArch?, note: String?): Outcome<PatchRecord> {
        if (address == 0L) return Outcome.Err("BAD_ARGUMENT", "Invalid address")
        val clean = asm.trim()
        if (clean.isEmpty()) return Outcome.Err("BAD_ARGUMENT", "asm is required")
        if (!isAttached()) return Outcome.Err("NOT_ATTACHED", "Engine is not attached to a target process")
        if (!AsmEngineManager.status.keystoneReady) {
            return Outcome.Err("ASM_PACK_MISSING", "Keystone assembler unavailable")
        }
        val effectiveArch = arch
            ?: Session.ui.value.target?.let { AsmEngineManager.defaultArchForDevice(it.x64) }
            ?: AsmEngineManager.defaultArchForDevice(true)

        val assembled = withContext(Dispatchers.IO) { AsmEngineManager.assemble(effectiveArch, address, clean) }
        val newBytes = assembled.getOrNull()
            ?: return Outcome.Err("ASM_FAILED", assembled.exceptionOrNull()?.message ?: "assemble failed")
        if (newBytes.isEmpty()) return Outcome.Err("ASM_FAILED", "Assembled to zero bytes")

        val origLen = if (effectiveArch.fixedStep >= 2) maxOf(newBytes.size, effectiveArch.fixedStep) else newBytes.size
        val originalBytes = withContext(Dispatchers.IO) { engine().readBlock(address, origLen) }
        if (originalBytes.isEmpty()) {
            return Outcome.Err("READ_FAILED", "Could not read original bytes at ${hex(address)}; write cancelled")
        }

        val origHex = originalBytes.joinToString("") { "%02X".format(it.toInt() and 0xFF) }
        val backupNote = buildString {
            append(BACKUP_NOTE_PREFIX)
            append(" 原字节=").append(origHex)
            if (!note.isNullOrBlank()) append(" | ").append(note.trim())
        }
        val backupValue = packLe(originalBytes)
        val entry = MemoryItem(
            address = address,
            value = backupValue,
            previousValue = backupValue,
            flags = ValueType.QWORD,
            region = withContext(Dispatchers.IO) { engine().regionCodeAt(address) },
            note = backupNote
        )
        Session.saveItemsFromMcp(listOf(entry))

        val ok = withContext(Dispatchers.IO) { engine().writeBlock(address, newBytes) }
        if (!ok) {
            Session.removeSavedAddressesFromMcp(setOf(entry.address))
            return Outcome.Err("WRITE_FAILED", "Write rejected at ${hex(address)} (page not writable?)")
        }
        return Outcome.Ok(PatchRecord(address, newBytes, originalBytes, backupNote))
    }

    // ============ 回滚 ============

    suspend fun rollback(backupAddress: Long): Outcome<RollbackRecord> {
        if (backupAddress == 0L) return Outcome.Err("BAD_ARGUMENT", "Invalid backupAddress")
        if (!isAttached()) return Outcome.Err("NOT_ATTACHED", "Engine is not attached to a target process")
        val entry = Session.ui.value.saved.firstOrNull {
            it.address == backupAddress && it.note.startsWith(BACKUP_NOTE_PREFIX)
        } ?: return Outcome.Err(
            "BACKUP_NOT_FOUND",
            "No patch backup entry at ${hex(backupAddress)} in the saved list"
        )
        val hexText = entry.note.substringAfter("原字节=", "").substringBefore(' ').trim()
        val bytes = parseHexBytes(hexText)
            ?: return Outcome.Err("BACKUP_CORRUPT", "Cannot parse original bytes from note: ${entry.note}")
        val ok = withContext(Dispatchers.IO) { engine().writeBlock(backupAddress, bytes) }
        if (!ok) return Outcome.Err("WRITE_FAILED", "Write rejected at ${hex(backupAddress)} during rollback")
        Session.removeSavedAddressesFromMcp(setOf(entry.address))
        return Outcome.Ok(RollbackRecord(backupAddress, bytes, entry.note))
    }

    // ============ 小工具 ============

    private fun parseHexBytes(hexText: String): ByteArray? {
        // ARM64 一条补丁通常会覆盖 4~16 字节，旧实现限制 8 字节会导致较大补丁回滚失败（BACKUP_CORRUPT）
        if (hexText.isEmpty() || hexText.length > 256 || hexText.length % 2 != 0) return null
        if (hexText.any { Character.digit(it, 16) < 0 }) return null
        return ByteArray(hexText.length / 2) { i ->
            ((Character.digit(hexText[i * 2], 16) shl 4) or Character.digit(hexText[i * 2 + 1], 16)).toByte()
        }
    }

    private fun packLe(bytes: ByteArray): Long {
        var v = 0L
        for (i in 0 until minOf(8, bytes.size)) {
            v = v or ((bytes[i].toLong() and 0xFFL) shl (i * 8))
        }
        return v
    }
}
