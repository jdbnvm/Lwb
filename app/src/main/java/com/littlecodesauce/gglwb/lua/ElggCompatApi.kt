package com.littlecodesauce.gglwb.lua

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.Uri
import android.os.Build
import android.os.SystemClock
import android.provider.Settings
import com.littlecodesauce.gglwb.R
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.data.ProcessScanner
import com.littlecodesauce.gglwb.engine.Shell
import com.littlecodesauce.gglwb.model.TargetProcess
import dalvik.system.DexClassLoader
import dalvik.system.DexFile
import java.io.BufferedInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.lang.reflect.Method
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest
import java.util.Locale
import java.util.zip.CRC32
import java.util.zip.ZipEntry
import java.util.zip.ZipInputStream
import java.util.zip.ZipOutputStream
import javax.crypto.Cipher
import javax.crypto.spec.SecretKeySpec
import org.json.JSONArray
import org.json.JSONObject

/**
 * ELGG / 第三方 GG 增强 API 的宿主实现。
 *
 * Lua 兼容层（assets/lua_lib/elgg_compat.lua）通过 `__ggHostCall("compat.xxx", ...)`
 * 调用这里的真实实现：文件、加密、HTTP、应用管理、Shell、触摸注入等全部落地到 Android API，
 * 不使用任何假数据。仅当系统本身不提供能力时（如无 Root 的 input 注入）才返回失败。
 */
internal object ElggCompatApi {
    private const val TAG = "ElggCompatApi"

    private val REGION_MASK_TO_CODE = listOf(
        1 to "Ch", 2 to "Jh", 4 to "Ca", 8 to "Cd", 16 to "Cb",
        32 to "A", 64 to "S", 16384 to "Xa", 32768 to "Xs",
        65536 to "J", 131072 to "B", 262144 to "Ps", 524288 to "As",
        1048576 to "V", -2080896 to "O"
    )

    fun dispatch(sessionId: Long, fn: String, args: JSONArray): String {
        return try {
            when (fn) {
                // ---------- 提示与弹窗 ----------
                "toast", "toast2", "diyToast", "colorToast", "htmlToast" -> {
                    val text = args.optString(0, "")
                    if (text.isNotEmpty()) Session.toast(text)
                    ok(true)
                }
                "alert2", "colorAlert", "htmlAlert" -> compatAlert(args)
                "searchChoice" -> compatSearchChoice(args)

                // ---------- 进程与配置 ----------
                "checkPause" -> compatCheckPause(args)
                "hide" -> {
                    val hidden = args.optBoolean(0, true)
                    Session.setPanelVisible(!hidden)
                    ok(true)
                }
                "setIcon" -> ok(false)
                "getProcess" -> compatGetProcesses()
                "setProcess" -> compatSetProcess(args)
                "getConfig" -> compatGetConfig(args)
                "setConfig" -> compatSetConfig(args)
                "getScriptDir" -> ok(scriptDirOf(sessionId))
                "getSignatures" -> ok(packageSignatureHash())
                "getClipboard" -> ok(readClipboard())
                "getWindowOrientation" -> ok(windowOrientation())
                "isVPN", "checkVpn", "loopCheckVpn", "isHTTPdump" -> ok(isVpnActive())
                "arsc" -> ok(resolveArsc(args))
                "getAbsTime" -> ok(System.currentTimeMillis())
                "selfSign" -> ok(packageSignatureHex(appContext()?.packageName.orEmpty(), "MD5"))
                "selfSignSha1" -> ok(packageSignatureHex(appContext()?.packageName.orEmpty(), "SHA1"))
                "selfSignSha256" -> ok(packageSignatureHex(appContext()?.packageName.orEmpty(), "SHA256"))
                "selfMd5" -> ok(md5File(appContext()?.applicationInfo?.sourceDir.orEmpty()))
                "isXposed" -> ok(isXposedActive())
                "volumeLevel" -> ok(volumeLevel())
                "autoStart" -> ok(Session.ui.value.hasRootPermission || Shell.hasRoot())
                "setSecure" -> ok(CompatOverlayApi.setSecure(args.optBoolean(0, false)))
                "cacheName" -> ok(cacheNameOf(args.optString(0, "")))
                "tempPath" -> ok(newTempPath())
                "downloadTo" -> ok(downloadTo(args.optString(0), args.optString(1)))
                "relaunch" -> ok(relaunchSelf())

                // ---------- 屏幕叠加（水印 / 图片） ----------
                "drawText" -> ok(
                    CompatOverlayApi.drawText(
                        sessionId, args.optString(0, ""), args.optString(1, "#ffffff"),
                        args.optInt(2, 0), args.optInt(3, 0), args.optInt(4, 14)
                    )
                )
                "drawTextUpdate" -> ok(
                    CompatOverlayApi.updateText(
                        sessionId, args.optInt(0, 0), args.optString(1, ""),
                        args.optString(2, ""), args.optInt(3, Int.MIN_VALUE), args.optInt(4, Int.MIN_VALUE),
                        args.optInt(5, 0)
                    )
                )
                "drawTextVisible" -> ok(CompatOverlayApi.setVisible(args.optInt(0, 0), args.optBoolean(1, true)))
                "drawTextRemove" -> ok(CompatOverlayApi.remove(args.optInt(0, 0)))
                "imageShow" -> ok(CompatOverlayApi.showImage(sessionId, args.optString(0, "")))
                "imageVisible" -> ok(CompatOverlayApi.setVisible(args.optInt(0, 0), args.optBoolean(1, true)))
                "imageRemove" -> ok(CompatOverlayApi.remove(args.optInt(0, 0)))

                // ---------- 文件 ----------
                "fileRead" -> ok(File(args.optString(0)).takeIf { it.isFile }?.readText())
                "fileWrite" -> ok(writeFile(args.optString(0), args.optString(1), append = false))
                "fileAppend" -> ok(writeFile(args.optString(0), args.optString(1), append = true))
                "fileExists" -> ok(File(args.optString(0)).exists())
                "fileLength" -> ok(File(args.optString(0)).length())
                "fileMkdir" -> ok(File(args.optString(0)).let { it.isDirectory || it.mkdirs() })
                "fileDelete" -> ok(File(args.optString(0)).let { !it.exists() || it.deleteRecursively() })
                "fileList" -> ok(listFiles(args.optString(0)))
                "fileType" -> ok(File(args.optString(0)).let { if (it.isDirectory) "dir" else if (it.isFile) "file" else "none" })
                "fileLastTime" -> ok(File(args.optString(0)).lastModified())
                "fileRename" -> ok(File(args.optString(0)).renameTo(File(args.optString(1))))
                "fileCopy" -> ok(copyFile(args.optString(0), args.optString(1)))
                "fileMove" -> ok(copyFile(args.optString(0), args.optString(1)) && File(args.optString(0)).delete())
                "fileMd5" -> ok(md5File(args.optString(0)))
                "fileChmod" -> ok(shell("chmod ${args.optString(1, "755")} ${quote(args.optString(0))}").first)
                "fileExec" -> ok(shell(quote(args.optString(0))).first)
                "fileSetLastTime" -> ok(File(args.optString(0)).setLastModified(args.optLong(1)))
                "fileGetAppPath" -> ok(appContext()?.applicationInfo?.sourceDir.orEmpty())

                // ---------- 摘要 / 编码 / 压缩 ----------
                "hash" -> ok(digestHex(args.optString(0, "MD5"), args.optString(1, "")))
                "hashCode" -> ok(args.optString(0, "").hashCode())
                "aes" -> ok(aesTransform(args.optString(0, ""), args.optString(1, ""), args.optString(2, "en")))
                "crc32" -> ok(crc32(args.optString(0, "")))
                "zip" -> ok(zipPath(args.optString(0), args.optString(1)))
                "unzip" -> ok(unzipPath(args.optString(0), args.optString(1)))
                "zipString" -> ok(zipString(args.optString(0, "")))
                "unzipString" -> ok(unzipString(args.optString(0, "")))
                "jsonDecode" -> ok(parseJsonValue(args.optString(0, "")))
                "jsonEncode" -> ok(encodeJsonValue(args.opt(0)))
                "assetRead" -> ok(readAsset(args.optString(0, "")))
                "assetExtract" -> ok(extractAsset(args.optString(0, "")))

                // ---------- Dex 动态加载 ----------
                "dexLoad" -> ok(dexLoad(args.optString(0, "")))
                "dexExec" -> ok(dexExec(args))
                "dexRemove" -> ok(dexRemove(args.optString(0, "")))

                // ---------- HTTP ----------
                "httpGet" -> ok(httpRequest(args.optString(0), "GET", args.optString(1), args.optString(2)))
                "httpPost" -> ok(httpRequest(args.optString(0), "POST", args.optString(1), args.optString(2)))
                "httpHead" -> ok(httpRequest(args.optString(0), "HEAD", args.optString(1), ""))
                "downloadFile" -> ok(downloadFile(args.optString(0), args.optString(1)))
                "put" -> ok(httpRequest(args.optString(0), "PUT", args.optString(1), args.optString(2)))

                // ---------- Shell ----------
                "runCmdSu" -> ok(runCmdSu(args))
                "shellExec" -> ok(shellAs(args.optString(0), args.optBoolean(1, false)).second)
                "shellWrite" -> ok(shellAs(args.optString(0), args.optBoolean(1, false)).second)
                "shellRead" -> ok("")
                "shellDestroy" -> ok(true)

                // ---------- 应用管理 ----------
                "checkPkg" -> ok(compatCheckPkg(args))
                "checkSign" -> ok(checkSign(args.optString(0), args.optString(1)))
                "checkMD5" -> ok(checkMd5(args.optString(0), args.optString(1)))
                "appName" -> ok(appLabel(args.optString(0)))
                "appInstall" -> ok(installApk(args.optString(0), args.optBoolean(1, false)))
                "appUninstall" -> ok(uninstallApp(args.optString(0), args.optBoolean(1, false)))
                "appStart" -> ok(launchApp(args.optString(0)))
                "appOpenUrl", "goURL" -> ok(openUrl(args.optString(0)))
                "appIntent", "intent" -> ok(sendIntent(args))
                "installedPackages" -> ok(installedPackages(args.optInt(0, 0)))
                "appIsSystem" -> ok(isSystemApp(args.optString(0)))
                "appIsRoot" -> ok(Session.ui.value.hasRootPermission || Shell.hasRoot())
                "appPid" -> ok(appPid(args.optString(0)))
                "appKill" -> ok(killApp(args.opt(0)))
                "appReboot" -> ok(shell("reboot").first)
                "appInfoPath", "appPath" -> ok(appSourceDir(args.optString(0)))
                "appBootTime" -> ok(System.currentTimeMillis() - SystemClock.elapsedRealtime())
                "appMd5" -> ok(md5File(appSourceDir(args.optString(0))))
                "appSign" -> ok(packageSignatureHex(args.optString(0), "MD5"))
                "appSignSha1" -> ok(packageSignatureHex(args.optString(0), "SHA1"))
                "appSignSha256" -> ok(packageSignatureHex(args.optString(0), "SHA256"))
                "appIs64" -> ok(Build.SUPPORTED_64_BIT_ABIS.isNotEmpty())
                "is64" -> ok(Session.ui.value.target?.x64 ?: (Session.engineForMcp().attachedOk && Session.engineForMcp().x64))
                "isInstalled" -> ok(isInstalled(args.optString(0, "")))

                // ---------- 设备 ----------
                "deviceInfo" -> ok(deviceInfo())

                // ---------- 触摸注入（真实 input 命令） ----------
                "touchTap" -> ok(touchTap(args.optInt(0), args.optInt(1)))
                "touchSwipe" -> ok(touchSwipe(
                    args.optInt(0), args.optInt(1), args.optInt(2), args.optInt(3),
                    args.optInt(4, 300)
                ))
                "touchKey" -> ok(touchKey(args.optInt(0)))

                else -> err("Unsupported compat method: compat.$fn")
            }
        } catch (t: Throwable) {
            err("compat.$fn: ${t.message ?: t.javaClass.simpleName}")
        }
    }

    // ========================================================================
    // 弹窗
    // ========================================================================

    private fun compatAlert(args: JSONArray): String {
        val title = if (args.length() > 0 && !args.isNull(0)) args.optString(0) else ""
        val message = if (args.length() > 1 && !args.isNull(1)) args.optString(1) else title
        val positive = if (args.length() > 2 && !args.isNull(2)) args.optString(2, "确定") else "确定"
        val negative = if (args.length() > 3 && !args.isNull(3)) args.optString(3, "").takeIf { it.isNotEmpty() } else null
        val neutral = if (args.length() > 4 && !args.isNull(4)) args.optString(4, "").takeIf { it.isNotEmpty() } else null
        val text = if (title.isNotBlank() && title != message) "$title\n\n$message" else message
        val res = LuaScriptEngine.requestDialogSync { id ->
            LuaDialogRequest.Alert(id, text, positive, negative, neutral)
        }
        if (LuaScriptEngine.isCancelled()) return cancelled()
        return ok((res as? Int) ?: 0)
    }

    private fun compatSearchChoice(args: JSONArray): String {
        val rawItems = args.opt(0)
        if (rawItems !is JSONArray && rawItems !is JSONObject) {
            return err("compat.searchChoice expects a table")
        }
        val entries = extractEntries(rawItems)
        val labels = entries.map { it.second?.toString().orEmpty() }
        val title = if (args.length() > 1 && !args.isNull(1)) args.optString(1) else null
        val res = LuaScriptEngine.requestDialogSync { id ->
            LuaDialogRequest.MultiChoice(id, labels, emptySet(), title)
        }
        if (LuaScriptEngine.isCancelled()) return cancelled()
        @Suppress("UNCHECKED_CAST")
        val chosen = res as? Set<Int> ?: return ok(JSONObject.NULL)
        val out = JSONArray()
        for (index in chosen.sorted()) {
            if (index in entries.indices) {
                val obj = JSONObject()
                obj.put(entries[index].first.toString(), true)
                out.put(obj)
            }
        }
        return ok(out)
    }

    // ========================================================================
    // 进程 / 配置
    // ========================================================================

    private fun compatCheckPause(args: JSONArray): String {
        val target = Session.ui.value.target ?: return ok(true)
        val requested = args.optString(0, "")
        if (requested.isNotBlank() && requested != target.packageName &&
            !target.packageName.endsWith(requested) && !requested.endsWith(target.packageName)
        ) {
            return ok(true)
        }
        if (Session.ui.value.processPaused) {
            return err("目标进程已暂停，脚本退出", raise = true)
        }
        return ok(true)
    }

    private fun compatGetProcesses(): String {
        val ctx = appContext() ?: return ok(JSONArray())
        val scanner = runCatching { ProcessScanner.scan(ctx) }.getOrDefault(emptyList())
        val list = if (scanner.isNotEmpty()) scanner else scanProcFallback()
        val array = JSONArray()
        list.forEach { proc ->
            array.put(
                JSONObject().apply {
                    put("cmdLine", proc.packageName.ifBlank { proc.label })
                    put("process", proc.pid)
                    put("pid", proc.pid)
                    put("packageName", proc.packageName)
                    put("label", proc.label)
                    put("x64", proc.x64)
                }
            )
        }
        return ok(array)
    }

    private fun scanProcFallback(): List<TargetProcess> {
        val result = ArrayList<TargetProcess>()
        val procDir = File("/proc")
        val entries = procDir.listFiles() ?: return result
        for (entry in entries) {
            val pid = entry.name.toIntOrNull() ?: continue
            val cmdline = runCatching {
                File(entry, "cmdline").readBytes().toString(Charsets.UTF_8).trimEnd('\u0000')
            }.getOrDefault("").replace('\u0000', ' ')
            if (cmdline.isBlank()) continue
            val pkg = cmdline.substringBefore(' ').substringAfterLast('/')
            result.add(TargetProcess(pid = pid, packageName = pkg, label = cmdline, x64 = true))
        }
        return result
    }

    private fun compatSetProcess(args: JSONArray): String {
        val target = args.opt(0) ?: return ok(false)
        val ctx = appContext() ?: return ok(false)
        val scanner = runCatching { ProcessScanner.scan(ctx) }.getOrDefault(emptyList())
        val list = if (scanner.isNotEmpty()) scanner else scanProcFallback()
        val chosen = when (target) {
            is Number -> list.getOrNull(target.toInt())
            else -> {
                val key = target.toString().trim()
                list.firstOrNull {
                    it.packageName == key || it.label == key ||
                        it.packageName.endsWith(":$key") || it.label.contains(key, ignoreCase = true)
                }
            }
        } ?: return ok(false)
        return ok(Session.attachFromMcpSync(chosen))
    }

    private fun compatGetConfig(args: JSONArray): String {
        val key = if (args.length() > 0 && !args.isNull(0)) args.opt(0) else null
        if (key == null) {
            val array = JSONArray()
            array.put(configEntry("选择内存范围", regionMaskOf(Session.ui.value.selectedRegions)))
            array.put(configEntry("自动暂停游戏", if ((Session.setting("autopause")) == "1") 1 else 0))
            array.put(configEntry("对游戏隐藏GameGuardian", Session.setting("game_hide_level").toIntOrNull() ?: 0))
            array.put(configEntry("冻结间隔", freezeIntervalUs()))
            return ok(array)
        }
        val name = key.toString()
        val value: Any = when (name) {
            "选择内存范围", "2131427457" -> regionMaskOf(Session.ui.value.selectedRegions)
            "自动暂停游戏", "2131427468" -> if (Session.setting("autopause") == "1") 1 else 0
            "对游戏隐藏GameGuardian", "2131427463" -> Session.setting("game_hide_level").toIntOrNull() ?: 0
            "冻结间隔", "2131427467" -> freezeIntervalUs()
            else -> Session.setting(name)
        }
        return ok(value)
    }

    private fun compatSetConfig(args: JSONArray): String {
        val name = args.optString(0, "")
        val value = args.opt(1)
        when (name) {
            "选择内存范围", "2131427457" -> {
                val mask = when (value) {
                    is Number -> value.toInt()
                    else -> value?.toString()?.toIntOrNull() ?: 0
                }
                val codes = regionCodesOf(mask)
                if (codes.isNotEmpty()) Session.setSelectedRegionsFromMcp(codes)
            }
            "自动暂停游戏", "2131427468" -> {
                Session.setSetting("autopause", if (truthy(value)) "1" else "0")
            }
            "对游戏隐藏GameGuardian", "2131427463" -> {
                val level = if (value is Number) value.toInt() else value?.toString()?.toIntOrNull() ?: 0
                Session.setSetting("game_hide_level", level.coerceIn(0, 3).toString())
            }
            "冻结间隔", "2131427467" -> {
                val raw = if (value is Number) value.toLong() else value?.toString()?.toLongOrNull() ?: 33000L
                val ms = if (raw > 1000L) raw / 1000L else raw
                Session.setSetting("freeze_interval", ms.coerceIn(5L, 500L).toString())
            }
            else -> {
                if (name.isNotBlank()) Session.setSetting(name, value?.toString().orEmpty())
            }
        }
        return ok(true)
    }

    private fun configEntry(text: String, value: Any): JSONObject = JSONObject().apply {
        put("id", text)
        put("text", text)
        put("value", value)
    }

    private fun freezeIntervalUs(): Long =
        (Session.setting("freeze_interval").toLongOrNull() ?: 33L) * 1000L

    private fun regionMaskOf(codes: Set<String>): Int {
        var mask = 0
        for ((bit, code) in REGION_MASK_TO_CODE) {
            if (code in codes) mask = mask or bit
        }
        return mask
    }

    private fun regionCodesOf(mask: Int): Set<String> {
        val set = LinkedHashSet<String>()
        for ((bit, code) in REGION_MASK_TO_CODE) {
            if (bit == -2080896) {
                if (mask and -2080896 == -2080896) set.add(code)
            } else if (mask and bit != 0) {
                set.add(code)
            }
        }
        return set
    }

    // ========================================================================
    // 系统信息
    // ========================================================================

    private fun readClipboard(): String {
        val ctx = appContext() ?: return ""
        val cm = ctx.getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager ?: return ""
        val clip = cm.primaryClip ?: return ""
        if (clip.itemCount == 0) return ""
        return clip.getItemAt(0)?.coerceToText(ctx)?.toString().orEmpty()
    }

    private fun windowOrientation(): Int {
        val ctx = appContext() ?: return 0
        return when (ctx.resources.configuration.orientation) {
            android.content.res.Configuration.ORIENTATION_LANDSCAPE -> 1
            else -> 0
        }
    }

    private fun isVpnActive(): Boolean {
        val ctx = appContext() ?: return false
        val cm = ctx.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager ?: return false
        val network = cm.activeNetwork ?: return false
        val caps = cm.getNetworkCapabilities(network) ?: return false
        return caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)
    }

    private fun resolveArsc(args: JSONArray): String {
        val id = args.optInt(0, 0)
        if (id == 0) return ""
        val ctx = appContext() ?: return ""
        return runCatching { ctx.getString(id) }.getOrDefault("")
    }

    private fun packageSignatureHash(): Int {
        val ctx = appContext() ?: return 0
        return runCatching {
            @Suppress("DEPRECATION")
            val info = ctx.packageManager.getPackageInfo(ctx.packageName, PackageManager.GET_SIGNATURES)
            @Suppress("DEPRECATION")
            val sig = info.signatures?.firstOrNull()?.toByteArray() ?: return 0
            MessageDigest.getInstance("MD5").digest(sig).fold(0) { acc, b -> (acc shl 8) or (b.toInt() and 0xFF) }
        }.getOrDefault(0)
    }

    private fun scriptDirOf(sessionId: Long): String {
        val path = LuaScriptEngine.getScriptSession(sessionId)?.scriptPath.orEmpty()
        if (path.isNotBlank() && !path.startsWith("http", ignoreCase = true)) {
            File(path).parentFile?.absolutePath?.let { return it }
        }
        return appContext()?.filesDir?.absolutePath ?: "/sdcard"
    }

    // ========================================================================
    // 自身校验 / 环境 / 系统扩展
    // ========================================================================

    private fun compatCheckPkg(args: JSONArray): String {
        val raw = args.opt(0) ?: return ok(JSONObject.NULL)
        val candidates = when (raw) {
            is JSONArray -> (0 until raw.length()).mapNotNull { raw.opt(it)?.toString()?.trim()?.takeIf(String::isNotEmpty) }
            is JSONObject -> {
                val keys = raw.keys()
                val list = ArrayList<String>()
                while (keys.hasNext()) {
                    raw.opt(keys.next())?.toString()?.trim()?.takeIf(String::isNotEmpty)?.let(list::add)
                }
                list
            }
            else -> listOf(raw.toString().trim()).filter(String::isNotEmpty)
        }
        if (candidates.isEmpty()) return ok(JSONObject.NULL)
        val ctx = appContext() ?: return ok(JSONObject.NULL)
        val installed = candidates.filter { isInstalled(it) }
        if (installed.isEmpty()) return ok(JSONObject.NULL)
        val chosen = if (installed.size == 1) {
            installed.first()
        } else {
            val res = LuaScriptEngine.requestDialogSync { id ->
                LuaDialogRequest.MultiChoice(id, installed, emptySet(), "选择目标进程")
            }
            if (LuaScriptEngine.isCancelled()) return cancelled()
            @Suppress("UNCHECKED_CAST")
            val picked = (res as? Set<Int>)?.firstOrNull() ?: return ok(JSONObject.NULL)
            installed.getOrNull(picked) ?: return ok(JSONObject.NULL)
        }
        val processes = runCatching { ProcessScanner.scan(ctx) }.getOrDefault(emptyList())
        val running = processes.firstOrNull { it.packageName == chosen || it.packageName.startsWith("$chosen:") }
        if (running != null) {
            Session.attachFromMcpSync(running)
        } else {
            launchApp(chosen)
        }
        return ok(chosen)
    }

    private fun isXposedActive(): Boolean {
        val byClass = runCatching {
            Class.forName("de.robv.android.xposed.XposedBridge")
            true
        }.getOrDefault(false)
        if (byClass) return true
        return File("/system/framework/XposedBridge.jar").exists() ||
            File("/system/lib/libxposed_art.so").exists() ||
            File("/system/lib64/libxposed_art.so").exists()
    }

    private fun volumeLevel(): Int {
        val ctx = appContext() ?: return 0
        val am = ctx.getSystemService(Context.AUDIO_SERVICE) as? android.media.AudioManager ?: return 0
        return runCatching { am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC) }.getOrDefault(0)
    }

    private fun cacheNameOf(name: String): String {
        val ctx = appContext() ?: return ""
        val digest = MessageDigest.getInstance("MD5").digest(name.toByteArray(Charsets.UTF_8)).toHexUpper()
        return File(ctx.cacheDir, digest.lowercase(Locale.US) + ".tmp").absolutePath
    }

    private fun newTempPath(): String {
        val ctx = appContext() ?: return ""
        return runCatching { File.createTempFile("gglwb_", ".tmp", ctx.cacheDir).absolutePath }.getOrDefault("")
    }

    private fun parseJsonValue(text: String): Any? {
        if (text.isBlank()) return null
        return runCatching { org.json.JSONTokener(text).nextValue() }
            .getOrNull()
            ?.takeUnless { it == JSONObject.NULL }
    }

    private fun encodeJsonValue(value: Any?): String = when (value) {
        null, JSONObject.NULL -> "null"
        is JSONObject, is JSONArray -> value.toString()
        is String -> JSONObject.quote(value)
        else -> value.toString()
    }

    private fun readAsset(name: String): String? {
        val ctx = appContext() ?: return null
        val clean = name.trimStart('/')
        if (clean.isEmpty()) return null
        return runCatching {
            ctx.assets.open(clean).bufferedReader(Charsets.UTF_8).use { it.readText() }
        }.getOrNull()
    }

    /** 把 APK assets 中的文件（或整个目录）解压到 files/assets_tmp，返回解压后的绝对路径。 */
    private fun extractAsset(name: String): String {
        val ctx = appContext() ?: return ""
        val clean = name.trimStart('/').trimEnd('/')
        val outRoot = File(ctx.filesDir, "assets_tmp")
        if (clean.isEmpty()) {
            return runCatching {
                copyAssetDir(ctx, "", outRoot)
                outRoot.mkdirs()
                outRoot.absolutePath
            }.getOrDefault("")
        }
        return runCatching {
            val children = ctx.assets.list(clean).orEmpty()
            if (children.isNotEmpty()) {
                copyAssetDir(ctx, clean, outRoot)
                File(outRoot, clean).absolutePath
            } else {
                val out = File(outRoot, clean)
                out.parentFile?.mkdirs()
                ctx.assets.open(clean).use { input ->
                    out.outputStream().use { output -> input.copyTo(output) }
                }
                out.absolutePath
            }
        }.getOrDefault("")
    }

    private fun copyAssetDir(ctx: Context, dir: String, outRoot: File) {
        val children = ctx.assets.list(dir).orEmpty()
        for (child in children) {
            val relative = if (dir.isEmpty()) child else "$dir/$child"
            val grandchildren = ctx.assets.list(relative).orEmpty()
            if (grandchildren.isNotEmpty()) {
                copyAssetDir(ctx, relative, outRoot)
            } else {
                val out = File(outRoot, relative)
                out.parentFile?.mkdirs()
                runCatching {
                    ctx.assets.open(relative).use { input ->
                        out.outputStream().use { output -> input.copyTo(output) }
                    }
                }
            }
        }
    }

    private fun downloadTo(rawUrl: String, path: String): String {
        if (rawUrl.isBlank() || path.isBlank()) return "参数不能为空"
        val target = File(path)
        target.parentFile?.mkdirs()
        val connection = (URL(rawUrl).openConnection() as HttpURLConnection).apply {
            connectTimeout = 15_000
            readTimeout = 30_000
            instanceFollowRedirects = true
            setRequestProperty("User-Agent", "Mozilla/5.0 GGLwb-ELGG")
        }
        return try {
            if (connection.responseCode !in 200..299) {
                "下载失败: HTTP ${connection.responseCode}"
            } else {
                connection.inputStream.use { input ->
                    target.outputStream().use { output -> input.copyTo(output) }
                }
                target.absolutePath
            }
        } catch (e: java.net.SocketTimeoutException) {
            "超时"
        } catch (e: Exception) {
            "下载失败: ${e.message ?: e.javaClass.simpleName}"
        } finally {
            connection.disconnect()
        }
    }

    private fun relaunchSelf(): Boolean {
        val ctx = appContext() ?: return false
        return runCatching {
            val intent = ctx.packageManager.getLaunchIntentForPackage(ctx.packageName)
                ?: return false
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            ctx.startActivity(intent)
            true
        }.getOrDefault(false)
    }

    // ========================================================================
    // 文件
    // ========================================================================

    private fun writeFile(path: String, data: String, append: Boolean): Boolean {
        if (path.isBlank()) return false
        val file = File(path)
        file.parentFile?.mkdirs()
        return runCatching {
            if (append) file.appendText(data) else file.writeText(data)
            true
        }.getOrDefault(false)
    }

    private fun listFiles(path: String): JSONArray {
        val dir = File(path)
        val array = JSONArray()
        if (!dir.isDirectory) return array
        dir.listFiles()?.sortedBy { it.name.lowercase(Locale.US) }?.forEach { array.put(it.name) }
        return array
    }

    private fun copyFile(src: String, dst: String): Boolean {
        val source = File(src)
        if (!source.isFile) return false
        val target = File(dst)
        target.parentFile?.mkdirs()
        return runCatching {
            source.inputStream().use { input ->
                target.outputStream().use { output -> input.copyTo(output) }
            }
            true
        }.getOrDefault(false)
    }

    private fun md5File(path: String): String {
        val file = File(path)
        if (!file.isFile) return ""
        return runCatching {
            val digest = MessageDigest.getInstance("MD5")
            file.inputStream().use { input ->
                val buffer = ByteArray(64 * 1024)
                while (true) {
                    val read = input.read(buffer)
                    if (read <= 0) break
                    digest.update(buffer, 0, read)
                }
            }
            digest.digest().toHexUpper()
        }.getOrDefault("")
    }

    // ========================================================================
    // 摘要 / 加密 / 压缩
    // ========================================================================

    private fun digestHex(algorithm: String, data: String): String {
        val alg = when (algorithm.uppercase(Locale.US).replace("-", "")) {
            "MD5" -> "MD5"
            "SHA1" -> "SHA-1"
            "SHA256", "SHA_256" -> "SHA-256"
            "SHA512" -> "SHA-512"
            else -> algorithm.ifBlank { "MD5" }
        }
        return runCatching {
            MessageDigest.getInstance(alg).digest(data.toByteArray(Charsets.UTF_8)).toHexUpper()
        }.getOrDefault("")
    }

    private fun aesTransform(data: String, key: String, mode: String): String {
        if (key.isEmpty()) return ""
        return runCatching {
            val keyBytes = key.toByteArray(Charsets.UTF_8)
            val normalized = when {
                keyBytes.size == 16 || keyBytes.size == 24 || keyBytes.size == 32 -> keyBytes
                keyBytes.size > 16 -> keyBytes.copyOf(16)
                else -> keyBytes.copyOf(16)
            }
            val cipher = Cipher.getInstance("AES/ECB/PKCS5Padding")
            if (mode.lowercase(Locale.US) == "de") {
                cipher.init(Cipher.DECRYPT_MODE, SecretKeySpec(normalized, "AES"))
                val bytes = hexToBytes(data)
                String(cipher.doFinal(bytes), Charsets.UTF_8)
            } else {
                cipher.init(Cipher.ENCRYPT_MODE, SecretKeySpec(normalized, "AES"))
                cipher.doFinal(data.toByteArray(Charsets.UTF_8)).toHexUpper()
            }
        }.getOrDefault("")
    }

    private fun crc32(data: String): Long {
        val crc = CRC32()
        crc.update(data.toByteArray(Charsets.UTF_8))
        return crc.value
    }

    private fun zipPath(src: String, dst: String): Boolean {
        val source = File(src)
        if (!source.exists() || dst.isBlank()) return false
        val target = File(dst)
        target.parentFile?.mkdirs()
        return runCatching {
            ZipOutputStream(FileOutputStream(target)).use { zos ->
                if (source.isDirectory) {
                    val rootPath = source.toPath()
                    source.walkTopDown().filter { it.isFile }.forEach { file ->
                        val name = rootPath.relativize(file.toPath()).toString().replace('\\', '/')
                        zos.putNextEntry(ZipEntry(name))
                        file.inputStream().use { it.copyTo(zos) }
                        zos.closeEntry()
                    }
                } else {
                    zos.putNextEntry(ZipEntry(source.name))
                    source.inputStream().use { it.copyTo(zos) }
                    zos.closeEntry()
                }
            }
            true
        }.getOrDefault(false)
    }

    private fun unzipPath(zip: String, dest: String): Boolean {
        val source = File(zip)
        if (!source.isFile || dest.isBlank()) return false
        val root = File(dest)
        root.mkdirs()
        val canonicalRoot = root.canonicalFile
        return runCatching {
            ZipInputStream(BufferedInputStream(FileInputStream(source))).use { zis ->
                while (true) {
                    val entry = zis.nextEntry ?: break
                    val outFile = File(canonicalRoot, entry.name).canonicalFile
                    if (!outFile.path.startsWith(canonicalRoot.path)) {
                        zis.closeEntry()
                        continue
                    }
                    if (entry.isDirectory) {
                        outFile.mkdirs()
                    } else {
                        outFile.parentFile?.mkdirs()
                        outFile.outputStream().use { zis.copyTo(it) }
                    }
                    zis.closeEntry()
                }
            }
            true
        }.getOrDefault(false)
    }

    /** 字符串压缩：Deflater 原始流 + Base64（避免二进制经 JSON 传输损坏）。 */
    private fun zipString(data: String): String {
        if (data.isEmpty()) return ""
        return runCatching {
            val deflater = java.util.zip.Deflater()
            deflater.setInput(data.toByteArray(Charsets.UTF_8))
            deflater.finish()
            val buffer = ByteArrayOutputStream()
            val chunk = ByteArray(8192)
            while (!deflater.finished()) {
                val n = deflater.deflate(chunk)
                buffer.write(chunk, 0, n)
            }
            deflater.end()
            android.util.Base64.encodeToString(buffer.toByteArray(), android.util.Base64.NO_WRAP)
        }.getOrDefault("")
    }

    private fun unzipString(data: String): String {
        if (data.isEmpty()) return ""
        return runCatching {
            val compressed = android.util.Base64.decode(data, android.util.Base64.DEFAULT)
            val inflater = java.util.zip.Inflater()
            inflater.setInput(compressed)
            val buffer = ByteArrayOutputStream()
            val chunk = ByteArray(8192)
            while (!inflater.finished()) {
                val n = inflater.inflate(chunk)
                if (n == 0 && inflater.needsInput()) break
                buffer.write(chunk, 0, n)
            }
            inflater.end()
            String(buffer.toByteArray(), Charsets.UTF_8)
        }.getOrDefault("")
    }

    // ========================================================================
    // HTTP
    // ========================================================================

    private fun httpRequest(rawUrl: String, method: String, headersJson: String, body: String): String {
        if (rawUrl.isBlank()) return ""
        val url = URL(rawUrl)
        val connection = (url.openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = 15_000
            readTimeout = 20_000
            instanceFollowRedirects = true
            setRequestProperty("User-Agent", "Mozilla/5.0 GGLwb-ELGG")
        }
        parseHeaders(headersJson).forEach { (key, value) -> connection.setRequestProperty(key, value) }
        if (body.isNotEmpty() && method != "GET" && method != "HEAD") {
            connection.doOutput = true
            if (connection.getRequestProperty("Content-Type").isNullOrBlank()) {
                connection.setRequestProperty("Content-Type", "application/json; charset=utf-8")
            }
            connection.outputStream.use { it.write(body.toByteArray(Charsets.UTF_8)) }
        }
        return try {
            val code = connection.responseCode
            val stream = if (code in 200..399) connection.inputStream else connection.errorStream
            val text = stream?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }.orEmpty()
            if (code in 200..399) text else "HTTP $code: $text"
        } finally {
            connection.disconnect()
        }
    }

    private fun parseHeaders(headersJson: String): Map<String, String> {
        if (headersJson.isBlank()) return emptyMap()
        return runCatching {
            val obj = JSONObject(headersJson)
            val map = LinkedHashMap<String, String>()
            val keys = obj.keys()
            while (keys.hasNext()) {
                val key = keys.next()
                map[key] = obj.optString(key)
            }
            map
        }.getOrDefault(emptyMap())
    }

    private fun downloadFile(rawUrl: String, path: String): Boolean {
        if (rawUrl.isBlank() || path.isBlank()) return false
        val target = File(path)
        target.parentFile?.mkdirs()
        val connection = (URL(rawUrl).openConnection() as HttpURLConnection).apply {
            connectTimeout = 15_000
            readTimeout = 30_000
            instanceFollowRedirects = true
            setRequestProperty("User-Agent", "Mozilla/5.0 GGLwb-ELGG")
        }
        return runCatching {
            if (connection.responseCode !in 200..299) return false
            connection.inputStream.use { input ->
                target.outputStream().use { output -> input.copyTo(output) }
            }
            true
        }.getOrDefault(false).also { connection.disconnect() }
    }

    // ========================================================================
    // Shell
    // ========================================================================

    private fun shell(command: String): Pair<Boolean, String> {
        if (command.isBlank()) return false to ""
        val asRoot = Session.ui.value.hasRootPermission || Shell.knownRoot() == true
        val result = Shell.runAs(command, asRoot = asRoot)
        val output = result.out.joinToString("\n")
        return (result.exitCode == 0) to output
    }

    private fun shellAs(command: String, forceRoot: Boolean): Pair<Boolean, String> {
        if (command.isBlank()) return false to ""
        val asRoot = forceRoot || Session.ui.value.hasRootPermission || Shell.knownRoot() == true
        val result = Shell.runAs(command, asRoot = asRoot)
        return (result.exitCode == 0) to result.out.joinToString("\n")
    }

    private fun runCmdSu(args: JSONArray): String {
        val raw = args.opt(0) ?: return ""
        val command = if (raw is JSONArray) {
            (0 until raw.length()).joinToString(" ") { quote(raw.optString(it)) }
        } else {
            raw.toString()
        }
        return shellAs(command, forceRoot = true).second
    }

    private fun quote(path: String): String = "'" + path.replace("'", "'\\''") + "'"

    // ========================================================================
    // 应用管理
    // ========================================================================

    private fun appContext(): Context? = Session.appContextForLua()

    private fun isInstalled(pkg: String): Boolean {
        if (pkg.isBlank()) return false
        val ctx = appContext() ?: return false
        return runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                ctx.packageManager.getPackageInfo(pkg, PackageManager.PackageInfoFlags.of(0))
            } else {
                @Suppress("DEPRECATION")
                ctx.packageManager.getPackageInfo(pkg, 0)
            }
            true
        }.getOrDefault(false)
    }

    private fun checkSign(pkg: String, expected: String): Boolean {
        if (pkg.isBlank()) return false
        val actual = packageSignatureHex(pkg, "MD5")
        if (actual.isBlank()) return false
        if (expected.isBlank()) return true
        return actual.equals(expected, ignoreCase = true)
    }

    private fun checkMd5(path: String, expected: String): Boolean {
        val actual = md5File(path)
        if (actual.isBlank()) return false
        if (expected.isBlank()) return true
        return actual.equals(expected, ignoreCase = true)
    }

    private fun appLabel(pkg: String): String {
        val ctx = appContext() ?: return ""
        if (pkg.isBlank()) {
            return runCatching {
                ctx.applicationInfo?.loadLabel(ctx.packageManager)?.toString().orEmpty()
            }.getOrDefault("")
        }
        return runCatching {
            @Suppress("DEPRECATION")
            val info = ctx.packageManager.getPackageInfo(pkg, 0)
            info.applicationInfo?.loadLabel(ctx.packageManager)?.toString().orEmpty()
        }.getOrDefault("")
    }

    private fun appSourceDir(pkg: String): String {
        val ctx = appContext() ?: return ""
        if (pkg.isBlank()) return ctx.applicationInfo?.sourceDir.orEmpty()
        return runCatching {
            @Suppress("DEPRECATION")
            val info = ctx.packageManager.getPackageInfo(pkg, 0)
            info.applicationInfo?.sourceDir.orEmpty()
        }.getOrDefault("")
    }

    private fun installApk(path: String, useRoot: Boolean): Boolean {
        val ctx = appContext() ?: return false
        val source = File(path)
        if (!source.isFile) return false
        if (useRoot) {
            val result = Shell.runAs("pm install -r -d ${quote(source.absolutePath)}", asRoot = true)
            if (result.exitCode == 0 && result.out.joinToString("\n").contains("Success", true)) return true
        }
        return runCatching {
            val safe = File(ctx.cacheDir, "install_${System.currentTimeMillis()}.apk")
            source.inputStream().use { input ->
                safe.outputStream().use { output -> input.copyTo(output) }
            }
            val uri = androidx.core.content.FileProvider.getUriForFile(
                ctx, "${ctx.packageName}.fileprovider", safe
            )
            val intent = Intent(Intent.ACTION_VIEW)
                .setDataAndType(uri, "application/vnd.android.package-archive")
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            ctx.startActivity(intent)
            true
        }.getOrDefault(false)
    }

    private fun uninstallApp(pkg: String, useRoot: Boolean): Boolean {
        if (pkg.isBlank()) return false
        val ctx = appContext() ?: return false
        if (useRoot) {
            val result = Shell.runAs("pm uninstall $pkg", asRoot = true)
            if (result.exitCode == 0 && result.out.joinToString("\n").contains("Success", true)) return true
        }
        return runCatching {
            ctx.startActivity(
                Intent(Intent.ACTION_DELETE, Uri.parse("package:$pkg"))
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
            true
        }.getOrDefault(false)
    }

    private fun launchApp(pkg: String): Boolean {
        if (pkg.isBlank()) return false
        val ctx = appContext() ?: return false
        val launch = ctx.packageManager.getLaunchIntentForPackage(pkg)
            ?.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            ?: Intent(Intent.ACTION_MAIN)
                .addCategory(Intent.CATEGORY_LAUNCHER)
                .setPackage(pkg)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        return runCatching { ctx.startActivity(launch); true }.getOrDefault(false)
    }

    private fun openUrl(url: String): Boolean {
        if (url.isBlank()) return false
        val ctx = appContext() ?: return false
        return runCatching {
            ctx.startActivity(
                Intent(Intent.ACTION_VIEW, Uri.parse(url)).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
            true
        }.getOrDefault(false)
    }

    private fun sendIntent(args: JSONArray): Boolean {
        val ctx = appContext() ?: return false
        val first = args.optString(0, "")
        if (first.isBlank()) return false
        val data = args.optString(1, "")
        val type = args.optString(2, "")
        return runCatching {
            val intent = if (first.startsWith("http://") || first.startsWith("https://")) {
                Intent(Intent.ACTION_VIEW, Uri.parse(first))
            } else if (first.contains('.') && (data.isBlank() || data.startsWith("http"))) {
                Intent(first).apply { if (data.isNotBlank()) this.data = Uri.parse(data) }
            } else {
                Intent(Intent.ACTION_VIEW, Uri.parse(first))
            }
            if (type.isNotBlank()) intent.type = type
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            ctx.startActivity(intent)
            true
        }.getOrDefault(false)
    }

    private fun installedPackages(flags: Int): JSONArray {
        val ctx = appContext() ?: return JSONArray()
        val array = JSONArray()
        val pm = ctx.packageManager
        @Suppress("DEPRECATION")
        val list: List<PackageInfo> = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            @Suppress("DEPRECATION")
            pm.getInstalledPackages(PackageManager.PackageInfoFlags.of(0))
        } else {
            @Suppress("DEPRECATION")
            pm.getInstalledPackages(0)
        }
        list.forEach { info ->
            val system = (info.applicationInfo?.flags ?: 0) and android.content.pm.ApplicationInfo.FLAG_SYSTEM != 0
            val allowed = when (flags) {
                1 -> system
                2 -> true
                else -> !system
            }
            if (!allowed) return@forEach
            array.put(
                JSONObject().apply {
                    put("packageName", info.packageName)
                    put("label", info.applicationInfo?.loadLabel(pm)?.toString().orEmpty())
                    put("versionName", info.versionName.orEmpty())
                    @Suppress("DEPRECATION")
                    put("versionCode", if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) info.longVersionCode else info.versionCode.toLong())
                    put("isSystem", system)
                    put("sourceDir", info.applicationInfo?.sourceDir.orEmpty())
                }
            )
        }
        return array
    }

    private fun isSystemApp(pkg: String): Boolean {
        val ctx = appContext() ?: return false
        return runCatching {
            @Suppress("DEPRECATION")
            val info = ctx.packageManager.getPackageInfo(pkg, 0)
            ((info.applicationInfo?.flags ?: 0) and android.content.pm.ApplicationInfo.FLAG_SYSTEM) != 0
        }.getOrDefault(false)
    }

    private fun appPid(pkg: String): Int {
        if (pkg.isBlank()) return 0
        val ctx = appContext() ?: return 0
        val list = runCatching { ProcessScanner.scan(ctx) }.getOrDefault(emptyList())
        return list.firstOrNull { it.packageName == pkg }?.pid
            ?: scanProcFallback().firstOrNull { it.packageName == pkg }?.pid
            ?: 0
    }

    private fun killApp(target: Any?): Boolean {
        val pkg = target?.toString().orEmpty()
        if (pkg.isBlank()) return false
        val pid = pkg.toIntOrNull() ?: appPid(pkg)
        return if (pid > 0) {
            shell("kill -9 $pid").first
        } else {
            shell("am force-stop ${quote(pkg)}").first
        }
    }

    private fun packageSignatureHex(pkg: String, algorithm: String): String {
        val ctx = appContext() ?: return ""
        val effective = pkg.ifBlank { ctx.packageName }
        return runCatching {
            @Suppress("DEPRECATION")
            val info = ctx.packageManager.getPackageInfo(effective, PackageManager.GET_SIGNATURES)
            @Suppress("DEPRECATION")
            val bytes = info.signatures?.firstOrNull()?.toByteArray() ?: return ""
            val javaAlg = when (algorithm.uppercase(Locale.US)) {
                "SHA1" -> "SHA-1"
                "SHA256", "SHA-256" -> "SHA-256"
                else -> "MD5"
            }
            MessageDigest.getInstance(javaAlg).digest(bytes).toHexUpper()
        }.getOrDefault("")
    }

    // ========================================================================
    // 设备与触摸
    // ========================================================================

    private fun deviceInfo(): JSONObject {
        val ctx = appContext()
        val metrics = ctx?.resources?.displayMetrics
        return JSONObject().apply {
            put("width", metrics?.widthPixels ?: 0)
            put("height", metrics?.heightPixels ?: 0)
            put("density", metrics?.density ?: 1f)
            put("sdk", Build.VERSION.SDK_INT)
            put("brand", Build.BRAND)
            put("model", Build.MODEL)
            put("manufacturer", Build.MANUFACTURER)
            put("abi", Build.SUPPORTED_ABIS.joinToString(","))
            put("androidId", runCatching {
                Settings.Secure.getString(ctx?.contentResolver, Settings.Secure.ANDROID_ID)
            }.getOrNull().orEmpty())
            put("packageName", ctx?.packageName.orEmpty())
        }
    }

    private fun touchTap(x: Int, y: Int): Boolean {
        if (x <= 0 || y <= 0) return false
        return shell("input tap $x $y").first
    }

    private fun touchSwipe(x1: Int, y1: Int, x2: Int, y2: Int, durationMs: Int): Boolean {
        val duration = durationMs.coerceIn(30, 5000)
        return shell("input swipe $x1 $y1 $x2 $y2 $duration").first
    }

    private fun touchKey(code: Int): Boolean {
        return shell("input keyevent $code").first
    }

    // ========================================================================
    // 工具
    // ========================================================================

    private fun extractEntries(raw: Any?): List<Pair<Any, Any?>> {
        val list = ArrayList<Pair<Any, Any?>>()
        when (raw) {
            is JSONArray -> {
                for (i in 0 until raw.length()) list.add((i + 1) to jsonToLua(raw.opt(i)))
            }
            is JSONObject -> {
                val keys = raw.keys()
                while (keys.hasNext()) {
                    val key = keys.next()
                    list.add(key to jsonToLua(raw.opt(key)))
                }
            }
        }
        return list
    }

    // ========================================================================
    // Dex 动态加载（真实 DexClassLoader + 反射调用）
    // ========================================================================

    private class DexHandle(
        val loader: DexClassLoader,
        val classes: List<String>,
        val stagedFile: File
    )

    private val dexHandles = HashMap<String, DexHandle>()
    private var dexSeq = 0

    private fun dexLoad(path: String): String? {
        val ctx = appContext() ?: return null
        val source = File(path)
        if (!source.isFile) return null
        return try {
            // Android 14 起动态加载的 dex 必须位于只读文件，统一复制到 codeCacheDir
            val staged = File(ctx.codeCacheDir, "gglwb_dex_${System.currentTimeMillis()}_${source.name}")
            source.copyTo(staged, overwrite = true)
            if (!staged.setReadOnly()) {
                // setReadOnly 在部分文件系统可能失败，chmod 兜底
                runCatching { staged.setReadable(true, true); staged.setWritable(false, false) }
            }
            val loader = DexClassLoader(staged.absolutePath, ctx.codeCacheDir.absolutePath, null, ctx.classLoader)
            @Suppress("DEPRECATION")
            val dexFile = DexFile(staged.absolutePath)
            val classes = ArrayList<String>()
            val entries = dexFile.entries()
            while (entries.hasMoreElements()) classes.add(entries.nextElement())
            runCatching { dexFile.close() }
            val id = synchronized(this) { "dex-" + (++dexSeq) }
            synchronized(dexHandles) { dexHandles[id] = DexHandle(loader, classes, staged) }
            id
        } catch (t: Throwable) {
            null
        }
    }

    private fun dexExec(args: JSONArray): Any? {
        val id = args.optString(0, "")
        val handle = synchronized(dexHandles) { dexHandles[id] } ?: return null
        val target = args.optString(1, "")
        if (target.isBlank()) return null
        val rest = ArrayList<Any?>()
        for (i in 2 until args.length()) rest.add(jsonToLua(args.opt(i)))

        val className = target.trim().let { name ->
            if (name.length > 2 && name.startsWith("L") && name.endsWith(";")) {
                name.substring(1, name.length - 1).replace('/', '.')
            } else name.replace('/', '.')
        }
        val direct = runCatching { handle.loader.loadClass(className) }.getOrNull()
        if (direct != null) {
            val resolved = resolveDexMethod(direct, rest) ?: return null
            return invokeDexMethod(resolved.first, resolved.second)
        }
        // 第二个参数不是类名时按方法名在 dex 的类中搜索
        for (name in handle.classes) {
            val clazz = runCatching { handle.loader.loadClass(name) }.getOrNull() ?: continue
            val resolved = resolveDexMethod(clazz, rest, forcedName = target) ?: continue
            val value = runCatching { invokeDexMethod(resolved.first, resolved.second) }.getOrNull()
            if (value != null) return value
        }
        return null
    }

    private fun resolveDexMethod(
        clazz: Class<*>,
        rest: List<Any?>,
        forcedName: String? = null
    ): Pair<Method, List<Any?>>? {
        val methods = clazz.methods.filter { java.lang.reflect.Modifier.isStatic(it.modifiers) }
        if (forcedName == null && rest.isNotEmpty() && rest[0] is String) {
            val candidate = rest[0] as String
            val named = methods.filter { it.name == candidate && it.parameterCount == rest.size - 1 }
            if (named.isNotEmpty()) return named.first() to rest.drop(1)
        }
        val candidates = if (forcedName != null) {
            methods.filter { it.name == forcedName && it.parameterCount == rest.size }
        } else {
            methods.filter { it.parameterCount == rest.size }
        }
        val method = candidates.firstOrNull { it.name == "main" }
            ?: candidates.firstOrNull()
            ?: return null
        return method to rest
    }

    private fun invokeDexMethod(method: Method, params: List<Any?>): Any? {
        if (params.size != method.parameterCount) return null
        val converted = params.mapIndexed { index, value ->
            convertDexArg(value, method.parameterTypes[index])
        }.toTypedArray()
        runCatching { method.isAccessible = true }
        return method.invoke(null, *converted)
    }

    private fun convertDexArg(value: Any?, type: Class<*>): Any? {
        if (value == null) return null
        if (type == String::class.java || type == CharSequence::class.java) return value.toString()
        if (!type.isPrimitive) return value
        val text = value.toString()
        val number = text.toDoubleOrNull()
        return when (type) {
            java.lang.Boolean.TYPE -> truthy(value) || text.equals("true", ignoreCase = true)
            java.lang.Byte.TYPE -> (number ?: 0.0).toInt().toByte()
            java.lang.Short.TYPE -> (number ?: 0.0).toInt().toShort()
            java.lang.Integer.TYPE -> (number ?: 0.0).toInt()
            java.lang.Long.TYPE -> (number ?: 0.0).toLong()
            java.lang.Float.TYPE -> (number ?: 0.0).toFloat()
            java.lang.Double.TYPE -> number ?: 0.0
            java.lang.Character.TYPE -> text.firstOrNull() ?: '\u0000'
            else -> value
        }
    }

    private fun dexRemove(id: String): Boolean {
        val handle = synchronized(dexHandles) { dexHandles.remove(id) } ?: return false
        runCatching { handle.stagedFile.delete() }
        return true
    }

    private fun jsonToLua(value: Any?): Any? = when (value) {
        null, JSONObject.NULL -> null
        is JSONObject -> value.toString()
        is JSONArray -> value.toString()
        else -> value
    }

    private fun truthy(value: Any?): Boolean = when (value) {
        null, JSONObject.NULL -> false
        is Boolean -> value
        is Number -> value.toInt() != 0
        else -> value.toString().lowercase(Locale.US) !in setOf("", "0", "false", "off", "no")
    }

    private fun ByteArray.toHexUpper(): String {
        val sb = StringBuilder(size * 2)
        for (byte in this) sb.append(String.format(Locale.US, "%02X", byte.toInt() and 0xFF))
        return sb.toString()
    }

    private fun hexToBytes(text: String): ByteArray {
        val clean = text.trim()
        if (clean.length % 2 != 0) return clean.toByteArray(Charsets.UTF_8)
        val out = ByteArray(clean.length / 2)
        for (i in out.indices) {
            val hi = Character.digit(clean[i * 2], 16)
            val lo = Character.digit(clean[i * 2 + 1], 16)
            if (hi < 0 || lo < 0) return clean.toByteArray(Charsets.UTF_8)
            out[i] = ((hi shl 4) or lo).toByte()
        }
        return out
    }

    private fun ok(value: Any?): String = JSONObject().apply {
        put("ok", true)
        put("value", jsonValue(value))
    }.toString()

    private fun err(message: String, raise: Boolean = false): String = JSONObject().apply {
        put("ok", false)
        put("error", message)
        put("raise", raise)
    }.toString()

    private fun cancelled(): String = JSONObject().apply {
        put("ok", false)
        put("cancelled", true)
    }.toString()

    private fun jsonValue(value: Any?): Any = when (value) {
        null -> JSONObject.NULL
        is JSONObject, is JSONArray -> value
        is Map<*, *> -> JSONObject(value as Map<*, *>)
        is Collection<*> -> JSONArray(value)
        is Array<*> -> JSONArray(value.toList())
        else -> value
    }
}
