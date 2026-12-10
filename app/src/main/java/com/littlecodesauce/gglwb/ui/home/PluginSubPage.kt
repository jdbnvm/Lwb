package com.littlecodesauce.gglwb.ui.home

import android.content.Context
import android.net.Uri
import android.provider.OpenableColumns
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.DeleteOutline
import androidx.compose.material.icons.rounded.Extension
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.data.AppLog
import com.littlecodesauce.gglwb.lua.LuaPluginBridge
import com.littlecodesauce.gglwb.lua.LuaScriptEngine
import com.littlecodesauce.gglwb.lua.PluginPackageImporter
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgDivider
import com.littlecodesauce.gglwb.ui.components.GgSettingNavRow
import com.littlecodesauce.gglwb.ui.components.GgSurfaceCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.ggPageBackdrop
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgIconSize
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose
import java.io.File
import kotlinx.coroutines.delay

private const val PLUGIN_TAG = "PluginCenter"

/** 从 SAF Uri 里取出真实文件名（取不到时退回 Uri 末段）。 */
private fun displayNameOf(context: Context, uri: Uri): String {
    runCatching {
        context.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
            ?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val index = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (index >= 0) {
                        val name = cursor.getString(index)
                        if (!name.isNullOrBlank()) return name
                    }
                }
            }
    }
    return uri.lastPathSegment?.substringAfterLast('/') ?: "plugin"
}

/** 把用户选中的文件拷进应用私有插件目录，返回落地文件。 */
private fun importUriTo(context: Context, uri: Uri, dir: File, fallbackExt: String): File? {
    val rawName = displayNameOf(context, uri)
    val safeName = rawName
        .substringAfterLast('/')
        .replace(Regex("[^A-Za-z0-9._\\-\\u4e00-\\u9fa5]"), "_")
        .ifBlank { "plugin$fallbackExt" }
    val fileName = if (safeName.endsWith(fallbackExt, ignoreCase = true)) safeName else safeName + fallbackExt
    val dest = File(dir, fileName)
    return runCatching {
        if (dest.exists()) dest.delete()
        context.contentResolver.openInputStream(uri)?.use { input ->
            dest.outputStream().use { output -> input.copyTo(output) }
        }
        dest
    }.onFailure { AppLog.e(PLUGIN_TAG, "导入插件失败: $rawName", it) }.getOrNull()
}

/**
 * 扩展插件页：导入 Lua、原生 .so 或 .xplg/.zip 插件包，并可直接运行。
 * 插件包支持纯 Lua，以及 manifest.json + Lua + root/<abi> 目录下的 .so。
 */
@Composable
internal fun HomePluginSubPage(onBack: () -> Unit) {
    val context = LocalContext.current
    var revision by remember { mutableIntStateOf(0) }
    var runningCount by remember { mutableIntStateOf(LuaScriptEngine.runningSessionCount()) }

    LaunchedEffect(Unit) {
        while (true) {
            runningCount = LuaScriptEngine.runningSessionCount()
            delay(1000)
        }
    }

    val luaPicker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            val file = importUriTo(context, uri, LuaPluginBridge.luaPluginDir(context), ".lua")
            if (file != null) {
                AppLog.i(PLUGIN_TAG, "已导入 Lua 插件: ${file.name}")
                Session.toast("已导入 Lua 插件：${file.nameWithoutExtension}")
                revision++
            } else {
                Session.toast("导入失败，无法读取该文件")
            }
        }
    }
    val soPicker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            val staged = LuaPluginBridge.nativePluginDir(context)
            val file = importUriTo(context, uri, staged, ".so")
            if (file != null) {
                val module = file.name.removePrefix("libggp_").removeSuffix(".so")
                val result = LuaPluginBridge.prepareNativePlugin(context, module, file.absolutePath)
                result.onSuccess { path ->
                    AppLog.i(PLUGIN_TAG, "已接入原生插件: $module -> $path")
                    Session.toast("已导入原生插件：$module")
                    revision++
                }.onFailure {
                    AppLog.e(PLUGIN_TAG, "原生插件校验失败", it)
                    Session.toast("原生插件无效：${it.message ?: "未知错误"}")
                }
            } else {
                Session.toast("导入失败，无法读取该文件")
            }
        }
    }

    val pkgPicker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            val tmpDir = File(context.cacheDir, "xplg_pick")
            if (!tmpDir.exists()) tmpDir.mkdirs()
            val zip = importUriTo(context, uri, tmpDir, ".xplg")
            if (zip == null) {
                Session.toast("导入失败，无法读取该插件包")
            } else {
                PluginPackageImporter.importPackage(context, zip).onSuccess { pkg ->
                    Session.toast("插件包已安装：${pkg.name} v${pkg.version}")
                    revision++
                }.onFailure {
                    Session.toast("插件包无效：${it.message ?: "未知错误"}")
                }
                runCatching { zip.delete() }
            }
        }
    }

    val luaModules = remember(revision) { LuaPluginBridge.listInstalledLuaModules(context) }
    val nativeFiles = remember(revision) {
        LuaPluginBridge.nativePluginDir(context).listFiles()
            ?.filter { it.isFile && it.name.endsWith(".so") }
            ?: emptyList()
    }
    val packages = remember(revision) { PluginPackageImporter.listPackages(context) }
    val total = luaModules.size + nativeFiles.size + packages.size

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
            .navigationBarsPadding()
    ) {
        HomeSubPageTopBar(
            title = "扩展插件",
            onBack = onBack,
            trailing = {
                Row(horizontalArrangement = Arrangement.spacedBy(GgSpacing.Xs), verticalAlignment = Alignment.CenterVertically) {
                    GgBadge(
                        text = "$total 个" + if (runningCount > 0) " · 运行中 $runningCount" else "",
                        textColor = Rose.Primary,
                        shape = GgShapes.Xs,
                        fontSize = 10.5f,
                        fontWeight = FontWeight.SemiBold,
                        horizontalPadding = 7.dp,
                        verticalPadding = GgSpacing.Xxs
                    )
                    Icon(
                        imageVector = Icons.Rounded.Refresh,
                        contentDescription = tr("刷新"),
                        tint = Rose.TextSecond,
                        modifier = Modifier
                            .padding(end = 8.dp)
                            .width(GgIconSize.Xl)
                            .height(GgIconSize.Xl)
                            .clickable(onClick = { revision++ })
                    )
                }
            }
        )

        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            item("plugin_intro") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 18.dp, vertical = 14.dp)
                    ) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Icon(
                                imageVector = Icons.Rounded.Extension,
                                contentDescription = null,
                                tint = Rose.Primary,
                                modifier = Modifier.width(GgIconSize.Xl).height(GgIconSize.Xl)
                            )
                            Spacer(Modifier.width(8.dp))
                            Text(
                                text = tr("自行导入插件"),
                                color = Rose.Text,
                                fontSize = fsp(15f),
                                fontWeight = FontWeight.Medium
                            )
                        }
                        Spacer(Modifier.height(4.dp))
                        Text(
                            text = tr("支持 .lua、.so、.xplg、.zip；纯 Lua zip 可直接安装，也支持 manifest.json 指定 Lua 入口并携带 root/<abi>/*.so；原生库按 ABI 校验暂存"),
                            color = Rose.TextSecond,
                            fontSize = fsp(12f),
                            lineHeight = fsp(16.5f)
                        )
                        Spacer(Modifier.height(10.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            RoseButton(
                                label = "导入 Lua 插件",
                                filled = true,
                                modifier = Modifier.weight(1f).height(38.dp)
                            ) {
                                runCatching { luaPicker.launch(arrayOf("*/*")) }
                                    .onFailure { Session.toast("无法打开文件选择器") }
                            }
                            RoseButton(
                                label = "导入 .so 插件",
                                modifier = Modifier.weight(1f).height(38.dp)
                            ) {
                                runCatching { soPicker.launch(arrayOf("*/*")) }
                                    .onFailure { Session.toast("无法打开文件选择器") }
                            }
                        }
                        Spacer(Modifier.height(8.dp))
                        RoseButton(
                            label = "导入插件包 (.xplg / .zip)",
                            modifier = Modifier.fillMaxWidth().height(38.dp)
                        ) {
                            runCatching { pkgPicker.launch(arrayOf("*/*")) }
                                .onFailure { Session.toast("无法打开文件选择器") }
                        }
                        Spacer(Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            RoseButton(
                                label = "一键运行全部 Lua",
                                filled = true,
                                enabled = luaModules.isNotEmpty(),
                                modifier = Modifier.weight(1f).height(38.dp)
                            ) {
                                var started = 0
                                luaModules.forEach { (_, file) ->
                                    val ok = runCatching {
                                        LuaScriptEngine.runScriptFile(file.absolutePath)
                                    }.getOrDefault(false)
                                    if (ok) started++
                                }
                                Session.toast(
                                    if (started > 0) "已启动 $started 个 Lua 插件"
                                    else "没有成功启动的插件，查看运行日志"
                                )
                                revision++
                            }
                            RoseButton(
                                label = "停止全部脚本",
                                enabled = runningCount > 0,
                                modifier = Modifier.weight(1f).height(38.dp)
                            ) {
                                LuaScriptEngine.stopAllScripts()
                                Session.toast("已停止全部 Lua 脚本")
                                revision++
                            }
                        }
                    }
                }
            }

            item("plugin_lua_title") {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(horizontal = GgSpacing.MdPlus, vertical = 2.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = tr("Lua 插件"),
                        color = Rose.Primary,
                        fontSize = fsp(13f),
                        fontWeight = FontWeight.Medium,
                        modifier = Modifier.weight(1f)
                    )
                    Text(
                        text = "${luaModules.size}",
                        color = Rose.TextDim,
                        fontSize = fsp(11f)
                    )
                }
            }

            if (luaModules.isEmpty()) {
                item("plugin_lua_empty") {
                    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                        Text(
                            text = tr("暂无 Lua 插件，点上方按钮导入 .lua 脚本"),
                            color = Rose.TextDim,
                            fontSize = fsp(12.5f),
                            modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 16.dp)
                        )
                    }
                }
            } else {
                items(luaModules, key = { "lua_${it.first}" }) { (name, file) ->
                    GgSurfaceCard(shape = GgShapes.Lg, borderWidth = GgBorder.Thin, contentPadding = PaddingValues(vertical = 2.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 8.dp, top = 8.dp, bottom = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(Modifier.weight(1f)) {
                                Text(
                                    text = name,
                                    color = Rose.Text,
                                    fontSize = fsp(14f),
                                    fontWeight = FontWeight.Medium,
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                                Spacer(Modifier.height(2.dp))
                                Text(
                                    text = file.name,
                                    color = Rose.TextDim,
                                    fontSize = fsp(10.5f),
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                            }
                            Icon(
                                imageVector = Icons.Rounded.PlayArrow,
                                contentDescription = tr("运行"),
                                tint = Rose.Green,
                                modifier = Modifier
                                    .width(34.dp)
                                    .height(34.dp)
                                    .clickable {
                                        val ok = runCatching { LuaScriptEngine.runScriptFile(file.absolutePath) }
                                            .getOrDefault(false)
                                        Session.toast(if (ok) "已启动插件：$name" else "插件启动失败，查看运行日志")
                                    }
                            )
                            Icon(
                                imageVector = Icons.Rounded.DeleteOutline,
                                contentDescription = tr("删除"),
                                tint = Rose.Red.copy(alpha = 0.85f),
                                modifier = Modifier
                                    .width(34.dp)
                                    .height(34.dp)
                                    .clickable {
                                        file.setWritable(true, false)
                                        if (file.delete()) {
                                            Session.toast("已删除插件：$name")
                                            revision++
                                        } else {
                                            Session.toast("删除失败")
                                        }
                                    }
                            )
                        }
                    }
                }
            }

            item("plugin_native_title") {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(horizontal = GgSpacing.MdPlus, vertical = 2.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = tr("原生 .so 插件"),
                        color = Rose.Primary,
                        fontSize = fsp(13f),
                        fontWeight = FontWeight.Medium,
                        modifier = Modifier.weight(1f)
                    )
                    Text(
                        text = "${nativeFiles.size}",
                        color = Rose.TextDim,
                        fontSize = fsp(11f)
                    )
                }
            }

            if (nativeFiles.isEmpty()) {
                item("plugin_native_empty") {
                    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                        Text(
                            text = tr("暂无原生插件，点上方按钮导入 .so 动态库"),
                            color = Rose.TextDim,
                            fontSize = fsp(12.5f),
                            modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 16.dp)
                        )
                    }
                }
            } else {
                items(nativeFiles, key = { "so_${it.name}" }) { file ->
                    val module = file.name.removePrefix("libggp_").removeSuffix(".so")
                    GgSurfaceCard(shape = GgShapes.Lg, borderWidth = GgBorder.Thin, contentPadding = PaddingValues(vertical = 2.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 8.dp, top = 8.dp, bottom = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(Modifier.weight(1f)) {
                                Text(
                                    text = module,
                                    color = Rose.Text,
                                    fontSize = fsp(14f),
                                    fontWeight = FontWeight.Medium,
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                                Spacer(Modifier.height(2.dp))
                                Text(
                                    text = file.name,
                                    color = Rose.TextDim,
                                    fontSize = fsp(10.5f),
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                            }
                            Icon(
                                imageVector = Icons.Rounded.PlayArrow,
                                contentDescription = tr("加载"),
                                tint = Rose.Green,
                                modifier = Modifier
                                    .width(34.dp)
                                    .height(34.dp)
                                    .clickable {
                                        val source = buildString {
                                            appendLine("local ok, mod = pcall(require, \"$module\")")
                                            appendLine("if not ok then")
                                            appendLine("  print(\"[GGLwb] 插件加载失败: \" .. tostring(mod))")
                                            appendLine("end")
                                        }
                                        val ok = runCatching {
                                            LuaScriptEngine.runScriptSource(source, "plugin_$module.lua")
                                        }.getOrDefault(false)
                                        Session.toast(if (ok) "已请求加载：$module" else "加载失败，查看运行日志")
                                    }
                            )
                            Icon(
                                imageVector = Icons.Rounded.DeleteOutline,
                                contentDescription = tr("删除"),
                                tint = Rose.Red.copy(alpha = 0.85f),
                                modifier = Modifier
                                    .width(34.dp)
                                    .height(34.dp)
                                    .clickable {
                                        file.setReadable(true, false)
                                        file.setWritable(true, false)
                                        if (file.delete()) {
                                            Session.toast("已删除插件：$module")
                                            revision++
                                        } else {
                                            Session.toast("删除失败")
                                        }
                                    }
                            )
                        }
                    }
                }
            }

            item("plugin_pkg_title") {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(horizontal = GgSpacing.MdPlus, vertical = 2.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = tr("插件包 (.xplg / .zip)"),
                        color = Rose.Primary,
                        fontSize = fsp(13f),
                        fontWeight = FontWeight.Medium,
                        modifier = Modifier.weight(1f)
                    )
                    Text(
                        text = "${packages.size}",
                        color = Rose.TextDim,
                        fontSize = fsp(11f)
                    )
                }
            }

            if (packages.isEmpty()) {
                item("plugin_pkg_empty") {
                    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                        Text(
                            text = tr("暂无插件包，可导入仅含一个 .lua 的纯 Lua zip，或带 manifest.json 的 Lua/.so 包（支持 root/<abi>/*.so）"),
                            color = Rose.TextDim,
                            fontSize = fsp(12.5f),
                            modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 16.dp)
                        )
                    }
                }
            } else {
                items(packages, key = { "pkg_${it.id}" }) { pkg ->
                    GgSurfaceCard(shape = GgShapes.Lg, borderWidth = GgBorder.Thin, contentPadding = PaddingValues(vertical = 2.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 8.dp, top = 8.dp, bottom = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(Modifier.weight(1f)) {
                                Row(verticalAlignment = Alignment.CenterVertically) {
                                    Text(
                                        text = pkg.name.ifBlank { pkg.id },
                                        color = Rose.Text,
                                        fontSize = fsp(14f),
                                        fontWeight = FontWeight.Medium,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                    Spacer(Modifier.width(6.dp))
                                    GgBadge(
                                        text = "v${pkg.version}",
                                        textColor = Rose.Green,
                                        shape = GgShapes.Xxs,
                                        fontSize = 9.5f,
                                        horizontalPadding = 5.dp,
                                        verticalPadding = 2.dp
                                    )
                                }
                                Spacer(Modifier.height(2.dp))
                                Text(
                                    text = buildString {
                                        append(pkg.id)
                                        append(" · ").append(pkg.abi)
                                        if (pkg.author.isNotBlank()) append(" · ").append(pkg.author)
                                    },
                                    color = Rose.TextDim,
                                    fontSize = fsp(10.5f),
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                            }
                            Icon(
                                imageVector = Icons.Rounded.PlayArrow,
                                contentDescription = tr("加载"),
                                tint = Rose.Green,
                                modifier = Modifier
                                    .width(34.dp)
                                    .height(34.dp)
                                    .clickable {
                                        val isLua = pkg.luaPath.isNotBlank()
                                        val ok = runCatching {
                                            if (isLua) {
                                                LuaScriptEngine.runScriptFile(pkg.luaPath)
                                            } else {
                                                val source = buildString {
                                                    appendLine("local ok, mod = pcall(require, \"${pkg.module}\")")
                                                    appendLine("if not ok then")
                                                    appendLine("  print(\"[GGLwb] 插件加载失败: \" .. tostring(mod))")
                                                    appendLine("end")
                                                }
                                                LuaScriptEngine.runScriptSource(source, "pkg_${pkg.module}.lua")
                                            }
                                        }.getOrDefault(false)
                                        val successText = if (isLua) "已启动插件" else "已请求加载"
                                        Session.toast(if (ok) "$successText：${pkg.name}" else "加载失败，查看运行日志")
                                    }
                            )
                            Icon(
                                imageVector = Icons.Rounded.DeleteOutline,
                                contentDescription = tr("删除"),
                                tint = Rose.Red.copy(alpha = 0.85f),
                                modifier = Modifier
                                    .width(34.dp)
                                    .height(34.dp)
                                    .clickable {
                                        if (PluginPackageImporter.removePackage(context, pkg)) {
                                            Session.toast("已卸载插件包：${pkg.name}")
                                            revision++
                                        } else {
                                            Session.toast("卸载失败")
                                        }
                                    }
                            )
                        }
                    }
                }
            }

            item("plugin_path") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingNavRow(
                        icon = Icons.Rounded.Extension,
                        title = "插件存放目录",
                        subtitle = LuaPluginBridge.luaPluginDir(context).absolutePath,
                        iconInBox = true,
                        badgeText = "Lua",
                        badgeColor = Rose.Primary,
                        respectBgOpacity = false
                    ) {
                        Session.toast("插件目录：${LuaPluginBridge.luaPluginDir(context).absolutePath}")
                    }
                    GgDivider()
                    GgSettingNavRow(
                        icon = Icons.Rounded.Extension,
                        title = "原生插件目录",
                        subtitle = LuaPluginBridge.nativePluginDir(context).absolutePath,
                        iconInBox = true,
                        badgeText = "SO",
                        badgeColor = Rose.Green,
                        respectBgOpacity = false
                    ) {
                        Session.toast("插件目录：${LuaPluginBridge.nativePluginDir(context).absolutePath}")
                    }
                }
            }
        }
    }
}

