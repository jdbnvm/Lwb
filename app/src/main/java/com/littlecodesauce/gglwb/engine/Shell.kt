package com.littlecodesauce.gglwb.engine

import java.io.BufferedReader
import java.io.DataOutputStream
import java.io.File
import java.io.InputStreamReader
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/** 通过 su 执行 shell 命令，返回输出行 */
object Shell {

    data class Result(val exitCode: Int, val out: List<String>)

    data class RootInfo(
        val granted: Boolean,
        val manager: String? = null,
        val version: String? = null
    )

    private const val ROOT_PROCESS_TIMEOUT_MS = 60_000L
    private const val ROOT_READ_TIMEOUT_MS = 5_000L
    private const val ID_BEGIN = "__GGLWB_ID_BEGIN__"
    private const val ID_END = "__GGLWB_ID_END__"
    private const val MAGISK_BEGIN = "__GGLWB_MAGISK_BEGIN__"
    private const val MAGISK_END = "__GGLWB_MAGISK_END__"
    private const val KERNELSU_BEGIN = "__GGLWB_KERNELSU_BEGIN__"
    private const val KERNELSU_END = "__GGLWB_KERNELSU_END__"
    private const val MANAGER_PRESENT = "__GGLWB_MANAGER_PRESENT__"
    private val ROOT_UID_REGEX = Regex("""(?:^|\s)uid=0(?:\s|\()""")

    // 授权后的同一个 shell 中完成 id 与版本探测，避免重复请求 su
    private val ROOT_PROBE_COMMANDS = """
        echo $ID_BEGIN
        id
        echo $ID_END
        echo $MAGISK_BEGIN
        if command -v magisk >/dev/null 2>&1; then
            echo $MANAGER_PRESENT
            magisk -v 2>/dev/null
            magisk -V 2>/dev/null
        elif [ -x /data/adb/magisk/magisk ]; then
            echo $MANAGER_PRESENT
            /data/adb/magisk/magisk -v 2>/dev/null
            /data/adb/magisk/magisk -V 2>/dev/null
        fi
        echo $MAGISK_END
        echo $KERNELSU_BEGIN
        if command -v ksud >/dev/null 2>&1; then
            echo $MANAGER_PRESENT
            ksud -V 2>/dev/null
        elif [ -x /data/adb/ksud ]; then
            echo $MANAGER_PRESENT
            /data/adb/ksud -V 2>/dev/null
        elif [ -x /data/adb/ksu/bin/ksud ]; then
            echo $MANAGER_PRESENT
            /data/adb/ksu/bin/ksud -V 2>/dev/null
        elif [ -d /data/adb/ksu ]; then
            echo $MANAGER_PRESENT
        fi
        echo $KERNELSU_END
        exit 0
    """.trimIndent() + "\n"

    @Volatile
    private var cachedRoot: Boolean? = null

    @Volatile
    private var cachedRootInfo: RootInfo? = null

    fun resetRootCache() {
        cachedRoot = null
        cachedRootInfo = null
    }

    fun knownRoot(): Boolean? = cachedRoot

    /** 启动时恢复已持久化的 Root 授权状态，避免每次重启都重新请求 su */
    fun seedTrustedRoot() {
        cachedRootInfo = RootInfo(granted = true)
        cachedRoot = true
    }

    /**
     * 只发起一次 su 请求。此前的双分支尝试会在授权弹窗出现两次，
     * 造成“点了允许又立刻重新弹出”的循环。
     */
    /** su 可能不在默认 PATH（KernelSU/Magisk 部分环境），按候选路径回退；仅在路径不存在时回退，避免重复弹授权框 */
    private val SU_CANDIDATES = listOf(
        "su", "/system/bin/su", "/system/xbin/su", "/sbin/su",
        "/su/bin/su", "/data/adb/ksu/bin/su", "/data/adb/magisk/su"
    )

    private fun startSuProcess(): Process? {
        for (su in SU_CANDIDATES) {
            try {
                return ProcessBuilder(su).redirectErrorStream(true).start()
            } catch (_: Throwable) { }
        }
        return null
    }

    /** 供需要长时间持有 root shell 的模块使用（如 UDP 抓包），避免只试 "su" 导致找不到可执行文件。 */
    fun startRootProcess(): Process? = startSuProcess()

    @Synchronized
    fun hasRoot(): Boolean {
        cachedRoot?.let { return it }
        val output = try {
            val p = startSuProcess()
            if (p != null) awaitRootResult(p, ROOT_PROBE_COMMANDS) else null
        } catch (_: Throwable) {
            null
        }
        val idOutput = output?.let { outputSection(it, ID_BEGIN, ID_END).joinToString("\n") }.orEmpty()
        val ok = output != null && ROOT_UID_REGEX.containsMatchIn(idOutput)
        cachedRootInfo = if (ok) identifyRoot(output.orEmpty()) else RootInfo(granted = false)
        cachedRoot = ok
        return ok
    }

    fun rootInfo(): RootInfo {
        if (!hasRoot()) return RootInfo(granted = false)
        return cachedRootInfo ?: RootInfo(granted = true)
    }

    fun rootLabel(): String {
        val info = rootInfo()
        if (!info.granted) return "Root · 未授权"
        val version = info.version?.takeIf { it.isNotBlank() }?.let { " $it" }.orEmpty()
        return when (info.manager) {
            "Magisk" -> "Magisk$version · Root"
            "KernelSU" -> "KernelSU$version · Root"
            else -> "Root · 已授权"
        }
    }

    private fun identifyRoot(output: String): RootInfo {
        val magisk = outputSection(output, MAGISK_BEGIN, MAGISK_END)
        val kernelSu = outputSection(output, KERNELSU_BEGIN, KERNELSU_END)
        if (MANAGER_PRESENT in magisk) {
            val version = magisk.firstOrNull { it != MANAGER_PRESENT }
                ?.substringBefore(':')
                ?.takeUnless { it.equals("unknown", ignoreCase = true) }
            return RootInfo(granted = true, manager = "Magisk", version = version)
        }
        if (MANAGER_PRESENT in kernelSu) {
            val version = kernelSu.firstOrNull { it != MANAGER_PRESENT }
                ?.removePrefix("ksud")
                ?.trim()
                ?.takeIf { it.isNotEmpty() && !it.equals("unknown", ignoreCase = true) }
            return RootInfo(granted = true, manager = "KernelSU", version = version)
        }
        return RootInfo(granted = true)
    }

    private fun outputSection(output: String, begin: String, end: String): List<String> {
        val start = output.indexOf(begin)
        if (start < 0) return emptyList()
        val contentStart = start + begin.length
        val contentEnd = output.indexOf(end, contentStart)
        if (contentEnd < 0) return emptyList()
        return output.substring(contentStart, contentEnd).lineSequence()
            .map { it.trim() }
            .filter { it.isNotEmpty() }
            .toList()
    }

    /** su 可能等待授权或异常卡死，进程退出与输出读取都必须有明确超时 */
    private fun awaitRootResult(process: Process, commands: String? = null): String? {
        val executor = Executors.newFixedThreadPool(2) { task ->
            Thread(task, "gg-root-check").apply { isDaemon = true }
        }
        return try {
            if (commands != null) {
                DataOutputStream(process.outputStream).use { it.writeBytes(commands) }
            }
            val output = executor.submit<String> {
                process.inputStream.bufferedReader().use { it.readText() }
            }
            val exitCode = executor.submit<Int> { process.waitFor() }
            val code = exitCode.get(ROOT_PROCESS_TIMEOUT_MS, TimeUnit.MILLISECONDS)
            val text = output.get(ROOT_READ_TIMEOUT_MS, TimeUnit.MILLISECONDS)
            if (code == 0) text else null
        } catch (_: InterruptedException) {
            Thread.currentThread().interrupt()
            null
        } catch (_: Throwable) {
            null
        } finally {
            runCatching { process.destroy() }
            runCatching { process.outputStream.close() }
            runCatching { process.inputStream.close() }
            runCatching { process.errorStream.close() }
            executor.shutdownNow()
        }
    }

    fun run(vararg commands: String): Result = runAs(commands.joinToString("\n"))

    fun runAs(script: String, asRoot: Boolean = true): Result {
        return try {
            if (asRoot) {
                // 与 hasRoot 使用同一组 su 路径，避免 Root 已授权但执行命令时找不到 su。
                val p = startSuProcess() ?: return Result(-1, listOf("shell error: su executable not found"))
                DataOutputStream(p.outputStream).use { it.writeBytes(script + "\nexit\n") }
                val out = ArrayList<String>()
                BufferedReader(InputStreamReader(p.inputStream)).useLines { lines -> lines.forEach { out.add(it) } }
                val code = p.waitFor()
                Result(code, out)
            } else {
                val p = ProcessBuilder("/system/bin/sh", "-c", script).redirectErrorStream(true).start()
                val out = ArrayList<String>()
                BufferedReader(InputStreamReader(p.inputStream)).useLines { lines -> lines.forEach { out.add(it) } }
                val code = p.waitFor()
                Result(code, out)
            }
        } catch (t: Throwable) {
            Result(-1, listOf("shell error: ${t.message}"))
        }
    }

    fun su(command: String): String = runAs(command, asRoot = true).out.joinToString("\n")

    fun suLines(command: String): List<String> = runAs(command, asRoot = true).out

    /** 直接读文件（root 下也能读 /proc/<pid>/maps） */
    fun readFile(path: String): String {
        return try {
            File(path).readText()
        } catch (_: Throwable) {
            // 已确认 Root 后才走 su，避免普通文件读取意外弹出授权框
            if (cachedRoot != true) return ""
            val r = runAs("cat $path")
            if (r.exitCode == 0) r.out.joinToString("\n") else ""
        }
    }
}
