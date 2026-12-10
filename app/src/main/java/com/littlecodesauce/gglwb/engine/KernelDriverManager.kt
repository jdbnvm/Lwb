package com.littlecodesauce.gglwb.engine

import android.content.Context
import android.net.Uri
import android.os.Build
import android.provider.OpenableColumns
import com.littlecodesauce.gglwb.data.AppLog
import java.io.File
import java.io.FileOutputStream
import java.util.Locale

/**
 * 内核驱动中心：
 * - 自动读取本机内核版本 / 架构 / Root 状态；
 * - 扫描内置、应用私有目录、SD 卡与 /data/local/tmp 中的 .ko 驱动；
 * - 依据文件名与 vermagic 自动匹配当前内核，一键刷入 / 卸载 GGLwbMem；
 * - 导入任意与本机内核匹配的 .ko，实现“全机型自适应”；
 * - 驱动源码层已适配 Linux 4.4 ~ 7.x（旧版 task_struct 签名 / kvmalloc 回退 / 新版 miscdevice）。
 *
 * 注：Linux 内核模块必须与目标内核的 vermagic 完全一致，本工具不会强制加载
 * 不匹配的模块（强刷会直接导致内核崩溃），只会按匹配度排序并逐个安全尝试。
 */
object KernelDriverManager {

    const val DEVICE_NODE = "/dev/gglwb_mem"
    const val SUPPORTED_KERNEL_RANGE = "4.4 ~ 7.x"
    private const val ASSET_KO = "drivers/gglwb_mem.ko"
    private const val TMP_KO = "/data/local/tmp/gglwb_mem.ko"
    private const val MODULE_NAME = "gglwb_mem"
    private const val DRIVER_VERSION = "1.0.0"

    data class KernelInfo(
        val model: String = "",
        val kernelVersion: String = "",
        val androidRelease: String = "",
        val arch: String = "",
        val rootLabel: String = "未检测 Root",
        val hasRoot: Boolean = false
    )

    data class DriverCandidate(
        val name: String,
        val path: String,
        val source: String,
        val kernelHint: String = "",
        val vermagic: String = "",
        val sizeBytes: Long = 0L,
        val builtin: Boolean = false,
        val matchScore: Int = 0
    ) {
        val sizeText: String
            get() = when {
                sizeBytes <= 0L -> "未知大小"
                sizeBytes < 1024L -> "$sizeBytes B"
                sizeBytes < 1024L * 1024L -> "${sizeBytes / 1024L} KB"
                else -> String.format(Locale.US, "%.1f MB", sizeBytes / 1024f / 1024f)
            }

        /** 与当前内核版本匹配（文件名或 vermagic 命中） */
        val matched: Boolean get() = matchScore >= 90
    }

    data class DriverStatus(
        val loaded: Boolean = false,
        val node: String = "",
        val version: String = "",
        val features: Long = 0L,
        val pageSize: Int = 0,
        val message: String = ""
    )

    data class LoadResult(
        val ok: Boolean,
        val message: String,
        val status: DriverStatus
    )

    fun kernelVersion(): String = System.getProperty("os.version").orEmpty().trim()

    fun kernelInfo(context: Context): KernelInfo {
        val rootKnown = Shell.knownRoot()
        return KernelInfo(
            model = Build.MODEL.orEmpty().ifBlank { "Android" },
            kernelVersion = kernelVersion(),
            androidRelease = Build.VERSION.RELEASE.orEmpty(),
            arch = Build.SUPPORTED_ABIS?.firstOrNull().orEmpty(),
            rootLabel = when (rootKnown) {
                true -> Shell.rootLabel()
                false -> "未授权 Root"
                null -> "未检测 Root"
            },
            hasRoot = rootKnown == true
        )
    }

    /** 复制 APK 内置驱动到应用私有目录（只读资产无法直接 insmod） */
    @Synchronized
    fun extractBundledKo(context: Context): File? {
        return try {
            val dir = File(context.filesDir, "drivers").apply { mkdirs() }
            val out = File(dir, "gglwb_mem.ko")
            val bytes = context.assets.open(ASSET_KO).use { it.readBytes() }
            if (bytes.isEmpty()) return null
            if (!out.exists() || out.length() != bytes.size.toLong()) {
                FileOutputStream(out).use { it.write(bytes) }
            }
            out.setReadable(true, false)
            out
        } catch (t: Throwable) {
            AppLog.w("KernelDriver", "extractBundledKo failed: ${t.message}")
            null
        }
    }

    fun driverStatus(context: Context?, probe: Boolean = false): DriverStatus {
        if (!File(DEVICE_NODE).exists()) {
            // 兼容 RT / 第三方驱动：内核模块已加载时即使没有 /dev/gglwb_mem 也应显示为已就绪
            val rt = rtModuleName()
            if (rt.isNotBlank()) {
                return DriverStatus(
                    loaded = true,
                    node = "",
                    message = "RT 内核驱动运行中（$rt）"
                )
            }
            return DriverStatus(loaded = false, message = "未检测到 $DEVICE_NODE")
        }
        if (probe && context != null) {
            val info = KernelSearch.probe(context)
            if (info != null) {
                return DriverStatus(
                    loaded = true,
                    node = DEVICE_NODE,
                    version = info.version,
                    features = info.features,
                    pageSize = info.pageSize,
                    message = "GGLwbMem 驱动运行中"
                )
            }
        }
        return DriverStatus(loaded = true, node = DEVICE_NODE, message = "驱动已加载")
    }

    /** 收集所有可尝试的驱动，按与当前内核的匹配度降序 */
    fun candidates(context: Context): List<DriverCandidate> {
        val running = kernelVersion()
        val out = ArrayList<DriverCandidate>()
        val seen = HashSet<String>()

        fun addFile(file: File, source: String, builtin: Boolean = false, vermagicOverride: String = "") {
            if (!file.isFile || file.length() <= 0L) return
            if (!seen.add(file.absolutePath)) return
            val vermagic = vermagicOverride.ifBlank { readVermagic(file) }
            val hint = versionHint(file.name, vermagic)
            out += DriverCandidate(
                name = file.name,
                path = file.absolutePath,
                source = source,
                kernelHint = hint,
                vermagic = vermagic,
                sizeBytes = file.length(),
                builtin = builtin,
                matchScore = matchScore(running, hint, vermagic)
            )
        }

        extractBundledKo(context)?.let { addFile(it, "内置", builtin = true) }

        File(context.filesDir, "drivers").listFiles()
            ?.filter { it.isFile && it.name.endsWith(".ko", true) }
            ?.forEach { addFile(it, "已导入") }

        listOf("/sdcard/GGLwb/drivers", "/sdcard/Download").forEach { dirPath ->
            File(dirPath).listFiles()
                ?.filter { it.isFile && it.name.endsWith(".ko", true) }
                ?.forEach { addFile(it, if (dirPath.contains("GGLwb")) "SD 卡 GGLwb" else "Download") }
        }

        // /data/local/tmp 对普通应用不可见，仅在已授权 Root 时通过 su 列表
        if (Shell.knownRoot() == true) {
            scanRootKoFiles().forEach { path ->
                if (seen.add(path)) {
                    val name = File(path).name
                    val hint = versionHint(name, "")
                    out += DriverCandidate(
                        name = name,
                        path = path,
                        source = "data/local/tmp",
                        kernelHint = hint,
                        vermagic = "",
                        sizeBytes = 0L,
                        matchScore = matchScore(running, hint, "")
                    )
                }
            }
        }

        return out.sortedWith(
            compareByDescending<DriverCandidate> { it.matchScore }
                .thenByDescending { it.builtin }
                .thenBy { it.name }
        )
    }

    private fun scanRootKoFiles(): List<String> {
        return try {
            val r = Shell.runAs(
                "for f in /data/local/tmp/*.ko; do [ -f \"\$f\" ] && echo \"\$f\"; done"
            )
            r.out.map { it.trim() }.filter { it.endsWith(".ko") }.distinct()
        } catch (_: Throwable) {
            emptyList()
        }
    }

    /** 一键自适应：按匹配度依次安全尝试，直到驱动节点创建成功。串行执行避免并发刷入互相卸载。 */
    @Synchronized
    fun autoAdapt(context: Context, onProgress: (String) -> Unit = {}): LoadResult {
        if (!Shell.hasRoot()) {
            return LoadResult(
                false,
                "一键刷入需要 Root 权限，请先在 Root 管理器中授权",
                driverStatus(context, probe = false)
            )
        }
        val current = driverStatus(context, probe = false)
        if (current.loaded) {
            return LoadResult(true, "内核驱动已加载，无需重复刷入", current)
        }
        val list = candidates(context)
        var last = LoadResult(false, "没有可尝试的驱动", current)
        list.forEachIndexed { index, candidate ->
            onProgress("正在尝试 ${candidate.name}（${index + 1}/${list.size}）…")
            val result = load(context, candidate)
            if (result.ok) {
                return result.copy(message = "已自动适配并刷入：${candidate.name}")
            }
            last = result
        }
        // 再尝试 RT 全内核驱动包：优先高匹配度，其余按内核系列依次尝试。
        // 每个脚本内嵌对应内核的 .ko，版本不匹配时 insmod 会安全失败，不会强刷导致崩溃。
        val rt = rtPackages(context)
        rt.forEachIndexed { index, pkg ->
            onProgress("正在尝试 RT 内核包 ${pkg.label}（${index + 1}/${rt.size}）…")
            val result = installRtDriver(context, pkg, onProgress)
            if (result.ok) {
                return result.copy(message = "已自动适配并刷入 RT 驱动：${pkg.label}")
            }
            last = result
        }
        val rtHint = if (rt.isEmpty()) "" else "（已尝试 ${rt.size} 个 RT 内核包）"
        return LoadResult(
            false,
            "未找到适配 ${kernelVersion()} 的内核驱动，请导入对应内核版本的 .ko$rtHint；最后错误：${last.message}",
            last.status
        )
    }

    @Synchronized
    fun load(context: Context, candidate: DriverCandidate): LoadResult {
        if (!Shell.hasRoot()) {
            return LoadResult(false, "刷入内核驱动需要 Root 权限", driverStatus(context, probe = false))
        }
        val safeSrc = candidate.path.replace("'", "'\"'\"'")
        val script = buildString {
            appendLine("mkdir -p /data/local/tmp 2>/dev/null")
            appendLine("if [ -c $DEVICE_NODE ]; then rmmod $MODULE_NAME 2>/dev/null || /system/bin/rmmod $MODULE_NAME 2>/dev/null || true; fi")
            appendLine("rm -f $TMP_KO")
            appendLine("if ! cp -f '$safeSrc' $TMP_KO 2>/dev/null; then cat '$safeSrc' > $TMP_KO 2>/dev/null; fi")
            appendLine("if [ ! -s $TMP_KO ]; then echo __ERR__; echo '驱动文件复制失败或文件为空'; exit 1; fi")
            appendLine("chmod 644 $TMP_KO 2>/dev/null")
            appendLine("ERRLOG=/data/local/tmp/.gglwb_insmod.err; rm -f \$ERRLOG")
            appendLine("insmod $TMP_KO 2>\$ERRLOG || /system/bin/insmod $TMP_KO 2>>\$ERRLOG || toybox insmod $TMP_KO 2>>\$ERRLOG || true")
            // 部分机型设备节点由 ueventd 异步创建，给节点最多 3 秒出现时间。
            appendLine("N=0; while [ ! -c $DEVICE_NODE ] && [ \$N -lt 3 ]; do sleep 1; N=\$((N+1)); done")
            appendLine("if [ -c $DEVICE_NODE ]; then echo __OK__; else")
            appendLine("echo __ERR__; cat \$ERRLOG 2>/dev/null | head -n 3")
            appendLine("dmesg 2>/dev/null | tail -n 6")
            appendLine("fi")
        }
        val result = Shell.runAs(script)
        val text = result.out.joinToString("\n")
        val ok = text.contains("__OK__")
        val status = driverStatus(context, probe = ok)
        val detail = text.substringAfter("__ERR__", "").trim()
            .ifBlank { "insmod 执行失败，未创建 $DEVICE_NODE" }
            .lines().filter { it.isNotBlank() }.take(4).joinToString(" / ")
        val message = if (ok) {
            "驱动刷入成功：${candidate.name}"
        } else {
            "刷入失败：$detail"
        }
        AppLog.i("KernelDriver", message)
        return LoadResult(ok, message, status)
    }

    fun unload(): LoadResult {
        if (!Shell.hasRoot()) {
            return LoadResult(false, "卸载内核驱动需要 Root 权限", DriverStatus())
        }
        val r = Shell.runAs(
            "rmmod $MODULE_NAME 2>/dev/null || /system/bin/rmmod $MODULE_NAME 2>/dev/null || true; " +
                "if [ -c $DEVICE_NODE ]; then echo __BUSY__; else echo __OK__; fi"
        )
        val text = r.out.joinToString("\n")
        val ok = text.contains("__OK__")
        val message = if (ok) "驱动已卸载" else "卸载失败：驱动仍被占用"
        return LoadResult(ok, message, driverStatus(null, probe = false))
    }

    fun importKo(context: Context, uri: Uri): DriverCandidate? {
        val display = queryDisplayName(context, uri)
        val rawName = display?.substringAfterLast('/')?.takeIf { it.isNotBlank() }
            ?: "imported_${System.currentTimeMillis()}.ko"
        val safeName = rawName.replace(Regex("[^A-Za-z0-9._-]"), "_")
        val dir = File(context.filesDir, "drivers").apply { mkdirs() }
        val out = File(dir, if (safeName.endsWith(".ko", true)) safeName else "$safeName.ko")
        return try {
            context.contentResolver.openInputStream(uri)?.use { input ->
                FileOutputStream(out).use { output -> input.copyTo(output) }
            } ?: return null
            val vermagic = readVermagic(out)
            val hint = versionHint(out.name, vermagic)
            DriverCandidate(
                name = out.name,
                path = out.absolutePath,
                source = "已导入",
                kernelHint = hint,
                vermagic = vermagic,
                sizeBytes = out.length(),
                matchScore = matchScore(kernelVersion(), hint, vermagic)
            )
        } catch (t: Throwable) {
            AppLog.w("KernelDriver", "importKo failed: ${t.message}")
            null
        }
    }

    fun detectThirdPartyNodes(): List<String> = listOf(
        "/dev/twt", "/dev/twt_driver", "/dev/nb9",
        "/dev/paradise", "/dev/sr", "/dev/sr_driver", "/dev/dit", "/dev/rt"
    ).filter { File(it).exists() }

    // ------------------------------------------------------------ RT 全内核驱动包

    /**
     * RT 全内核驱动包：每个脚本内嵌一份对应内核版本编译好的 .ko，
     * 内置 4.9 ~ 6.6 与厂商定制版本；更老/更新的内核可导入对应 vermagic 的 .ko
     *（驱动源码支持 4.4 ~ 7.x 编译）。按本机内核版本自动匹配。
     */
    data class RtPackage(
        val file: String,
        val label: String,
        val series: String,
        val vendor: String = "",
        val sizeBytes: Long = 0L,
        val matchScore: Int = 0
    ) {
        val matched: Boolean get() = matchScore >= 90

        val sizeText: String
            get() = when {
                sizeBytes <= 0L -> "未知大小"
                sizeBytes < 1024L * 1024L -> "${sizeBytes / 1024L} KB"
                else -> String.format(Locale.US, "%.1f MB", sizeBytes / 1024f / 1024f)
            }

        val vendorLabel: String
            get() = when (vendor) {
                "oppo" -> "OPPO / realme"
                "oneplus" -> "一加"
                "coloros" -> "ColorOS"
                "xiaomi" -> "小米 / Redmi"
                else -> "通用"
            }
    }

    private data class RtMeta(val file: String, val label: String, val series: String, val vendor: String)

    private val RT_METAS = listOf(
        RtMeta("4.9.186.sh", "Linux 4.9.186", "4.9.186", ""),
        RtMeta("4.14.117.sh", "Linux 4.14.117", "4.14.117", ""),
        RtMeta("4.14.180.sh", "Linux 4.14.180", "4.14.180", ""),
        RtMeta("4.14.186.sh", "Linux 4.14.186", "4.14.186", ""),
        RtMeta("4.19.81.sh", "Linux 4.19.81", "4.19.81", ""),
        RtMeta("4.19.113.sh", "Linux 4.19.113", "4.19.113", ""),
        RtMeta("4.19.157.sh", "Linux 4.19.157", "4.19.157", ""),
        RtMeta("4.19.157一加8t.sh", "Linux 4.19.157 · 一加 8T", "4.19.157", "oneplus"),
        RtMeta("4.19.191-ColorOS.ko.sh", "Linux 4.19.191 · ColorOS", "4.19.191", "coloros"),
        RtMeta("5.4c.sh", "Linux 5.4 · 通用", "5.4", ""),
        RtMeta("5.4oppo.sh", "Linux 5.4 · OPPO", "5.4", "oppo"),
        RtMeta("5.10.sh", "Linux 5.10 · 通用", "5.10", ""),
        RtMeta("5.15.sh", "Linux 5.15 · 通用", "5.15", ""),
        RtMeta("6.1.sh", "Linux 6.1 · 通用", "6.1", ""),
        RtMeta("6.6.sh", "Linux 6.6 · 通用", "6.6", ""),
        RtMeta("note12pro.sh", "红米 Note 12 Pro", "4.19", "xiaomi")
    )

    @Volatile
    private var rtSizeCache: Map<String, Long>? = null

    /** 读取内置 RT 全内核驱动包，按与本机内核匹配度降序 */
    fun rtPackages(context: Context): List<RtPackage> {
        val names = try {
            context.assets.list("drivers/rt")?.toList().orEmpty()
        } catch (_: Throwable) {
            emptyList()
        }
        if (names.isEmpty()) return emptyList()
        val sizes = rtSizeCache ?: try {
            names.associateWith { name ->
                try {
                    context.assets.open("drivers/rt/$name").use { it.available().toLong() }
                } catch (_: Throwable) {
                    0L
                }
            }.also { rtSizeCache = it }
        } catch (_: Throwable) {
            emptyMap()
        }
        val dev = kernelVersion()
        return names.map { name ->
            val meta = RT_METAS.firstOrNull { it.file == name }
                ?: RtMeta(name, name.removeSuffix(".sh"), seriesFromFileName(name), "")
            RtPackage(
                file = name,
                label = meta.label,
                series = meta.series,
                vendor = meta.vendor,
                sizeBytes = sizes[name] ?: 0L,
                matchScore = rtMatchScore(dev, meta.series, meta.vendor)
            )
        }.sortedWith(
            compareByDescending<RtPackage> { it.matchScore }
                .thenBy { it.label }
        )
    }

    /** 匹配本机内核的 RT 驱动包（优先厂商专属脚本） */
    fun matchedRtPackage(context: Context): RtPackage? =
        rtPackages(context).firstOrNull { it.matched }

    /** 刷入指定的 RT 内核驱动包（自动去除脚本中的强制重启） */
    fun installRtDriver(
        context: Context,
        pkg: RtPackage,
        onProgress: (String) -> Unit = {}
    ): LoadResult {
        if (!Shell.hasRoot()) {
            return LoadResult(
                false,
                "刷入内核驱动需要 Root 权限，请先在 Root 管理器中授权",
                driverStatus(context, probe = false)
            )
        }
        rtModuleName().takeIf { it.isNotBlank() }?.let { running ->
            return LoadResult(
                true,
                "RT 驱动已在运行（$running），无需重复刷入",
                DriverStatus(loaded = true, message = "RT 驱动已加载（$running）")
            )
        }
        onProgress("正在解压并刷入 RT 内核包 ${pkg.label}…")
        val rawBytes = try {
            context.assets.open("drivers/rt/${pkg.file}").use { it.readBytes() }
        } catch (t: Throwable) {
            AppLog.w("KernelDriver", "read rt package failed: ${t.message}")
            return LoadResult(false, "读取内置 RT 驱动包失败：${pkg.file}", driverStatus(context, false))
        }
        // 有些网络压缩包中的 .sh 实际是全 0 数据或 ELF 二进制，交给 sh 会造成不可预期行为。
        if (rawBytes.isEmpty() || rawBytes.any { it == 0.toByte() }) {
            return LoadResult(false, "RT 驱动包已损坏或不是有效脚本：${pkg.file}", driverStatus(context, false))
        }
        val raw = String(rawBytes, Charsets.UTF_8)
        if (!raw.contains("insmod") || !raw.contains("MODULE_BASE64")) {
            return LoadResult(false, "RT 驱动包格式不受支持：${pkg.file}", driverStatus(context, false))
        }
        val patched = patchRtScript(raw)
        if (!patched.contains("__RT_OK__")) {
            return LoadResult(false, "RT 驱动脚本缺少可验证的成功标记：${pkg.file}", driverStatus(context, false))
        }
        val dir = File(context.filesDir, "drivers/rt").apply { mkdirs() }
        val scriptFile = File(dir, pkg.file)
        try {
            scriptFile.writeText(patched, Charsets.UTF_8)
            scriptFile.setReadable(true, false)
            scriptFile.setExecutable(true, false)
        } catch (t: Throwable) {
            return LoadResult(false, "写入驱动脚本失败：${t.message}", driverStatus(context, false))
        }
        onProgress("正在执行 insmod（${pkg.label}）…")
        val devBefore = devEntryNames()
        val result = Shell.runAs("sh '${scriptFile.absolutePath}'")
        val output = result.out.joinToString("\n")
        val ok = output.contains("__RT_OK__")
        if (!ok) {
            val detail = output.lines()
                .filter { it.isNotBlank() && !it.contains("__RT_FAIL__") }
                .takeLast(4)
                .joinToString(" / ")
                .ifBlank { "insmod 失败，内核版本可能不匹配" }
            return LoadResult(
                false,
                "RT 驱动刷入失败：$detail",
                driverStatus(context, probe = false)
            )
        }
        try {
            scriptFile.delete()
        } catch (_: Throwable) {
        }
        // 通过刷入前后的 /dev 差分定位新创建的 6 字符设备节点，避免误判系统节点
        val node = (devEntryNames() - devBefore)
            .firstOrNull { it.length == 6 }
            ?.let { "/dev/$it" }
            .orEmpty()
        val status = DriverStatus(
            loaded = true,
            node = node,
            version = "",
            message = if (node.isNotBlank()) "RT 驱动已加载：$node" else "RT 驱动已加载"
        )
        return LoadResult(true, "RT 驱动刷入成功：${pkg.label}", status)
    }

    /** 去除脚本中的延时重启、清日志等危险动作，并加入可验证的成功/失败标记 */
    private fun patchRtScript(raw: String): String {
        var s = Regex("(?m)^[ \\t]*sleep[ \\t]+[0-9]+[ \\t]*$").replace(raw, "echo __RT_FAIL__")
        s = Regex("(?m)^[ \\t]*(?:/system/bin/)?reboot(?:[ \\t]+.*)?$").replace(s, "echo __RT_FAIL__")
        s = Regex("(?m)^[ \\t]*dmesg[ \\t]+-C.*$").replace(s, ": # disabled dmesg -C")
        s = s.replace("rm -f \"\$TEMP_MODULE\"", "rm -f \"\$TEMP_MODULE\"; echo __RT_OK__")
        return s
    }

    /** 读取 /dev 目录项（仅 Root 可用），用于刷入前后差分 */
    private fun devEntryNames(): Set<String> {
        if (Shell.knownRoot() != true) return emptySet()
        return try {
            Shell.runAs("ls /dev").out
                .map { it.trim() }
                .filter { it.isNotBlank() }
                .toSet()
        } catch (_: Throwable) {
            emptySet()
        }
    }

    /** 已加载的 RT 模块名（形如 5.10_A12） */
    private fun rtModuleName(): String {
        if (Shell.knownRoot() != true) return ""
        return try {
            Shell.runAs("cat /proc/modules").out
                .map { it.trim().substringBefore(' ') }
                .firstOrNull { it.isNotBlank() && Regex("""^\d+\.\d+.*_A\d+$""").matches(it) }
                .orEmpty()
        } catch (_: Throwable) {
            ""
        }
    }

    private fun seriesFromFileName(name: String): String =
        Regex("""\d+\.\d+(?:\.\d+)?""").find(name)?.value.orEmpty()

    private fun rtMatchScore(running: String, series: String, vendor: String): Int {
        if (running.isBlank() || series.isBlank()) return 40
        val parts = series.split(".")
        var score = when {
            parts.size >= 3 -> when {
                running.startsWith("$series.") || running == series -> 100
                running.startsWith("${parts[0]}.${parts[1]}.") -> 55
                else -> 10
            }
            else -> if (running.startsWith("$series.")) 95 else 10
        }
        if (vendor.isNotBlank()) {
            score = if (vendorMatches(vendor)) minOf(100, score + 5) else maxOf(10, score - 10)
        }
        return score
    }

    private fun vendorMatches(vendor: String): Boolean {
        val all = (Build.MANUFACTURER + " " + Build.BRAND).lowercase(Locale.US)
        return when (vendor) {
            "oppo" -> all.contains("oppo") || all.contains("realme") || all.contains("oneplus")
            "coloros" -> all.contains("oppo") || all.contains("realme") || all.contains("oneplus")
            "oneplus" -> all.contains("oneplus")
            "xiaomi" -> all.contains("xiaomi") || all.contains("redmi") || all.contains("poco")
            else -> false
        }
    }

    fun driverVersionLabel(): String = DRIVER_VERSION

    // ---------------------------------------------------------------- helpers

    private fun queryDisplayName(context: Context, uri: Uri): String? {
        return try {
            context.contentResolver.query(uri, null, null, null, null)?.use { cursor ->
                val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                if (idx >= 0 && cursor.moveToFirst()) cursor.getString(idx) else null
            }
        } catch (_: Throwable) {
            null
        }
    }

    /** 从 .ko 二进制中提取 vermagic（优先 "vermagic=" 标记，其次匹配 SMP 行） */
    private fun readVermagic(file: File): String {
        return try {
            val maxBytes = minOf(file.length(), 4L * 1024L * 1024L).toInt().coerceAtLeast(1)
            val buffer = ByteArray(maxBytes)
            file.inputStream().use { input ->
                var offset = 0
                while (offset < buffer.size) {
                    val read = input.read(buffer, offset, buffer.size - offset)
                    if (read <= 0) break
                    offset += read
                }
            }
            val text = String(buffer, Charsets.ISO_8859_1)
            val markerIndex = text.indexOf("vermagic=")
            if (markerIndex >= 0) {
                text.substring(markerIndex + "vermagic=".length)
                    .substringBefore('\u0000')
                    .take(160)
                    .trim()
            } else {
                Regex("""\b\d+\.\d+\.\d+[^\x00\n]{0,120}?\bSMP\b""").find(text)?.value.orEmpty()
            }
        } catch (_: Throwable) {
            ""
        }
    }

    private fun versionHint(fileName: String, vermagic: String): String {
        val source = if (vermagic.isNotBlank()) vermagic else fileName
        return Regex("""\d+\.\d+(?:\.\d+)?""").find(source)?.value.orEmpty()
    }

    private fun matchScore(running: String, hint: String, vermagic: String): Int {
        if (running.isBlank()) return if (hint.isBlank()) 50 else 30
        if (vermagic.isNotBlank() && running.startsWith(vermagic.take(24))) return 120
        val runTriple = versionTriple(running)
        val vmTriple = versionTriple(vermagic)
        if (runTriple != null && vmTriple != null) {
            if (runTriple == vmTriple) return 110
            if (runTriple.first == vmTriple.first && runTriple.second == vmTriple.second) return 70
        }
        val hintNumbers = versionNumbers(hint)
        val runNumbers = versionNumbers(running)
        if (hintNumbers == null || runNumbers == null) {
            return if (hint.isBlank()) 50 else 30
        }
        return when {
            hintNumbers.first == runNumbers.first && hintNumbers.second == runNumbers.second -> 100
            hintNumbers.first == runNumbers.first -> 40
            else -> 10
        }
    }

    private fun versionTriple(text: String): Triple<Int, Int, Int>? {
        if (text.isBlank()) return null
        val m = Regex("""(\d+)\.(\d+)(?:\.(\d+))?""").find(text) ?: return null
        val a = m.groupValues[1].toIntOrNull() ?: return null
        val b = m.groupValues[2].toIntOrNull() ?: return null
        val c = m.groupValues[3].toIntOrNull() ?: 0
        return Triple(a, b, c)
    }

    private fun versionNumbers(text: String): Pair<Int, Int>? {
        val match = Regex("""(\d+)\.(\d+)""").find(text) ?: return null
        val major = match.groupValues[1].toIntOrNull() ?: return null
        val minor = match.groupValues[2].toIntOrNull() ?: return null
        return major to minor
    }
}
