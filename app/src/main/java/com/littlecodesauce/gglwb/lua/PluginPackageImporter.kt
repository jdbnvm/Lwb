package com.littlecodesauce.gglwb.lua

import android.content.Context
import com.littlecodesauce.gglwb.data.AppLog
import com.littlecodesauce.gglwb.engine.AsmEngineManager
import org.json.JSONObject
import java.io.File
import java.util.zip.ZipInputStream

/**
 * 插件包（.xplg / .zip）导入器：支持 manifest.json 指定的 Lua 或原生入口，
 * 也支持无 manifest、恰好包含一个 .lua 的纯 Lua 包。
 */
object PluginPackageImporter {

    private const val TAG = "PluginPackage"
    private const val DIR_PKGS = "packages"
    private const val MANIFEST = "manifest.json"
    private const val MAX_FILES = 4096          // 从 512 放宽到 4096
    private const val MAX_TOTAL_BYTES = 256L * 1024 * 1024 // 从 64MiB 放宽到 256MiB
    private const val MAX_FILE_BYTES = 64L * 1024 * 1024   // 从 32MiB 放宽到 64MiB
    private val VALID_ID = Regex("^[A-Za-z0-9._\\-]{1,80}$")
    private val VALID_MODULE = Regex("^[A-Za-z_][A-Za-z0-9_]{0,63}$")

    data class ImportedPackage(
        val id: String,
        val name: String,
        val version: String,
        val author: String,
        val description: String,
        val abi: String,
        val module: String,
        val soPath: String,
        val luaPath: String = ""
    )

    fun packagesRoot(context: Context): File {
        val dir = File(File(context.filesDir, "plugins"), DIR_PKGS)
        if (!dir.exists()) dir.mkdirs()
        return dir
    }

    /** 导入一个插件包，返回落地后的包信息。 */
    fun importPackage(context: Context, zipFile: File): Result<ImportedPackage> {
        val cacheDir = File(context.cacheDir, "xplg_import_${System.currentTimeMillis()}")
        if (!cacheDir.exists()) cacheDir.mkdirs()
        return try {
            val cacheRoot = cacheDir.canonicalFile
            val extracted = mutableListOf<File>()
            var fileCount = 0
            var totalBytes = 0L
            ZipInputStream(zipFile.inputStream().buffered()).use { zis ->
                while (true) {
                    val entry = zis.nextEntry ?: break
                    val name = entry.name.replace('\\', '/')
                    if (name.startsWith("/") || Regex("^[A-Za-z]:").containsMatchIn(name) ||
                        name.split('/').any { it == ".." }
                    ) {
                        throw IllegalArgumentException("插件包包含路径穿越：${entry.name}")
                    }
                    val out = File(cacheRoot, name).canonicalFile
                    if (out.path != cacheRoot.path && !out.path.startsWith(cacheRoot.path + File.separator)) {
                        throw IllegalArgumentException("插件包包含非法路径：${entry.name}")
                    }
                    if (!entry.isDirectory) {
                        fileCount++
                        if (fileCount > MAX_FILES) {
                            throw IllegalArgumentException("插件包文件过多，最多 $MAX_FILES 个")
                        }
                        if (entry.size > MAX_FILE_BYTES) {
                            throw IllegalArgumentException("插件包单文件超过 32MiB：$name")
                        }
                        out.parentFile?.mkdirs()
                        var entryBytes = 0L
                        out.outputStream().buffered().use { output ->
                            val buffer = ByteArray(DEFAULT_BUFFER_SIZE)
                            while (true) {
                                val count = zis.read(buffer)
                                if (count < 0) break
                                if (count == 0) continue
                                entryBytes += count
                                totalBytes += count
                                if (entryBytes > MAX_FILE_BYTES) {
                                    throw IllegalArgumentException("插件包单文件超过 32MiB：$name")
                                }
                                if (totalBytes > MAX_TOTAL_BYTES) {
                                    throw IllegalArgumentException("插件包总解压量超过 64MiB")
                                }
                                output.write(buffer, 0, count)
                            }
                        }
                        extracted.add(out)
                    }
                    zis.closeEntry()
                }
            }

            val manifestFile = extracted.firstOrNull { it.name == MANIFEST }
            val loneLua = extracted.filter { it.extension.equals("lua", ignoreCase = true) }.singleOrNull()
            if (manifestFile == null && loneLua == null) {
                return Result.failure(IllegalArgumentException("插件包缺少 manifest.json，且不是仅含一个 .lua 的纯 Lua 包"))
            }

            val json = if (manifestFile != null) {
                runCatching { JSONObject(manifestFile.readText()) }
                    .getOrElse { return Result.failure(IllegalArgumentException("manifest.json 解析失败")) }
            } else {
                JSONObject()
            }

            val id = if (manifestFile == null) {
                luaPackageId(loneLua?.nameWithoutExtension.orEmpty())
            } else {
                json.optString("id").trim()
            }
            if (!isValidId(id)) {
                return Result.failure(IllegalArgumentException("非法的插件 id：$id"))
            }
            val name = if (manifestFile == null) id else json.optString("name").ifBlank { id }
            val version = if (manifestFile == null) "0" else json.optString("version").ifBlank { "0" }
            val author = if (manifestFile == null) "" else json.optString("author")
            val description = if (manifestFile == null) "" else json.optString("description")
            val entry = if (manifestFile == null) {
                loneLua?.let { relativePath(cacheRoot, it) }.orEmpty()
            } else {
                json.optString("entry").trim().replace('\\', '/')
            }
            val abi = AsmEngineManager.primaryAbi()

            val luaFile = when {
                manifestFile == null -> loneLua
                entry.endsWith(".lua", ignoreCase = true) ->
                    findEntry(cacheRoot, manifestFile, extracted, entry)
                        ?: return Result.failure(IllegalArgumentException("包内没有 manifest 指定的 Lua 入口：$entry"))
                else -> null
            }
            val soFile = pickSo(extracted, entry, abi, id)
            if (luaFile == null && soFile == null) {
                return Result.failure(IllegalArgumentException("包内没有可运行的 Lua，也没有 $abi 可用的 .so"))
            }

            val module = (id.substringAfterLast('.').substringAfterLast('-').substringAfterLast('_'))
                .ifBlank { "plugin_${System.currentTimeMillis()}" }
                .let { raw ->
                    val cleaned = raw.replace(Regex("[^A-Za-z0-9_]"), "_")
                    if (VALID_MODULE.matches(cleaned)) cleaned else "plugin_$cleaned"
                }

            val staged = if (soFile == null) {
                ""
            } else {
                val stagedResult = LuaPluginBridge.prepareNativePlugin(context, module, soFile.absolutePath)
                stagedResult.getOrNull()
                    ?: return Result.failure(stagedResult.exceptionOrNull() ?: IllegalStateException("插件暂存失败"))
            }
            val luaPath = if (luaFile == null) {
                ""
            } else {
                val target = File(LuaPluginBridge.luaPluginDir(context), "$id.lua")
                luaFile.inputStream().use { input ->
                    target.outputStream().use { output -> input.copyTo(output) }
                }
                target.absolutePath
            }

            if (manifestFile == null) {
                json.put("id", id)
                    .put("name", name)
                    .put("version", version)
                    .put("entry", entry)
            }

            // 记录包信息，供插件中心列表展示
            val pkgDir = File(packagesRoot(context), id.replace('/', '_'))
            if (!pkgDir.exists()) pkgDir.mkdirs()
            File(pkgDir, MANIFEST).writeText(json.toString(2))
            File(pkgDir, "meta.json").writeText(
                JSONObject()
                    .put("id", id)
                    .put("name", name)
                    .put("version", version)
                    .put("author", author)
                    .put("description", description)
                    .put("abi", abi)
                    .put("module", module)
                    .put("soPath", staged)
                    .put("luaPath", luaPath)
                    .toString(2)
            )

            AppLog.i(TAG, "插件包导入成功：$id ($name $version) abi=$abi module=$module lua=${luaPath.isNotBlank()}")
            Result.success(ImportedPackage(id, name, version, author, description, abi, module, staged, luaPath))
        } catch (t: Throwable) {
            AppLog.e(TAG, "插件包导入失败", t)
            Result.failure(t)
        } finally {
            runCatching { cacheDir.deleteRecursively() }
        }
    }

    private fun isValidId(id: String): Boolean = VALID_ID.matches(id) && id != "." && id != ".."

    private fun luaPackageId(raw: String): String {
        val cleaned = raw.replace(Regex("[^A-Za-z0-9._-]"), "_").take(80)
        return if (isValidId(cleaned)) cleaned else "lua_plugin"
    }

    private fun relativePath(root: File, file: File): String =
        file.relativeTo(root).path.replace(File.separatorChar, '/')

    private fun findEntry(root: File, manifest: File, extracted: List<File>, entry: String): File? {
        val candidate = runCatching { File(manifest.parentFile, entry).canonicalFile }.getOrNull() ?: return null
        if (!candidate.path.startsWith(root.path + File.separator)) return null
        return extracted.firstOrNull { it.path == candidate.path }
    }

    /** 按 GGLwb 的规则挑入口 so：entry → lib/<abi>/<id末段>.so → 任意匹配 ABI 的 so。 */
    private fun pickSo(extracted: List<File>, entry: String, abi: String, id: String): File? {
        val byName = extracted.filter { it.name.endsWith(".so") }
        if (entry.isNotBlank()) {
            byName.firstOrNull { it.name == entry.substringAfterLast('/') && it.parentFile?.name == abi }
                ?.let { return it }
            byName.firstOrNull { entry.endsWith(it.name) && it.parentFile?.name == abi }?.let { return it }
        }
        val tail = id.substringAfterLast('.').substringAfterLast('-')
        byName.firstOrNull {
            it.parentFile?.name == abi && it.name.startsWith("lib$tail")
        }?.let { return it }
        return byName.firstOrNull { it.parentFile?.name == abi }
    }

    fun listPackages(context: Context): List<ImportedPackage> {
        val root = packagesRoot(context)
        val dirs = root.listFiles()?.filter { it.isDirectory } ?: return emptyList()
        return dirs.mapNotNull { dir ->
            val meta = File(dir, "meta.json")
            if (!meta.isFile) return@mapNotNull null
            runCatching {
                val json = JSONObject(meta.readText())
                ImportedPackage(
                    id = json.optString("id"),
                    name = json.optString("name"),
                    version = json.optString("version"),
                    author = json.optString("author"),
                    description = json.optString("description"),
                    abi = json.optString("abi"),
                    module = json.optString("module"),
                    soPath = json.optString("soPath"),
                    luaPath = json.optString("luaPath")
                )
            }.getOrNull()
        }
    }

    fun removePackage(context: Context, pkg: ImportedPackage): Boolean {
        runCatching {
            if (pkg.soPath.isNotBlank()) {
                val so = File(pkg.soPath)
                if (so.exists()) {
                    so.setWritable(true, false)
                    so.delete()
                }
            }
            if (pkg.luaPath.isNotBlank()) {
                val lua = File(pkg.luaPath)
                if (lua.exists()) {
                    lua.setWritable(true, false)
                    lua.delete()
                }
            }
            val dir = File(packagesRoot(context), pkg.id.replace('/', '_'))
            if (dir.exists()) dir.deleteRecursively()
        }.onFailure { AppLog.e(TAG, "删除插件包失败：${pkg.id}", it) }
        return !File(packagesRoot(context), pkg.id.replace('/', '_')).exists() &&
            (pkg.soPath.isBlank() || !File(pkg.soPath).exists()) &&
            (pkg.luaPath.isBlank() || !File(pkg.luaPath).exists())
    }
}
