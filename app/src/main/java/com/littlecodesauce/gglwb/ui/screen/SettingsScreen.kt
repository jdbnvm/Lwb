package com.littlecodesauce.gglwb.ui.screen

import androidx.activity.compose.LocalActivityResultRegistryOwner
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.BugReport
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material.icons.rounded.Code
import androidx.compose.material.icons.rounded.DeleteSweep
import androidx.compose.material.icons.rounded.FilterAlt
import androidx.compose.material.icons.rounded.Image
import androidx.compose.material.icons.rounded.Language
import androidx.compose.material.icons.rounded.Layers
import androidx.compose.material.icons.rounded.Memory
import androidx.compose.material.icons.rounded.Palette
import androidx.compose.material.icons.rounded.Security
import androidx.compose.material.icons.rounded.Speed
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Sheet
import com.littlecodesauce.gglwb.core.Ui
import com.littlecodesauce.gglwb.core.WorkMode
import com.littlecodesauce.gglwb.model.BpMode
import com.littlecodesauce.gglwb.ui.components.GgConfirmDialog
import com.littlecodesauce.gglwb.ui.components.GgDivider
import com.littlecodesauce.gglwb.ui.components.GgSectionTitle
import com.littlecodesauce.gglwb.ui.components.GgSettingNavRow
import com.littlecodesauce.gglwb.ui.components.GgSettingSliderRow
import com.littlecodesauce.gglwb.ui.components.GgSettingSwitchRow
import com.littlecodesauce.gglwb.ui.components.GgSurfaceCard
import com.littlecodesauce.gglwb.ui.components.TargetProcessIcon
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.ui.components.rememberPersistentLazyListState
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import kotlin.math.roundToInt

/**
 * 悬浮窗内部的设置页：
 * 1. 通用设置（背景透明度、工作模式、页面屏幕占比、工具栏顺序与增删、外观与字体缩放、语言）
 * 2. 内存设置（进程选择、内存区域、自动暂停游戏、冻结间隔、搜索结果过滤器、数值显示格式、变速倍率设置）
 * 3. 操作与诊断（清除输入历史、运行日志、终止此进程、退出）
 */
@Composable
fun SettingsScreen(ui: Ui, embedded: Boolean = false) {
    val autopause = (ui.settings["autopause"] ?: "0") == "1"
    val rawFreeze = ui.settings["freeze_interval"]?.toLongOrNull() ?: 33L
    val freezeIntervalMs = (if (rawFreeze > 1000L) rawFreeze / 1000L else rawFreeze).coerceIn(5L, 500L)
    val liveRefreshIntervalMs = (ui.settings["live_refresh_interval"]?.toLongOrNull() ?: 900L).coerceIn(250L, 5000L)
    val hasActivityResultOwner = LocalActivityResultRegistryOwner.current != null
    val searchBackgroundPicker = if (hasActivityResultOwner) {
        rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
            uri?.let(Session::importSearchBackgroundFromUri)
        }
    } else null

    val bgOpacityPct = (ui.metrics.bgOpacity * 100f).roundToInt().coerceIn(25, 100)
    val panelScalePct = (ui.metrics.panelScale * 100f).roundToInt().coerceIn(40, 100)

    var confirmKillProcess by remember { mutableStateOf(false) }
    var confirmExitApp by remember { mutableStateOf(false) }
    val listState = rememberPersistentLazyListState(if (embedded) "home_settings_list" else "settings_list")

    Box(Modifier.fillMaxSize()) {
        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            state = listState,
            contentPadding = PaddingValues(
                start = GgSpacing.MdPlus,
                end = GgSpacing.MdPlus,
                top = GgSpacing.Sm,
                bottom = 100.dp
            ),
            verticalArrangement = Arrangement.spacedBy(GgSpacing.Md)
        ) {
            // 1. 通用设置
            item("general_section") { GgSectionTitle("通用设置") }
            item("general_card") {
                GgSurfaceCard(respectBgOpacity = true) {
                    GgSettingSliderRow(
                        title = "背景透明度",
                        value = bgOpacityPct.toFloat(),
                        range = 25f..100f,
                        display = "$bgOpacityPct%"
                    ) { pct ->
                        val ratio = (pct.roundToInt().coerceIn(25, 100)) / 100f
                        Session.setSetting("bg_opacity", String.format(java.util.Locale.US, "%.2f", ratio))
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Security,
                        title = "工作模式 / 兼容模式",
                        subtitle = when (ui.workMode) {
                            WorkMode.ROOT -> if (ui.hasRootPermission) {
                                "Root 模式 · 已授权，点击切换兼容模式"
                            } else {
                                "Root 模式 · 未授权，点击切换兼容模式"
                            }
                            WorkMode.NO_ROOT -> "兼容模式 · 免 Root/虚拟空间，点击切换 Root"
                        }
                    ) {
                        Session.setWorkMode(if (ui.workMode == WorkMode.ROOT) WorkMode.NO_ROOT else WorkMode.ROOT)
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Memory,
                        title = "Root 精确搜索后端",
                        subtitle = "${Session.rootSearchBackendName()} · 无驱动时使用，点击切换"
                    ) {
                        Session.cycleRootSearchBackend()
                    }

                    GgDivider()

                    val hideLevel = (ui.settings["game_hide_level"]?.toIntOrNull() ?: 0).coerceIn(0, 3)
                    GgSettingNavRow(
                        icon = Icons.Rounded.Security,
                        title = "对游戏隐藏 · ${if (hideLevel == 0) "关闭" else "${hideLevel} 档"}",
                        subtitle = when (hideLevel) {
                            0 -> "关闭进程与路径隐藏，点击切换"
                            1 -> "Root 守护进程使用通用名称，降低进程列表特征"
                            2 -> "通用内核线程名，并隐藏命令行和调试入口"
                            else -> "再移除临时执行路径；不影响悬浮窗，不保证绕过所有反作弊"
                        }
                    ) {
                        Session.setSetting("game_hide_level", ((hideLevel + 1) % 4).toString())
                    }

                    GgDivider()

                    GgSettingSliderRow(
                        title = "页面屏幕占比",
                        value = panelScalePct.toFloat(),
                        range = 40f..100f,
                        display = "$panelScalePct%"
                    ) { pct ->
                        val ratio = (pct.roundToInt().coerceIn(40, 100)) / 100f
                        Session.setSetting("panel_scale", String.format(java.util.Locale.US, "%.2f", ratio))
                    }

                    GgDivider()

                    val ballSizeDp = (ui.settings["icons_size"]?.toIntOrNull() ?: 48).coerceIn(28, 84)
                    GgSettingSliderRow(
                        title = "悬浮球大小",
                        value = ballSizeDp.toFloat(),
                        range = 28f..84f,
                        display = "${ballSizeDp}dp"
                    ) { size ->
                        Session.setSetting("icons_size", size.roundToInt().coerceIn(28, 84).toString())
                    }

                    GgDivider()

                    val historyLimitValue = (ui.settings["history_limit"]?.toIntOrNull() ?: 500).coerceIn(0, 2000)
                    GgSettingSliderRow(
                        title = "搜索历史保留条数",
                        value = historyLimitValue.toFloat(),
                        range = 0f..2000f,
                        display = if (historyLimitValue == 0) "不记录" else "$historyLimitValue 条"
                    ) { limit ->
                        Session.setSetting("history_limit", limit.roundToInt().coerceIn(0, 2000).toString())
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Layers,
                        title = "工具栏顺序与增删",
                        subtitle = "调整搜索 / 保存 / 内存 / 调试页工具栏图标"
                    ) {
                        Session.openSheet(Sheet.TOOLBAR_ORDER)
                    }

                    GgDivider()

                    GgSettingSwitchRow(
                        title = "毛玻璃效果",
                        subtitle = if (ui.metrics.glassEnabled) "已开启 · 模糊强度 ${ui.metrics.glassBlur}dp" else "已关闭",
                        checked = ui.metrics.glassEnabled,
                        onCheckedChange = { next ->
                            Session.setSetting("glass_enabled", if (next) "1" else "0")
                        }
                    )

                    GgDivider()

                    val fontSub = ui.customFontName.ifBlank { tr("系统默认") }
                    GgSettingNavRow(
                        icon = Icons.Rounded.Palette,
                        title = "外观与主题",
                        subtitle = "当前主题：${tr(ui.preset.label)} · ${tr(ui.darkMode.label)} · $fontSub"
                    ) {
                        Session.openSheet(Sheet.APPEARANCE)
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Image,
                        title = "搜索窗口背景图片",
                        subtitle = if (ui.settings["search_background_path"].isNullOrBlank()) {
                            "从相册导入图片，仅用于悬浮窗搜索值页面"
                        } else "已设置自定义图片，点击更换"
                    ) {
                        if (hasActivityResultOwner) {
                            searchBackgroundPicker?.launch(arrayOf("image/*"))
                        } else {
                            Session.openFileBrowser(
                                initialPath = "/sdcard/Download",
                                selectDirectory = false,
                                returnSheet = Sheet.NONE,
                                target = com.littlecodesauce.gglwb.core.FileBrowserTarget.SEARCH_BACKGROUND
                            )
                        }
                    }
                    if (!ui.settings["search_background_path"].isNullOrBlank()) {
                        GgDivider()
                        GgSettingNavRow(
                            icon = Icons.Rounded.DeleteSweep,
                            title = "清除搜索窗口背景",
                            subtitle = "恢复默认主题背景"
                        ) { Session.clearSearchBackground() }
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Language,
                        title = "语言",
                        subtitle = when (ui.settings["language"]) {
                            "1", "2" -> "English"
                            else -> "简体中文"
                        }
                    ) {
                        Session.openSheet(Sheet.LANGUAGE)
                    }

                }
            }

            // 2. 内存设置
            item("memory_section") { GgSectionTitle("内存设置") }
            item("memory_card") {
                GgSurfaceCard(respectBgOpacity = true) {
                    GgSettingNavRow(
                        icon = Icons.Rounded.Memory,
                        title = "进程选择",
                        subtitle = ui.target?.let { "[${it.pid}] ${it.label} · ${if (it.x64) "x64" else "x86"}" } ?: "未选择进程，点击选择",
                        leadingContent = if (ui.target != null) {
                            {
                                TargetProcessIcon(
                                    process = ui.target,
                                    size = 38.dp,
                                    shape = GgShapes.Md,
                                    showActiveBorder = true
                                )
                            }
                        } else null
                    ) {
                        Session.openSheet(Sheet.PROCESS)
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Layers,
                        title = "内存区域",
                        subtitle = ui.selectedRegions.joinToString(", ").ifEmpty { "未选择" }
                    ) {
                        Session.openSheet(Sheet.REGION)
                    }

                    GgDivider()

                    GgSettingSwitchRow(
                        title = "自动暂停游戏",
                        checked = autopause,
                        onCheckedChange = { checked ->
                            val next = if (checked) "1" else "0"
                            Session.setSetting("autopause", next)
                            Session.toast(if (next == "1") "已开启自动暂停游戏" else "已关闭自动暂停游戏")
                        }
                    )

                    GgDivider()

                    GgSettingSliderRow(
                        title = "冻结间隔",
                        value = freezeIntervalMs.toFloat(),
                        range = 5f..500f,
                        display = "$freezeIntervalMs ms"
                    ) {
                        Session.setSetting("freeze_interval", it.roundToInt().coerceIn(5, 500).toString())
                    }

                    GgDivider()

                    GgSettingSliderRow(
                        title = "实时内存刷新间隔",
                        value = liveRefreshIntervalMs.toFloat(),
                        range = 250f..5000f,
                        display = "$liveRefreshIntervalMs ms"
                    ) {
                        Session.setSetting("live_refresh_interval", it.roundToInt().coerceIn(250, 5000).toString())
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.FilterAlt,
                        title = "搜索结果过滤器",
                        subtitle = "最大显示 ${ui.filter.maxShow} 条 · 地址/数值/类型筛选"
                    ) {
                        Session.openSheet(Sheet.FILTER)
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Speed,
                        title = "变速倍率设置",
                        subtitle = "当前：${ui.speedText}"
                    ) {
                        Session.openSheet(Sheet.SPEED)
                    }

                    GgDivider()

                    val bpBackend = Session.breakpointBackendMode(ui)
                    GgSettingNavRow(
                        icon = Icons.Rounded.BugReport,
                        title = "断点调试后端",
                        subtitle = if (bpBackend == BpMode.PERF) {
                            "Perf 硬件断点 · 点击切换为 Ptrace"
                        } else {
                            "Ptrace 断点 · 点击切换为 Perf"
                        }
                    ) {
                        val next = if (bpBackend == BpMode.PERF) BpMode.PTRACE else BpMode.PERF
                        Session.setBreakpointBackendMode(next)
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Memory,
                        title = if (ui.kernelSearchEnabled) "内核搜索 · 已启用" else "内核搜索 · 普通模式",
                        subtitle = "点击探测并切换 GGLwbMem；无驱动或不支持时自动回退普通搜索"
                    ) {
                        Session.toggleKernelSearch()
                    }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Memory,
                        title = "内存区间导出",
                        subtitle = "将指定地址范围保存为 BIN，便于备份和离线分析"
                    ) { Session.openSheet(Sheet.DUMP) }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Layers,
                        title = "内存块复制",
                        subtitle = "在目标进程内按地址和长度复制内存"
                    ) { Session.openSheet(Sheet.COPY_MEMORY) }

                    GgDivider()

                    GgSettingNavRow(
                        icon = Icons.Rounded.Memory,
                        title = "内存页分配",
                        subtitle = "在目标进程分配可读写的匿名内存页"
                    ) { Session.openSheet(Sheet.ALLOCATE) }
                }
            }

            // 3. 操作与诊断
            item("asm_write_card") {
                GgSurfaceCard(respectBgOpacity = true) {
                    GgSettingNavRow(
                        icon = Icons.Rounded.Code,
                        title = "写入汇编",
                        subtitle = "汇编引擎保留在设置中，可从当前选中地址写入指令"
                    ) {
                        Session.openSheet(Sheet.WRITE_ASM)
                    }
                }
            }
            item("op_card") {
                GgSurfaceCard(respectBgOpacity = true) {
                    GgSettingNavRow(
                        icon = Icons.Rounded.DeleteSweep,
                        title = "清除输入历史",
                        subtitle = "当前共有 ${ui.history.size} 条输入记录"
                    ) {
                        Session.clearHistory()
                    }
                    GgDivider()
                    GgSettingNavRow(
                        icon = Icons.Rounded.BugReport,
                        title = "运行日志",
                        subtitle = "查看引擎与附加记录"
                    ) {
                        Session.openSheet(Sheet.LOG)
                    }
                    GgDivider()
                    GgSettingNavRow(
                        icon = Icons.Rounded.Close,
                        title = "终止此进程",
                        subtitle = ui.target?.let { "终止当前选中的进程 [${it.pid}] ${it.label}" } ?: "当前未附加目标进程"
                    ) {
                        if (ui.target == null) {
                            Session.toast("当前未附加目标进程")
                        } else {
                            confirmKillProcess = true
                        }
                    }
                    GgDivider()
                    GgSettingNavRow(
                        icon = Icons.Rounded.Close,
                        title = "退出",
                        subtitle = "关闭悬浮窗并完全退出修改器"
                    ) {
                        confirmExitApp = true
                    }
                }
            }
        }

        // 二次确认弹窗：终止此进程 / 退出软件
        val showConfirm = confirmKillProcess || confirmExitApp
        val isKill = confirmKillProcess
        val target = ui.target
        val titleText = if (isKill) "确认终止进程" else "确认退出"
        val bodyText = if (isKill) {
            if (target != null) {
                "确定要强制终止目标进程 [${target.pid}] ${target.label} 吗？进程未保存的数据可能会丢失。"
            } else {
                "当前未选择目标进程。"
            }
        } else {
            "确定要关闭悬浮窗并完全退出 GGLwb 吗？"
        }
        val confirmBtnLabel = if (isKill) "确认终止" else "确认退出"

        GgConfirmDialog(
            visible = showConfirm,
            title = titleText,
            body = bodyText,
            confirmLabel = confirmBtnLabel,
            onDismiss = {
                confirmKillProcess = false
                confirmExitApp = false
            },
            onConfirm = {
                val doKill = confirmKillProcess
                confirmKillProcess = false
                confirmExitApp = false
                if (doKill) {
                    Session.terminateTargetProcess()
                } else {
                    Session.exitApp()
                }
            }
        )
    }
}
