package com.littlecodesauce.gglwb.ui.home

import android.os.Build
import androidx.activity.compose.BackHandler
import androidx.activity.compose.LocalActivityResultRegistryOwner
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.ui.zIndex
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.Bolt
import androidx.compose.material.icons.rounded.BugReport
import androidx.compose.material.icons.rounded.Check
import androidx.compose.material.icons.rounded.Code
import androidx.compose.material.icons.rounded.ContentCopy
import androidx.compose.material.icons.rounded.DeleteOutline
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material.icons.rounded.UploadFile
import androidx.compose.material.icons.rounded.Videocam
import androidx.compose.material.icons.rounded.FontDownload
import androidx.compose.material.icons.rounded.Home
import androidx.compose.material.icons.rounded.Dns
import androidx.compose.material.icons.rounded.DeleteSweep
import androidx.compose.material.icons.rounded.Apps
import androidx.compose.material.icons.rounded.Language
import androidx.compose.material.icons.rounded.KeyboardArrowRight
import androidx.compose.material.icons.rounded.Layers
import androidx.compose.material.icons.rounded.Extension
import androidx.compose.material.icons.rounded.MusicNote
import androidx.compose.material.icons.rounded.Memory
import androidx.compose.material.icons.rounded.Palette
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Stop
import androidx.compose.material.icons.rounded.Tune
import androidx.compose.material.icons.rounded.RestartAlt
import androidx.compose.material.icons.rounded.Wifi
import androidx.compose.material.icons.rounded.Settings
import androidx.compose.material.icons.rounded.WarningAmber
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import com.littlecodesauce.gglwb.core.FileBrowserTarget
import com.littlecodesauce.gglwb.core.HomeTab
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Sheet
import com.littlecodesauce.gglwb.core.Ui
import com.littlecodesauce.gglwb.model.BpMode
import com.littlecodesauce.gglwb.core.WorkMode
import com.littlecodesauce.gglwb.data.AppLog
import com.littlecodesauce.gglwb.engine.KernelDriverManager
import com.littlecodesauce.gglwb.engine.KernelDriverManager.DriverCandidate
import com.littlecodesauce.gglwb.engine.KernelDriverManager.RtPackage
import com.littlecodesauce.gglwb.mcp.McpHttpServer
import com.littlecodesauce.gglwb.service.MusicPlayerService
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgDivider
import com.littlecodesauce.gglwb.ui.components.GgIconActionButton
import com.littlecodesauce.gglwb.ui.components.GgSectionTitle
import com.littlecodesauce.gglwb.ui.components.GgSegmentTab
import com.littlecodesauce.gglwb.ui.components.GgSettingInfoRow
import com.littlecodesauce.gglwb.ui.components.GgSettingNavRow
import com.littlecodesauce.gglwb.ui.components.GgSettingSliderRow
import com.littlecodesauce.gglwb.ui.components.GgSettingSwitchRow
import com.littlecodesauce.gglwb.ui.components.GgSurfaceCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.TargetProcessIcon
import com.littlecodesauce.gglwb.ui.components.ggGlassSurface
import com.littlecodesauce.gglwb.ui.components.ggPageBackdrop
import com.littlecodesauce.gglwb.ui.components.clickableWithTooltip
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.monoStyle
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.music.MusicManagerCard
import com.littlecodesauce.gglwb.ui.theme.AppFontCache
import com.littlecodesauce.gglwb.ui.theme.DarkMode
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgControlHeight
import com.littlecodesauce.gglwb.ui.theme.GgIconSize
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Motion
import com.littlecodesauce.gglwb.ui.theme.Rose
import com.littlecodesauce.gglwb.ui.theme.ThemePreset
import kotlin.math.roundToInt

private enum class HomeSubPage {
    NONE,
    GENERAL,
    APPEARANCE,
    MCP,
    KERNEL,
    LOG,
    OPEN_SOURCE,
    PLUGINS,
    APPS
}

/**
 * 重构后的软件主页（Material 3 分组卡片 + 独立子页面导航 + 底部三页签：主页 / 扩展 / 设置）
 */
@Composable
fun HomeScreen(
    ui: Ui,
    onStartOverlay: () -> Unit,
    onStopOverlay: () -> Unit
) {
    var subPage by remember { mutableStateOf(HomeSubPage.NONE) }

    BackHandler(enabled = subPage != HomeSubPage.NONE && ui.sheet == Sheet.NONE && !ui.panelVisible) {
        subPage = HomeSubPage.NONE
    }

    BackHandler(enabled = subPage == HomeSubPage.NONE && ui.homeTab != HomeTab.HOME && ui.sheet == Sheet.NONE && !ui.panelVisible) {
        Session.selectHomeTab(HomeTab.HOME)
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
    ) {
        AnimatedContent(
            targetState = subPage,
            transitionSpec = {
                if (targetState != HomeSubPage.NONE) {
                    (slideInHorizontally(tween(210)) { it / 5 } + fadeIn(tween(180)))
                        .togetherWith(fadeOut(tween(120)))
                } else {
                    fadeIn(tween(170))
                        .togetherWith(slideOutHorizontally(tween(180)) { it / 5 } + fadeOut(tween(130)))
                }
            },
            label = "homeSubPageTransition",
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth()
        ) { page ->
            when (page) {
                HomeSubPage.NONE -> {
                    AnimatedContent(
                        targetState = ui.homeTab,
                        transitionSpec = {
                            fadeIn(tween(160)).togetherWith(fadeOut(tween(110)))
                        },
                        label = "homeTabContent",
                        modifier = Modifier.fillMaxSize()
                    ) { tab ->
                        when (tab) {
                            HomeTab.HOME -> HomeMainTab(
                                ui = ui,
                                onOpenKernelPage = { subPage = HomeSubPage.KERNEL }
                            )
                            HomeTab.SETTINGS -> HomeSettingsTab(
                                ui = ui,
                                onOpenSubPage = { subPage = it }
                            )
                        }
                    }
                }
                HomeSubPage.GENERAL -> HomeGeneralSubPage(
                    ui = ui,
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.APPEARANCE -> HomeAppearanceSubPage(
                    ui = ui,
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.MCP -> HomeMcpSubPage(
                    ui = ui,
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.KERNEL -> HomeKernelSubPage(
                    ui = ui,
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.LOG -> HomeLogSubPage(
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.OPEN_SOURCE -> HomeOpenSourceSubPage(
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.PLUGINS -> HomePluginSubPage(
                    onBack = { subPage = HomeSubPage.NONE }
                )
                HomeSubPage.APPS -> HomeAppsSubPage(
                    ui = ui,
                    onBack = { subPage = HomeSubPage.NONE }
                )
            }
        }

        if (subPage == HomeSubPage.NONE) {
            HomeBottomBar(
                ui = ui,
                onStartOverlay = onStartOverlay,
                onStopOverlay = onStopOverlay,
                onOpenSource = { subPage = HomeSubPage.OPEN_SOURCE },
                onOpenPlugins = { subPage = HomeSubPage.PLUGINS },
                onOpenApps = { subPage = HomeSubPage.APPS }
            )
        }
    }
}

@Composable
private fun HomeMainTab(
    ui: Ui,
    onOpenKernelPage: () -> Unit
) {
    val drivers = ui.kernelDrivers
    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .statusBarsPadding(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 10.dp, bottom = 100.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        item("kernel_hero") {
            HomeKernelHeroCard(ui = ui, onOpenKernelPage = onOpenKernelPage)
        }
        item("kernel_stats") { HomeKernelStatsRow(ui = ui) }
        item("kernel_driver_list") {
            HomeKernelDriverCard(
                ui = ui,
                drivers = drivers.take(4),
                totalCount = drivers.size,
                onOpenKernelPage = onOpenKernelPage
            )
        }
        item("about_card") { HomeAboutCard() }
    }
}

@Composable
private fun HomeKernelHeroCard(ui: Ui, onOpenKernelPage: () -> Unit) {
    val info = ui.kernelInfo
    val status = ui.kernelDriverStatus
    val busy = ui.kernelDriverBusy
    val loaded = status.loaded
    val accent = if (loaded) Rose.Green else Rose.Primary

    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 18.dp, vertical = 16.dp)
        ) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Box(
                    modifier = Modifier
                        .size(46.dp)
                        .clip(GgShapes.Lg)
                        .background(accent.copy(alpha = 0.14f)),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        imageVector = Icons.Rounded.Memory,
                        contentDescription = null,
                        tint = accent,
                        modifier = Modifier.size(24.dp)
                    )
                }
                Spacer(Modifier.width(12.dp))
                Column(Modifier.weight(1f)) {
                    Text(
                        text = "内核驱动中心",
                        color = Rose.Text,
                        fontSize = fsp(18f),
                        fontWeight = FontWeight.SemiBold
                    )
                    Spacer(Modifier.height(2.dp))
                    Text(
                        text = when {
                            busy -> ui.kernelDriverMessage.ifBlank { "正在处理…" }
                            loaded -> "GGLwbMem 已加载" + if (status.version.isNotBlank()) " · v${status.version}" else ""
                            ui.kernelDriverMessage.isNotBlank() && ui.kernelDriverMessage != status.message ->
                                ui.kernelDriverMessage
                            else -> {
                                val rt = ui.kernelRtPackages.firstOrNull { it.matched }
                                if (rt != null) "已匹配 ${rt.label} 内核包 · 可一键刷入"
                                else "未刷入内核驱动 · 自动回退普通 Root 后端"
                            }
                        },
                        color = when {
                            loaded -> Rose.Green
                            ui.kernelDriverMessage.contains("失败") || ui.kernelDriverMessage.contains("需要 Root") ->
                                Rose.Yellow
                            else -> Rose.TextSecond
                        },
                        fontSize = fsp(12f),
                        maxLines = 2,
                        overflow = TextOverflow.Ellipsis
                    )
                }
                GgBadge(
                    text = when {
                        busy -> "处理中"
                        loaded -> "已加载"
                        else -> "未刷入"
                    },
                    textColor = when {
                        busy -> Rose.Yellow
                        loaded -> Rose.Green
                        else -> Rose.TextDim
                    },
                    shape = GgShapes.Xs,
                    fontSize = 10.5f,
                    fontWeight = FontWeight.SemiBold,
                    horizontalPadding = 7.dp,
                    verticalPadding = GgSpacing.Xxs
                )
            }

            Spacer(Modifier.height(12.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                KernelInfoChip("机型", info.model.ifBlank { Build.MODEL.orEmpty() }, Modifier.weight(1f))
                KernelInfoChip("架构", info.arch.ifBlank { "arm64-v8a" }, Modifier.weight(1f))
            }
            Spacer(Modifier.height(8.dp))
            KernelInfoChip(
                "内核版本",
                info.kernelVersion.ifBlank { KernelDriverManager.kernelVersion() },
                Modifier.fillMaxWidth()
            )
            Spacer(Modifier.height(8.dp))
            KernelInfoChip(
                "驱动兼容",
                "Linux ${KernelDriverManager.SUPPORTED_KERNEL_RANGE}",
                Modifier.fillMaxWidth()
            )

            Spacer(Modifier.height(14.dp))
            RoseButton(
                label = when {
                    busy -> "正在刷入…"
                    loaded -> "重新刷入内核驱动"
                    else -> "一键刷入 · 自动适配本机内核"
                },
                filled = true,
                enabled = !busy,
                modifier = Modifier
                    .fillMaxWidth()
                    .height(44.dp)
            ) { Session.autoFlashKernelDriver() }
            Spacer(Modifier.height(8.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                RoseButton(
                    label = "检测 Root",
                    enabled = !busy,
                    modifier = Modifier
                        .weight(1f)
                        .height(36.dp)
                ) { Session.detectRootAndRefreshKernel() }
                RoseButton(
                    label = "驱动管理",
                    enabled = !busy,
                    modifier = Modifier
                        .weight(1f)
                        .height(36.dp)
                ) { onOpenKernelPage() }
            }
        }
    }
}

@Composable
private fun KernelInfoChip(label: String, value: String, modifier: Modifier = Modifier) {
    Row(
        modifier = modifier
            .clip(GgShapes.Md)
            .background(Rose.CardHigh.copy(alpha = 0.55f))
            .border(GgBorder.Hairline, Rose.Divider, GgShapes.Md)
            .padding(horizontal = 10.dp, vertical = 7.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Text(label, color = Rose.TextDim, fontSize = fsp(10f), maxLines = 1)
        Spacer(Modifier.width(6.dp))
        Text(
            value,
            color = Rose.TextSecond,
            fontSize = fsp(11f),
            maxLines = 1,
            overflow = TextOverflow.Ellipsis
        )
    }
}

@Composable
private fun HomeKernelStatsRow(ui: Ui) {
    val status = ui.kernelDriverStatus
    val asm = ui.asmPack
    val cells = listOf(
        Triple("内核", ui.kernelInfo.kernelVersion.substringBefore('-').ifBlank { "未知" }, Rose.Primary),
        Triple(
            "Root",
            if (ui.kernelInfo.hasRoot) "已授权" else "未授权",
            if (ui.kernelInfo.hasRoot) Rose.Green else Rose.TextDim
        ),
        Triple(
            "驱动",
            if (status.loaded) "已加载" else "未加载",
            if (status.loaded) Rose.Green else Rose.TextDim
        ),
        Triple(
            "汇编",
            if (asm.fullyReady) (if (asm.builtin) "内置" else "就绪") else "未就绪",
            if (asm.fullyReady) Rose.Green else Rose.TextDim
        )
    )
    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        cells.forEach { (title, value, color) ->
            Column(
                modifier = Modifier
                    .weight(1f)
                    .clip(GgShapes.Lg)
                    .background(Rose.Card.copy(alpha = 0.72f))
                    .border(GgBorder.Hairline, Rose.Divider, GgShapes.Lg)
                    .padding(horizontal = 6.dp, vertical = 10.dp),
                horizontalAlignment = Alignment.CenterHorizontally
            ) {
                Text(
                    text = value,
                    color = color,
                    fontSize = fsp(13f),
                    fontWeight = FontWeight.SemiBold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Spacer(Modifier.height(2.dp))
                Text(text = title, color = Rose.TextDim, fontSize = fsp(10f), maxLines = 1)
            }
        }
    }
}

@Composable
private fun HomeKernelDriverCard(
    ui: Ui,
    drivers: List<DriverCandidate>,
    totalCount: Int,
    onOpenKernelPage: () -> Unit
) {
    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 18.dp, vertical = 14.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Icon(
                imageVector = Icons.Rounded.Dns,
                contentDescription = null,
                tint = Rose.Primary,
                modifier = Modifier.size(GgIconSize.Xl)
            )
            Spacer(Modifier.width(12.dp))
            Column(Modifier.weight(1f)) {
                Text(
                    text = "可用内核驱动",
                    color = Rose.Text,
                    fontSize = fsp(15f),
                    fontWeight = FontWeight.Medium
                )
                Spacer(Modifier.height(2.dp))
                Text(
                    text = "按本机内核自动匹配排序 · 共 $totalCount 个",
                    color = Rose.TextSecond,
                    fontSize = fsp(11.5f)
                )
            }
            GgBadge(
                text = "自动适配",
                textColor = Rose.Primary,
                shape = GgShapes.Xs,
                fontSize = 10.5f
            )
        }
        GgDivider()

        if (drivers.isEmpty()) {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 18.dp, vertical = 18.dp)
            ) {
                Text("未发现 .ko 驱动文件", color = Rose.TextSecond, fontSize = fsp(13f))
                Spacer(Modifier.height(4.dp))
                Text(
                    "导入与本机内核匹配的驱动后，即可一键刷入；也可直接点击上方按钮尝试内置驱动。",
                    color = Rose.TextDim,
                    fontSize = fsp(11.5f)
                )
            }
        } else {
            drivers.forEachIndexed { index, candidate ->
                if (index > 0) GgDivider()
                HomeKernelDriverRow(ui = ui, candidate = candidate)
            }
        }

        GgDivider()
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 14.dp, vertical = 10.dp),
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            RoseButton(
                label = "管理 / 导入驱动",
                modifier = Modifier
                    .weight(1f)
                    .height(36.dp)
            ) { onOpenKernelPage() }
            RoseButton(
                label = if (ui.kernelDriverStatus.loaded) "卸载驱动" else "重新检测",
                modifier = Modifier
                    .weight(1f)
                    .height(36.dp)
            ) {
                if (ui.kernelDriverStatus.loaded) {
                    Session.unloadKernelDriver()
                } else {
                    Session.refreshKernelCenter(probe = true)
                }
            }
        }
    }
}

@Composable
private fun HomeKernelDriverRow(ui: Ui, candidate: DriverCandidate) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 11.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(34.dp)
                .clip(GgShapes.Sm)
                .background(Rose.PrimarySoft),
            contentAlignment = Alignment.Center
        ) {
            Text(
                text = "KO",
                color = Rose.Primary,
                fontSize = fsp(10.5f),
                fontWeight = FontWeight.Bold
            )
        }
        Spacer(Modifier.width(10.dp))
        Column(Modifier.weight(1f)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    text = candidate.name,
                    color = Rose.Text,
                    fontSize = fsp(13.5f),
                    fontWeight = FontWeight.Medium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                if (candidate.builtin) {
                    Spacer(Modifier.width(6.dp))
                    GgBadge(
                        text = "内置",
                        textColor = Rose.Primary,
                        shape = GgShapes.Xs,
                        fontSize = 9.5f,
                        horizontalPadding = 5.dp,
                        verticalPadding = 2.dp
                    )
                }
                if (candidate.matched) {
                    Spacer(Modifier.width(4.dp))
                    GgBadge(
                        text = "匹配",
                        textColor = Rose.Green,
                        shape = GgShapes.Xs,
                        fontSize = 9.5f,
                        horizontalPadding = 5.dp,
                        verticalPadding = 2.dp
                    )
                }
            }
            Spacer(Modifier.height(2.dp))
            Text(
                text = buildString {
                    append(candidate.source)
                    append(" · ").append(candidate.sizeText)
                    if (candidate.kernelHint.isNotBlank()) append(" · 内核 ").append(candidate.kernelHint)
                },
                color = Rose.TextDim,
                fontSize = fsp(10.5f),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
        }
        Spacer(Modifier.width(8.dp))
        RoseButton(
            label = if (ui.kernelDriverBusy) "…" else "刷入",
            filled = true,
            enabled = !ui.kernelDriverBusy,
            modifier = Modifier
                .width(64.dp)
                .height(32.dp)
        ) { Session.flashKernelDriver(candidate.path) }
    }
}

@Composable
private fun HomeRtPackageRow(ui: Ui, pkg: RtPackage) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 11.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(34.dp)
                .clip(GgShapes.Sm)
                .background(if (pkg.matched) Rose.Green.copy(alpha = 0.14f) else Rose.PrimarySoft),
            contentAlignment = Alignment.Center
        ) {
            Text(
                text = "RT",
                color = if (pkg.matched) Rose.Green else Rose.Primary,
                fontSize = fsp(10.5f),
                fontWeight = FontWeight.Bold
            )
        }
        Spacer(Modifier.width(10.dp))
        Column(Modifier.weight(1f)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    text = pkg.label,
                    color = Rose.Text,
                    fontSize = fsp(13.5f),
                    fontWeight = FontWeight.Medium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                if (pkg.matched) {
                    Spacer(Modifier.width(6.dp))
                    GgBadge(
                        text = "适配本机",
                        textColor = Rose.Green,
                        shape = GgShapes.Xs,
                        fontSize = 9.5f,
                        horizontalPadding = 5.dp,
                        verticalPadding = 2.dp
                    )
                }
            }
            Spacer(Modifier.height(2.dp))
            Text(
                text = "${pkg.vendorLabel} · 内核 ${pkg.series} · ${pkg.sizeText}",
                color = Rose.TextDim,
                fontSize = fsp(10.5f),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
        }
        Spacer(Modifier.width(8.dp))
        RoseButton(
            label = if (ui.kernelDriverBusy) "…" else "刷入",
            filled = pkg.matched,
            enabled = !ui.kernelDriverBusy,
            modifier = Modifier
                .width(64.dp)
                .height(32.dp)
        ) { Session.installRtKernelDriver(pkg.file) }
    }
}

@Composable
private fun HomeAboutCard() {
    var showAbout by remember { mutableStateOf(false) }
    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
        GgSettingNavRow(
            icon = Icons.Rounded.Code,
            title = "ggLwb 修改器",
            subtitle = "作者QQ：3667581 · 点击查看关于",
            iconInBox = true,
            badgeText = "关于",
            badgeColor = Rose.Primary,
            respectBgOpacity = false
        ) {
            showAbout = true
        }
    }
    if (showAbout) AboutDialog(onClose = { showAbout = false })
}

@Composable
private fun AboutDialog(onClose: () -> Unit) {
    Dialog(onDismissRequest = onClose) {
        GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(max = 560.dp)
                    .verticalScroll(rememberScrollState())
                    .padding(horizontal = 22.dp, vertical = 22.dp),
                horizontalAlignment = Alignment.CenterHorizontally
            ) {
                Box(
                    modifier = Modifier
                        .size(64.dp)
                        .clip(CircleShape)
                        .background(Rose.PrimarySoft),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        imageVector = Icons.Rounded.Code,
                        contentDescription = null,
                        tint = Rose.Primary,
                        modifier = Modifier.size(30.dp)
                    )
                }
                Spacer(Modifier.height(14.dp))
                Text(
                    text = "关于 ggLwb",
                    color = Rose.Text,
                    fontSize = fsp(18f),
                    fontWeight = FontWeight.SemiBold
                )
                Spacer(Modifier.height(14.dp))
                Text(
                    text = "作者QQ：3667581",
                    color = Rose.Primary,
                    fontSize = fsp(15f),
                    fontWeight = FontWeight.Medium
                )
                Spacer(Modifier.height(6.dp))
                Text(
                    text = "QQ群：476964101",
                    color = Rose.Primary,
                    fontSize = fsp(15f),
                    fontWeight = FontWeight.Medium
                )
                Spacer(Modifier.height(12.dp))
                Text(
                    text = "欢迎使用GGLwb修改器：该软件用GitHub里面开源项目缝合成 , 参考了  GameGuardian修改器~AGG修改器~ggxie修改器~GGNext修改器还有各种民间修改器等等等等  如果遇到什么问题就反馈给我邮箱3667681@qq.com",
                    color = Rose.TextSecond,
                    fontSize = fsp(13f),
                    textAlign = TextAlign.Center,
                    lineHeight = fsp(20f)
                )
                Spacer(Modifier.height(20.dp))
                RoseButton(
                    label = "关闭",
                    filled = true,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(38.dp)
                ) {
                    onClose()
                }
            }
        }
    }
}

@Composable
internal fun HomeAsmEnginePackCard(ui: Ui) {
    val pack = ui.asmPack
    val hasActivityResultOwner = LocalActivityResultRegistryOwner.current != null
    val statusBadge = when {
        pack.fullyReady && pack.builtin -> "内置就绪"
        pack.fullyReady -> "已就绪"
        pack.keystoneReady || pack.capstoneReady -> "部分加载"
        else -> "未加载"
    }
    val statusColor = when {
        pack.fullyReady -> Rose.Green
        pack.keystoneReady || pack.capstoneReady -> Rose.Yellow
        else -> Rose.TextDim
    }
    val abiText = pack.abi.ifBlank { com.littlecodesauce.gglwb.engine.AsmEngineManager.primaryAbi() }
    val detailText = when {
        pack.fullyReady && pack.builtin ->
            "${pack.versionInfo.ifBlank { "Keystone + Capstone" }} · ABI: $abiText · 已随 APK 内置，无需手动导入"
        pack.fullyReady -> "${pack.versionInfo.ifBlank { "Keystone + Capstone" }} · ABI: $abiText"
        pack.error.isNotBlank() -> pack.error
        else -> "内置与外部压缩包双通道（arm / arm64 / x86_64），加载后启用完整汇编与反汇编"
    }

    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 18.dp, vertical = 14.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Icon(
                imageVector = Icons.Rounded.Code,
                contentDescription = null,
                tint = if (pack.fullyReady) Rose.Green else Rose.Primary,
                modifier = Modifier.size(GgIconSize.Xl)
            )
            Spacer(Modifier.width(14.dp))
            Column(Modifier.weight(1f)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(
                        text = tr("Keystone / Capstone 汇编引擎"),
                        color = Rose.Text,
                        fontSize = fsp(15f),
                        fontWeight = FontWeight.Medium
                    )
                    Spacer(Modifier.width(GgSpacing.Md))
                    GgBadge(
                        text = statusBadge,
                        textColor = statusColor,
                        shape = GgShapes.Xs,
                        fontSize = 10.5f,
                        fontWeight = FontWeight.SemiBold,
                        horizontalPadding = 7.dp,
                        verticalPadding = GgSpacing.Xxs
                    )
                }
                Spacer(Modifier.height(3.dp))
                Text(
                    text = tr(detailText),
                    color = if (pack.error.isNotBlank() && !pack.fullyReady) Rose.Red else Rose.TextSecond,
                    fontSize = fsp(12f),
                    lineHeight = fsp(16.5f)
                )
            }
        }

        GgDivider()

        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = GgSpacing.Xl, vertical = GgSpacing.MdPlus),
            horizontalArrangement = Arrangement.spacedBy(GgSpacing.Md),
            verticalAlignment = Alignment.CenterVertically
        ) {
            if (pack.builtin) {
                RoseButton(
                    label = "重新加载内置引擎",
                    filled = true,
                    modifier = Modifier.weight(1f).height(36.dp)
                ) {
                    Session.reloadAsmEngine()
                }
                if (hasActivityResultOwner) {
                    HomeSafAsmPackPickerButton(
                        modifier = Modifier.weight(1f),
                        installed = false,
                        labelOverride = "导入外部引擎包"
                    )
                } else {
                    RoseButton(
                        label = "导入外部引擎包",
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) {
                        Session.openFileBrowser(
                            initialPath = "/sdcard/Download",
                            selectDirectory = false,
                            returnSheet = Sheet.NONE,
                            target = FileBrowserTarget.ASM_PACK
                        )
                    }
                }
            } else {
                if (hasActivityResultOwner) {
                    HomeSafAsmPackPickerButton(modifier = Modifier.weight(1f), installed = pack.installed)
                } else {
                    RoseButton(
                        label = if (pack.installed) "重新导入压缩包" else "导入压缩包 (.zip)",
                        filled = true,
                        modifier = Modifier.weight(1f).height(36.dp)
                    ) {
                        Session.openFileBrowser(
                            initialPath = "/sdcard/Download",
                            selectDirectory = false,
                            returnSheet = Sheet.NONE,
                            target = FileBrowserTarget.ASM_PACK
                        )
                    }
                }
                if (pack.installed) {
                    RoseButton(
                        label = "移除",
                        modifier = Modifier.width(74.dp).height(36.dp)
                    ) {
                        Session.clearAsmPack()
                    }
                }
            }
        }
    }
}

@Composable
private fun HomeSafAsmPackPickerButton(
    modifier: Modifier = Modifier,
    installed: Boolean,
    labelOverride: String = ""
) {
    val launcher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            Session.importAsmPackFromUri(uri)
        }
    }
    RoseButton(
        label = labelOverride.ifBlank {
            if (installed) "重新导入压缩包" else "导入压缩包 (.zip)"
        },
        filled = true,
        modifier = modifier.height(36.dp)
    ) {
        runCatching {
            launcher.launch(arrayOf("application/zip", "application/x-zip-compressed", "application/octet-stream", "*/*"))
        }.onFailure {
            Session.openFileBrowser(
                initialPath = "/sdcard/Download",
                selectDirectory = false,
                returnSheet = Sheet.NONE,
                target = FileBrowserTarget.ASM_PACK
            )
        }
    }
}

@Composable
private fun HomeBottomBar(
    ui: Ui,
    onStartOverlay: () -> Unit,
    onStopOverlay: () -> Unit,
    onOpenSource: () -> Unit,
    onOpenPlugins: () -> Unit,
    onOpenApps: () -> Unit
) {
    val context = LocalContext.current
    val musicRunning by MusicPlayerService.running.collectAsState()
    val isRunning = ui.floatingBallVisible
    val isHome = ui.homeTab == HomeTab.HOME

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .navigationBarsPadding()
            .padding(horizontal = 12.dp, vertical = 8.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(6.dp)
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically
        ) {
            // 0. 扩展插件（最左，可自行导入插件）
            HomeBottomAction(
                modifier = Modifier.weight(1f),
                icon = Icons.Rounded.Extension,
                label = "插件",
                active = false,
                onClick = onOpenPlugins
            )
            // 1. 启动/停止悬浮窗
            HomeBottomAction(
                modifier = Modifier.weight(1f),
                icon = if (isRunning) Icons.Rounded.Stop else Icons.Rounded.PlayArrow,
                label = if (isRunning) "停止" else "悬浮窗",
                active = isRunning,
                onClick = { if (isRunning) onStopOverlay() else onStartOverlay() }
            )
            // 2. 设置/主页
            HomeBottomAction(
                modifier = Modifier.weight(1f),
                icon = if (isHome) Icons.Rounded.Settings else Icons.Rounded.Home,
                label = if (isHome) "设置" else "主页",
                active = !isHome,
                onClick = {
                    Session.selectHomeTab(if (isHome) HomeTab.SETTINGS else HomeTab.HOME)
                }
            )
            // 3. 音乐
            HomeBottomAction(
                modifier = Modifier.weight(1f),
                icon = if (musicRunning) Icons.Rounded.Stop else Icons.Rounded.MusicNote,
                label = if (musicRunning) "停止乐" else "音乐",
                active = musicRunning,
                onClick = {
                    if (musicRunning) MusicPlayerService.stop(context)
                    else MusicPlayerService.open(context)
                }
            )
            // 4. 开源（最右）
            HomeBottomAction(
                modifier = Modifier.weight(1f),
                icon = Icons.Rounded.Code,
                label = "开源",
                active = false,
                onClick = onOpenSource
            )
        }

        // 软件库 —— 五个主按钮下方，内置 APK / 插件应用入口
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .clip(GgShapes.Xl)
                .background(
                    Brush.horizontalGradient(
                        listOf(Rose.Primary.copy(alpha = 0.20f), Rose.CardHigh, Rose.Card)
                    )
                )
                .border(
                    GgBorder.Thin,
                    Rose.Primary.copy(alpha = 0.38f),
                    GgShapes.Xl
                )
                .clickableWithTooltip(tooltip = "软件库：内置 APK 与插件应用入口") { onOpenApps() }
                .padding(horizontal = 16.dp, vertical = 9.dp)
        ) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Box(
                    modifier = Modifier
                        .size(26.dp)
                        .background(Rose.Primary.copy(alpha = 0.20f), CircleShape),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        imageVector = Icons.Rounded.Apps,
                        contentDescription = null,
                        tint = Rose.Primary,
                        modifier = Modifier.size(15.dp)
                    )
                }
                Spacer(Modifier.width(9.dp))
                Column(Modifier.weight(1f)) {
                    Text(
                        text = "软件库",
                        color = Rose.Text,
                        fontSize = fsp(12.5f),
                        fontWeight = FontWeight.SemiBold,
                        maxLines = 1
                    )
                    Text(
                        text = "内置 APK · 安装并运行应用",
                        color = Rose.TextDim,
                        fontSize = fsp(9.5f),
                        maxLines = 1
                    )
                }
                Text(
                    text = "打开",
                    color = Rose.Primary,
                    fontSize = fsp(10.5f),
                    fontWeight = FontWeight.Medium
                )
                Icon(
                    imageVector = Icons.Rounded.KeyboardArrowRight,
                    contentDescription = null,
                    tint = Rose.Primary,
                    modifier = Modifier.size(16.dp)
                )
            }
        }

        // Root / 虚拟空间 状态 —— 四个按钮下方居中
        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.Center
        ) {
            val accent = when {
                ui.workMode == WorkMode.ROOT && ui.hasRootPermission -> Rose.Green
                ui.floatingBallVisible -> Rose.Primary
                else -> Rose.TextDim
            }
            Box(
                Modifier
                    .size(3.dp)
                    .background(accent, CircleShape)
            )
            Spacer(Modifier.width(4.dp))
            Text(
                text = tr(
                    when (ui.workMode) {
                        WorkMode.ROOT -> if (ui.hasRootPermission) "Root" else "虚拟空间"
                        WorkMode.NO_ROOT -> "虚拟空间"
                    }
                ),
                color = Rose.TextDim,
                fontSize = fsp(9f),
                maxLines = 1
            )
        }
    }
}

@Composable
private fun HomeBottomAction(
    icon: ImageVector,
    label: String,
    active: Boolean,
    modifier: Modifier = Modifier,
    onClick: () -> Unit
) {
    Column(
        modifier = modifier,
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Box(
            modifier = Modifier
                .size(46.dp)
                .clip(CircleShape)
                .background(if (active) Rose.PrimarySoft else Rose.CardHigh)
                .border(
                    GgBorder.Thin,
                    if (active) Rose.Primary.copy(alpha = 0.42f) else Rose.Divider,
                    CircleShape
                )
                .clickableWithTooltip(tooltip = label, onClick = onClick),
            contentAlignment = Alignment.Center
        ) {
            Icon(
                imageVector = icon,
                contentDescription = label,
                tint = if (active) Rose.Primary else Rose.TextSecond,
                modifier = Modifier.size(22.dp)
            )
        }
        Spacer(Modifier.height(4.dp))
        Text(
            text = label,
            color = Rose.TextDim,
            fontSize = fsp(10f),
            maxLines = 1
        )
    }
}



@Composable
private fun HomeSettingsTab(
    ui: Ui,
    onOpenSubPage: (HomeSubPage) -> Unit
) {
    val currentLangCode = ui.settings["language"] ?: "0"
    val fontSummary = ui.customFontName.ifBlank { tr("系统默认") }
    val mcpState by McpHttpServer.state.collectAsState()

    Box(
        modifier = Modifier
            .fillMaxSize()
            .statusBarsPadding()
    ) {
        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 100.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
        item("general_card") {
            GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                GgSettingNavRow(
                    icon = Icons.Rounded.Tune,
                    title = "常规配置",
                    subtitle = "悬浮窗图标、自动暂停、冻结间隔与断点后端",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    onOpenSubPage(HomeSubPage.GENERAL)
                }
                GgDivider()
                GgSettingNavRow(
                    icon = Icons.Rounded.Palette,
                    title = "外观与主题",
                    subtitle = "${tr(ui.preset.label)} · ${tr(ui.darkMode.label)} · $fontSummary",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    onOpenSubPage(HomeSubPage.APPEARANCE)
                }
                GgDivider()
                GgSettingNavRow(
                    icon = Icons.Rounded.Language,
                    title = "界面语言",
                    subtitle = if (currentLangCode == "1" || currentLangCode == "2") "English" else "简体中文",
                    iconInBox = true,
                    badgeText = "切换",
                    badgeColor = Rose.Primary,
                    respectBgOpacity = false
                ) {
                    Session.openSheet(Sheet.LANGUAGE)
                }
                GgDivider()
                GgSettingNavRow(
                    icon = Icons.Rounded.Dns,
                    title = "MCP 服务",
                    subtitle = if (mcpState.running) mcpState.mcpEndpointUrl else "本地 MCP 接口与后台保活配置",
                    iconInBox = true,
                    badgeText = if (mcpState.running) "运行中" else "未开启",
                    badgeColor = if (mcpState.running) Rose.Green else Rose.TextSecond,
                    respectBgOpacity = false
                ) {
                    onOpenSubPage(HomeSubPage.MCP)
                }
            }
        }

        item("tools_card") {
            GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                GgSettingNavRow(
                    icon = Icons.Rounded.Wifi,
                    title = "UDP 抓包",
                    subtitle = "按 UID / FD / 端口过滤，导出 pcap 用 Wireshark 分析",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    Session.openSheet(Sheet.UDP_CAPTURE)
                }
                GgDivider()
                GgSettingNavRow(
                    icon = Icons.Rounded.DeleteSweep,
                    title = "清理缓存",
                    subtitle = "清除临时文件与缩略图缓存，释放存储空间",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    Session.clearAppCache()
                }
                GgDivider()
                GgSettingNavRow(
                    icon = Icons.Rounded.RestartAlt,
                    title = "重启应用",
                    subtitle = "让主题、字体与语言设置立即完全生效",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    Session.restartApp()
                }
            }
        }

        item("support_card") {
            GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                GgSettingNavRow(
                    icon = Icons.Rounded.BugReport,
                    title = "运行日志",
                    subtitle = "查看引擎与附加记录",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    onOpenSubPage(HomeSubPage.LOG)
                }
                GgDivider()
                GgSettingNavRow(
                    icon = Icons.Rounded.RestartAlt,
                    title = "恢复默认设置",
                    subtitle = "重置主题、字体、透明度、屏幕占比与语言设置",
                    iconInBox = true,
                    respectBgOpacity = false
                ) {
                    Session.resetAppSettings()
                }
            }
        }
        item("kernel_driver_card") {
            GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                GgSettingNavRow(
                    icon = Icons.Rounded.Memory,
                    title = "内核驱动管理",
                    subtitle = "内核 ${ui.kernelInfo.kernelVersion.ifBlank { "未知" }} · " +
                        if (ui.kernelDriverStatus.loaded) "驱动已加载" else "未刷入 · 支持一键自动适配",
                    iconInBox = true,
                    badgeText = "内核",
                    badgeColor = Rose.Primary,
                    respectBgOpacity = false
                ) {
                    onOpenSubPage(HomeSubPage.KERNEL)
                }
            }
        }

        item("asm_engine_card") { HomeAsmEnginePackCard(ui = ui) }

        } // LazyColumn

        // 宠物浮层：放在整个设置 Tab 上到处走
        GGLwbPet(
            modifier = Modifier
                .fillMaxSize()
                .zIndex(10f),
            horizontalPadding = 16.dp
        )
    } // Box
}

// ============================================================
// 独立子页面顶部栏
// ============================================================
@Composable
internal fun HomeSubPageTopBar(
    title: String,
    onBack: () -> Unit,
    trailing: (@Composable () -> Unit)? = null
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .statusBarsPadding()
            .padding(horizontal = 8.dp, vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(40.dp)
                .clip(CircleShape)
                .clickable(onClick = onBack),
            contentAlignment = Alignment.Center
        ) {
            Icon(
                imageVector = Icons.AutoMirrored.Rounded.ArrowBack,
                contentDescription = tr("返回"),
                tint = Rose.Text,
                modifier = Modifier.size(22.dp)
            )
        }
        Spacer(Modifier.width(6.dp))
        Text(
            text = tr(title),
            color = Rose.Text,
            fontSize = fsp(20f),
            fontWeight = FontWeight.Medium,
            modifier = Modifier.weight(1f),
            maxLines = 1,
            overflow = TextOverflow.Ellipsis
        )
        trailing?.invoke()
    }
}

// ============================================================
// 子页面 0：常规配置（仅位于软件主页）
// ============================================================
@Composable
private fun HomeGeneralSubPage(
    ui: Ui,
    onBack: () -> Unit
) {
    val m = ui.metrics
    val autoPause = ui.settings["autopause"] == "1"
    val freezeInterval = (ui.settings["freeze_interval"]?.toIntOrNull() ?: 33).coerceIn(5, 500)
    val historyLimit = (ui.settings["history_limit"]?.toIntOrNull() ?: 500).coerceIn(0, 2000)
    val bpMode = Session.breakpointBackendMode(ui)

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
            .navigationBarsPadding()
    ) {
        HomeSubPageTopBar(title = "常规配置", onBack = onBack)

        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item("gen_ball_sec") { GgSectionTitle("悬浮窗与进程联动", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("gen_ball_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingSwitchRow(
                        title = "打开面板时自动暂停游戏",
                        subtitle = "展开修改器面板时自动发送 SIGSTOP 暂停目标进程，关闭面板后自动恢复",
                        checked = autoPause,
                        onCheckedChange = { next ->
                            Session.setSetting("autopause", if (next) "1" else "0")
                            Session.toast(if (next) "已开启自动暂停目标进程" else "已关闭自动暂停目标进程")
                        }
                    )
                    GgDivider()
                    GgSettingSwitchRow(
                        title = "列表入场与骨架屏动画",
                        subtitle = "关闭可进一步降低低配设备界面渲染开销",
                        checked = m.skeletonLoading,
                        onCheckedChange = { next ->
                            Session.setSetting("skeleton", if (next) "1" else "0")
                        }
                    )
                }
            }

            item("gen_engine_sec") { GgSectionTitle("引擎与调试偏好", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("gen_engine_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingSliderRow(
                        title = "冻结刷新间隔",
                        value = freezeInterval.toFloat(),
                        range = 5f..500f,
                        display = "${freezeInterval}ms"
                    ) { v ->
                        Session.setSetting("freeze_interval", v.roundToInt().coerceIn(5, 500).toString())
                    }
                    GgSettingSliderRow(
                        title = "历史记录条数限制",
                        value = historyLimit.toFloat(),
                        range = 0f..2000f,
                        display = if (historyLimit == 0) tr("关闭") else "$historyLimit"
                    ) { v ->
                        val step = (v.roundToInt() / 50) * 50
                        Session.setSetting("history_limit", step.coerceIn(0, 2000).toString())
                    }
                    GgDivider()
                    Column(Modifier.padding(horizontal = GgSpacing.Xl, vertical = GgSpacing.Lg)) {
                        Text(tr("硬件断点默认后端"), color = Rose.Text, fontSize = fsp(15f), fontWeight = FontWeight.Medium)
                        Spacer(Modifier.height(4.dp))
                        Text(tr("Perf 低侵入无停顿（需 Root），Ptrace 支持完整浮点寄存器与免 Root"), color = Rose.TextDim, fontSize = fsp(11.5f))
                        Spacer(Modifier.height(GgSpacing.Md))
                        Row(horizontalArrangement = Arrangement.spacedBy(GgSpacing.Md)) {
                            BpMode.entries.forEach { mode ->
                                GgSegmentTab(
                                    label = mode.label,
                                    selected = bpMode == mode,
                                    modifier = Modifier.weight(1f),
                                    height = 36.dp,
                                    shape = GgShapes.Md,
                                    accent = Rose.Primary,
                                    fontSize = 12.5f,
                                    horizontalPadding = GgSpacing.Xs
                                ) {
                                    Session.setBreakpointBackendMode(mode)
                                }
                            }
                        }
                    }
                    GgDivider()
                    GgSettingNavRow(
                        icon = Icons.Rounded.RestartAlt,
                        title = "清除输入历史",
                        subtitle = "清空搜索历史与转到地址历史记录",
                        iconInBox = true,
                        respectBgOpacity = false
                    ) {
                        Session.clearHistory()
                    }
                }
            }
        }
    }
}

// ============================================================
// 子页面 1：外观与主题（含完整多字体管理系统）
// ============================================================
@Composable
private fun HomeAppearanceSubPage(
    ui: Ui,
    onBack: () -> Unit
) {
    val m = ui.metrics
    val ballSize = (ui.settings["icons_size"]?.toIntOrNull() ?: 48).coerceIn(28, 84)
    val bgOpacityPct = (m.bgOpacity * 100f).roundToInt().coerceIn(25, 100)
    val panelScalePct = (m.panelScale * 100f).roundToInt().coerceIn(40, 100)
    val hasCustomBackground = !ui.settings["custom_background_path"].isNullOrBlank()
    val hasCustomVideo = !ui.settings["custom_video_background_path"].isNullOrBlank()
    val backgroundPicker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        uri?.let(Session::importCustomBackgroundFromUri)
    }
    val videoPicker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        uri?.let(Session::importCustomVideoFromUri)
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
            .navigationBarsPadding()
    ) {
        HomeSubPageTopBar(title = "外观与主题", onBack = onBack)

        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item("star_moon_effects") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingSwitchRow(
                        title = "星星~月亮",
                        subtitle = "点击屏幕时绽放星星与月亮粒子",
                        checked = ui.settings["star_moon_effects"] == "1",
                        onCheckedChange = { next ->
                            Session.setSetting("star_moon_effects", if (next) "1" else "0")
                        }
                    )
                }
            }
            item("theme_section") { GgSectionTitle("色彩与深浅模式", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("theme_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(Modifier.padding(horizontal = GgSpacing.Lg, vertical = GgSpacing.Lg)) {
                        Text(
                            tr("主题配色"),
                            color = Rose.Text,
                            fontSize = fsp(15f),
                            fontWeight = FontWeight.Medium
                        )
                        Spacer(Modifier.height(GgSpacing.Md))
                        ThemePreviewHeader(preset = ui.preset, isDark = Rose.IsDark)
                        Spacer(Modifier.height(GgSpacing.MdPlus))
                        val isDark = Rose.IsDark
                        Column(verticalArrangement = Arrangement.spacedBy(GgSpacing.Md)) {
                            ThemePreset.entries.chunked(4).forEach { rowPresets ->
                                Row(
                                    Modifier.fillMaxWidth(),
                                    horizontalArrangement = Arrangement.spacedBy(GgSpacing.Md)
                                ) {
                                    rowPresets.forEach { p ->
                                        PresetTile(
                                            preset = p,
                                            selected = ui.preset == p,
                                            isDark = isDark
                                        )
                                    }
                                    repeat(4 - rowPresets.size) {
                                        Spacer(Modifier.weight(1f))
                                    }
                                }
                            }
                        }
                    }

                    GgDivider()

                    Column(Modifier.padding(horizontal = GgSpacing.Lg, vertical = GgSpacing.Lg)) {
                        Text(tr("深色模式"), color = Rose.Text, fontSize = fsp(15f), fontWeight = FontWeight.Medium)
                        Spacer(Modifier.height(GgSpacing.Md))
                        Row(horizontalArrangement = Arrangement.spacedBy(GgSpacing.Md)) {
                            DarkMode.entries.forEach { mode ->
                                GgSegmentTab(
                                    label = mode.label,
                                    selected = ui.darkMode == mode,
                                    modifier = Modifier.weight(1f),
                                    height = 36.dp,
                                    shape = GgShapes.Md,
                                    accent = Rose.Text,
                                    fontSize = 13f,
                                    horizontalPadding = GgSpacing.Xs
                                ) {
                                    Session.setDarkMode(mode)
                                    Session.toast("${tr("深色模式")}：${tr(mode.label)}")
                                }
                            }
                        }
                    }

                    GgDivider()

                    GgSettingSwitchRow(
                        title = "动态视频背景",
                        subtitle = "在软件主页循环播放静音视频",
                        checked = ui.settings["dynamic_video_background"] != "0",
                        onCheckedChange = { next ->
                            Session.setSetting("dynamic_video_background", if (next) "1" else "0")
                        }
                    )

                    GgDivider()

                    GgSettingSwitchRow(
                        title = "Android 12+ 动态壁纸取色",
                        checked = ui.dynamicColor,
                        onCheckedChange = { next ->
                            Session.setDynamicColor(next)
                            Session.toast(if (next) "已开启壁纸动态取色" else "已关闭壁纸动态取色")
                        }
                    )
                }
            }

            item("custom_background_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingNavRow(
                        icon = Icons.Rounded.Palette,
                        title = "自定义主题背景",
                        subtitle = if (hasCustomBackground) "已启用本地图片背景，点击可重新选择" else "从本地相册导入图片作为全屏主题背景",
                        iconInBox = true,
                        badgeText = "选择图片"
                    ) {
                        runCatching { backgroundPicker.launch(arrayOf("image/*")) }
                            .onFailure { Session.toast("无法打开系统图片选择器") }
                    }
                    if (hasCustomBackground) {
                        GgDivider()
                        GgSettingNavRow(
                            icon = Icons.Rounded.DeleteOutline,
                            title = "移除自定义背景",
                            subtitle = "删除已导入图片并恢复默认主题背景",
                            iconInBox = true,
                            badgeText = "移除",
                            badgeColor = Rose.Red,
                            onClick = { Session.clearCustomBackground() }
                        )
                    }
                    GgDivider()
                    GgSettingNavRow(
                        icon = Icons.Rounded.Videocam,
                        title = "自定义动态视频",
                        subtitle = if (hasCustomVideo) "已启用本地视频背景，点击可更换" else "从本地导入视频作为主页动态背景",
                        iconInBox = true,
                        badgeText = if (hasCustomVideo) "更换视频" else "导入视频"
                    ) {
                        runCatching { videoPicker.launch(arrayOf("video/*")) }
                            .onFailure { Session.toast("无法打开系统视频选择器") }
                    }
                    if (hasCustomVideo) {
                        GgDivider()
                        GgSettingNavRow(
                            icon = Icons.Rounded.DeleteOutline,
                            title = "移除自定义视频",
                            subtitle = "删除已导入视频并恢复默认动态背景",
                            iconInBox = true,
                            badgeText = "移除",
                            badgeColor = Rose.Red,
                            onClick = { Session.clearCustomVideo() }
                        )
                    }
                }
            }

            item("music_manager_card") { MusicManagerCard() }

            item("font_section") { GgSectionTitle("字体管理", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("font_manager_card") {
                HomeFontManagerCard(ui = ui)
            }

            item("visual_fx_section") { GgSectionTitle("毛玻璃效果", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("visual_fx_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingSwitchRow(
                        title = "毛玻璃效果",
                        subtitle = "为所有主页、工具页、弹窗与悬浮窗开启毛玻璃折射与系统级背景模糊",
                        checked = m.glassEnabled,
                        onCheckedChange = { next ->
                            Session.setSetting("glass_enabled", if (next) "1" else "0")
                            Session.toast(if (next) "已启用全局毛玻璃效果" else "已关闭全局毛玻璃效果")
                        }
                    )
                    if (m.glassEnabled) {
                        GgSettingSliderRow("毛玻璃强度", m.glassBlur.toFloat(), 0f..36f, "${m.glassBlur}dp") {
                            Session.setSetting("glass_blur", it.roundToInt().coerceIn(0, 36).toString())
                        }
                    }

                }
            }

            item("layout_section") { GgSectionTitle("悬浮窗与界面尺寸", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("layout_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingSliderRow("背景透明度", bgOpacityPct.toFloat(), 25f..100f, "$bgOpacityPct%") { pct ->
                        val ratio = (pct.roundToInt().coerceIn(25, 100)) / 100f
                        Session.setSetting("bg_opacity", String.format(java.util.Locale.US, "%.2f", ratio))
                    }
                    GgSettingSliderRow("页面屏幕占比", panelScalePct.toFloat(), 40f..100f, "$panelScalePct%") { pct ->
                        val ratio = (pct.roundToInt().coerceIn(40, 100)) / 100f
                        Session.setSetting("panel_scale", String.format(java.util.Locale.US, "%.2f", ratio))
                    }
                    GgSettingSliderRow("界面字体缩放", m.fontScale, 0.7f..1.3f, "%.2fx".format(m.fontScale)) {
                        Session.setSetting("font_scale", "%.2f".format(it))
                    }
                    GgSettingSliderRow("弹窗圆角半径", m.dialogCorner.toFloat(), 0f..28f, "${m.dialogCorner}dp") {
                        Session.setSetting("dialog_corner", it.toInt().toString())
                    }
                    GgSettingSliderRow("悬浮球尺寸", ballSize.toFloat(), 32f..76f, "${ballSize}dp") {
                        Session.setSetting("icons_size", it.toInt().toString())
                    }
                    GgDivider()
                    GgSettingSwitchRow(
                        title = "列表入场与骨架屏动画",
                        checked = m.skeletonLoading,
                        onCheckedChange = { next ->
                            Session.setSetting("skeleton", if (next) "1" else "0")
                            Session.toast(if (next) "已启用列表动画" else "已关闭列表动画")
                        }
                    )
                }
            }
        }
    }
}

@Composable
private fun ThemePreviewHeader(preset: ThemePreset, isDark: Boolean) {
    val swatch = preset.seedFor(isDark)
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clip(GgShapes.Lg)
            .background(
                Brush.horizontalGradient(
                    listOf(swatch.copy(alpha = 0.24f), Rose.CardHigh.copy(alpha = 0.72f))
                )
            )
            .border(GgBorder.Hairline, swatch.copy(alpha = 0.32f), GgShapes.Lg)
            .padding(horizontal = GgSpacing.MdPlus, vertical = GgSpacing.Md),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(42.dp)
                .background(swatch, CircleShape)
                .border(1.dp, Color.White.copy(alpha = 0.30f), CircleShape),
            contentAlignment = Alignment.Center
        ) {
            Icon(
                imageVector = Icons.Rounded.Palette,
                contentDescription = null,
                tint = if (swatch.luminance() > 0.55f) Rose.OnDarkInk else Color.White,
                modifier = Modifier.size(20.dp)
            )
        }
        Spacer(Modifier.width(GgSpacing.MdPlus))
        Column(Modifier.weight(1f)) {
            Text(
                tr("当前主题"),
                color = Rose.TextSecond,
                fontSize = fsp(10.5f)
            )
            Spacer(Modifier.height(2.dp))
            Text(
                tr(preset.label),
                color = Rose.Text,
                fontSize = fsp(16f),
                fontWeight = FontWeight.SemiBold
            )
        }
        Row(horizontalArrangement = Arrangement.spacedBy(5.dp)) {
            listOf(1f, 0.62f, 0.30f).forEach { alpha ->
                Box(
                    Modifier
                        .size(9.dp)
                        .background(swatch.copy(alpha = alpha), CircleShape)
                )
            }
        }
    }
}

@Composable
private fun RowScope.PresetTile(
    preset: ThemePreset,
    selected: Boolean,
    isDark: Boolean
) {
    val swatch = preset.seedFor(isDark)
    val checkTint = if (swatch.luminance() > 0.55f) Rose.OnDarkInk else Color.White
    Column(
        modifier = Modifier
            .weight(1f)
            .clip(GgShapes.Md)
            .background(if (selected) Rose.ChipSelected else Rose.Card)
            .border(
                width = if (selected) GgBorder.Default else GgBorder.Hairline,
                color = if (selected) Rose.Primary.copy(alpha = 0.70f) else Rose.Divider,
                shape = GgShapes.Md
            )
            .clickableWithTooltip(tooltip = tr(preset.label)) {
                Session.setPreset(preset)
                Session.toast("${tr("已切换主题：")}${tr(preset.label)}")
            }
            .padding(vertical = GgSpacing.Md),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Box(
            Modifier
                .size(34.dp)
                .clip(CircleShape)
                .background(swatch, CircleShape)
                .then(if (selected) Modifier.border(2.dp, Rose.Text, CircleShape) else Modifier),
            contentAlignment = Alignment.Center
        ) {
            if (selected) {
                Icon(
                    Icons.Rounded.Check,
                    null,
                    tint = checkTint,
                    modifier = Modifier.size(GgIconSize.Sm)
                )
            }
        }
        Spacer(Modifier.height(GgSpacing.Sm))
        Text(
            tr(preset.label),
            color = if (selected) Rose.Text else Rose.TextSecond,
            fontSize = fsp(10.5f),
            fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Normal,
            maxLines = 1
        )
    }
}

@Composable
private fun HomeFontManagerCard(ui: Ui) {
    val activePath = ui.customFontPath
    val managedFonts = ui.managedFonts
    val hasActivityResultOwner = LocalActivityResultRegistryOwner.current != null

    GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = GgSpacing.Xl, vertical = GgSpacing.Lg),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Icon(
                imageVector = Icons.Rounded.FontDownload,
                contentDescription = null,
                tint = Rose.Primary,
                modifier = Modifier.size(GgIconSize.Xl)
            )
            Spacer(Modifier.width(GgSpacing.Lg))
            Column(Modifier.weight(1f)) {
                Text(
                    text = tr("已管理字体"),
                    color = Rose.Text,
                    fontSize = fsp(15f),
                    fontWeight = FontWeight.Medium
                )
                Spacer(Modifier.height(GgSpacing.Xxs))
                Text(
                    text = tr("导入本地 .ttf / .otf 字体后可随时切换或删除，同步生效于主页与悬浮窗"),
                    color = Rose.TextDim,
                    fontSize = fsp(11.5f)
                )
            }
            Spacer(Modifier.width(GgSpacing.MdPlus))
            if (hasActivityResultOwner) {
                HomeSafFontPickerButton()
            } else {
                RoseButton(
                    label = "导入字体",
                    modifier = Modifier.height(GgControlHeight.Compact),
                    filled = true
                ) {
                    Session.openFileBrowser(
                        initialPath = "/sdcard/Download",
                        selectDirectory = false,
                        returnSheet = Sheet.NONE,
                        target = FileBrowserTarget.FONT
                    )
                }
            }
        }

        GgDivider()

        // 1. 固定内置项：系统默认
        val isSystemSelected = activePath.isBlank()
        FontManagerRow(
            name = tr("系统默认"),
            subtitle = tr("不额外加载外部字体文件"),
            selected = isSystemSelected,
            canDelete = false,
            onSelect = { Session.selectFont("", "") },
            onDelete = {}
        )

        // 2. 用户导入的字体列表
        managedFonts.forEach { font ->
            GgDivider()
            val selected = activePath == font.path
            val sizeText = if (font.sizeBytes > 0L) AppFontCache.formatFontSize(font.sizeBytes) else ""
            val sub = if (sizeText.isNotEmpty()) "${tr("自定义字体")} · $sizeText" else tr("自定义字体")
            FontManagerRow(
                name = font.displayName,
                subtitle = sub,
                selected = selected,
                canDelete = true,
                onSelect = { Session.selectFont(font.path, font.displayName) },
                onDelete = { Session.deleteManagedFont(font.path) }
            )
        }
    }
}

@Composable
private fun FontManagerRow(
    name: String,
    subtitle: String,
    selected: Boolean,
    canDelete: Boolean,
    onSelect: () -> Unit,
    onDelete: () -> Unit
) {
    var pressed by remember { mutableStateOf(false) }
    val pressScale by animateFloatAsState(
        targetValue = if (pressed) 0.985f else 1f,
        animationSpec = Motion.Fast,
        label = "fontRowScale"
    )
    val pressAlpha by animateFloatAsState(
        targetValue = if (pressed) 0.74f else 1f,
        animationSpec = Motion.Fast,
        label = "fontRowAlpha"
    )
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .scale(pressScale)
            .graphicsLayer { alpha = pressAlpha }
            .clickableWithTooltip(onPressChange = { pressed = it }, onClick = onSelect)
            .padding(horizontal = 16.dp, vertical = 12.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(22.dp)
                .clip(CircleShape)
                .background(if (selected) Rose.Primary else Color.Transparent)
                .border(
                    width = 1.5.dp,
                    color = if (selected) Rose.Primary else Rose.TextDim,
                    shape = CircleShape
                ),
            contentAlignment = Alignment.Center
        ) {
            if (selected) {
                Icon(
                    imageVector = Icons.Rounded.Check,
                    contentDescription = null,
                    tint = Color.White,
                    modifier = Modifier.size(14.dp)
                )
            }
        }
        Spacer(Modifier.width(12.dp))
        Column(Modifier.weight(1f)) {
            Text(
                text = name,
                color = if (selected) Rose.Primary else Rose.Text,
                fontSize = fsp(14.5f),
                fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Normal,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
            Spacer(Modifier.height(1.dp))
            Text(
                text = subtitle,
                color = Rose.TextSecond,
                fontSize = fsp(11.5f),
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
        }
        if (canDelete) {
            Spacer(Modifier.width(GgSpacing.Md))
            GgIconActionButton(
                icon = Icons.Rounded.DeleteOutline,
                contentDescription = "删除字体",
                tint = Rose.Red.copy(alpha = 0.85f),
                boxSize = GgControlHeight.Compact,
                iconSize = GgIconSize.Lg,
                shape = CircleShape,
                onClick = onDelete
            )
        }
    }
}

@Composable
private fun HomeSafFontPickerButton() {
    val launcher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            Session.importCustomFontFromUri(uri)
        }
    }
    Row(
        modifier = Modifier
            .height(GgControlHeight.Compact)
            .clip(GgShapes.Md)
            .background(Rose.Primary)
            .clickable {
                launcher.launch(
                    arrayOf(
                        "font/ttf",
                        "font/otf",
                        "application/x-font-ttf",
                        "application/x-font-opentype",
                        "application/octet-stream",
                        "*/*"
                    )
                )
            }
            .padding(horizontal = GgSpacing.Lg),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(GgSpacing.Xs)
    ) {
        Icon(Icons.Rounded.Add, null, tint = Color.White, modifier = Modifier.size(GgIconSize.Sm))
        Text(
            text = tr("导入字体"),
            color = Color.White,
            fontSize = fsp(12.5f),
            fontWeight = FontWeight.Medium
        )
    }
}

// ============================================================
// 子页面：内核驱动管理（全机型自适应）
// ============================================================
@Composable
private fun HomeKernelSubPage(
    ui: Ui,
    onBack: () -> Unit
) {
    val hasActivityResultOwner = LocalActivityResultRegistryOwner.current != null
    val busy = ui.kernelDriverBusy
    val status = ui.kernelDriverStatus
    val info = ui.kernelInfo
    var rtExpanded by remember { mutableStateOf(false) }
    val thirdPartyNodes = remember(ui.kernelDriverStatus) { KernelDriverManager.detectThirdPartyNodes() }
    val koPicker = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) Session.importKernelDriver(uri)
    }

    LaunchedEffect(Unit) { Session.refreshKernelCenter(probe = false) }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
            .navigationBarsPadding()
    ) {
        HomeSubPageTopBar(title = "内核驱动管理", onBack = onBack)

        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item("kernel_device_info") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Memory,
                        title = "设备型号",
                        value = info.model.ifBlank { Build.MODEL.orEmpty() }
                    )
                    GgDivider()
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Code,
                        title = "内核版本",
                        value = info.kernelVersion.ifBlank { KernelDriverManager.kernelVersion() }
                    )
                    GgDivider()
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Layers,
                        title = "系统架构",
                        value = info.arch.ifBlank { "arm64-v8a" }
                    )
                    GgDivider()
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Settings,
                        title = "Root 状态",
                        value = info.rootLabel
                    )
                    GgDivider()
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Dns,
                        title = "驱动状态",
                        value = if (status.loaded) {
                            "已加载" + if (status.version.isNotBlank()) " · v${status.version}" else ""
                        } else {
                            "未加载"
                        }
                    )
                }
            }

            item("kernel_actions") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 16.dp, vertical = 14.dp)
                    ) {
                        RoseButton(
                            label = if (busy) "正在处理…" else "一键自动适配并刷入",
                            filled = true,
                            enabled = !busy,
                            modifier = Modifier
                                .fillMaxWidth()
                                .height(44.dp)
                        ) { Session.autoFlashKernelDriver() }
                        Spacer(Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            RoseButton(
                                label = "检测 Root",
                                enabled = !busy,
                                modifier = Modifier
                                    .weight(1f)
                                    .height(38.dp)
                            ) { Session.detectRootAndRefreshKernel() }
                            RoseButton(
                                label = "重新探测驱动",
                                enabled = !busy,
                                modifier = Modifier
                                    .weight(1f)
                                    .height(38.dp)
                            ) { Session.refreshKernelCenter(probe = true) }
                        }
                        Spacer(Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            RoseButton(
                                label = "导入 .ko 驱动",
                                enabled = !busy && hasActivityResultOwner,
                                modifier = Modifier
                                    .weight(1f)
                                    .height(38.dp)
                            ) {
                                runCatching {
                                    koPicker.launch(arrayOf("application/octet-stream", "*/*"))
                                }.onFailure {
                                    Session.toast("无法打开系统文件选择器")
                                }
                            }
                            RoseButton(
                                label = if (status.loaded) "卸载驱动" else "刷新列表",
                                enabled = !busy,
                                modifier = Modifier
                                    .weight(1f)
                                    .height(38.dp)
                            ) {
                                if (status.loaded) {
                                    Session.unloadKernelDriver()
                                } else {
                                    Session.refreshKernelCenter(probe = false)
                                }
                            }
                        }
                        if (ui.kernelDriverMessage.isNotBlank()) {
                            Spacer(Modifier.height(10.dp))
                            Text(
                                text = ui.kernelDriverMessage,
                                color = if (status.loaded) Rose.Green else Rose.TextSecond,
                                fontSize = fsp(11.5f),
                                lineHeight = fsp(16f)
                            )
                        }
                    }
                }
            }

            item("kernel_rt_title") {
                val matched = ui.kernelRtPackages.count { it.matched }
                GgSectionTitle(
                    "RT 全内核驱动包（${ui.kernelRtPackages.size}）" +
                        if (matched > 0) " · 已匹配 $matched 个" else "",
                    fontSize = 13.5f,
                    startPadding = GgSpacing.MdPlus
                )
            }
            item("kernel_rt_list") {
                val all = ui.kernelRtPackages
                val visible = if (rtExpanded) all else all.take(6)
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    if (all.isEmpty()) {
                        Column(
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(horizontal = 18.dp, vertical = 18.dp)
                        ) {
                            Text("未内置 RT 内核驱动包", color = Rose.TextSecond, fontSize = fsp(13f))
                        }
                    } else {
                        visible.forEachIndexed { index, pkg ->
                            if (index > 0) GgDivider()
                            HomeRtPackageRow(ui = ui, pkg = pkg)
                        }
                        if (all.size > 6) {
                            GgDivider()
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable { rtExpanded = !rtExpanded }
                                    .padding(horizontal = 16.dp, vertical = 12.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text(
                                    text = if (rtExpanded) "收起列表" else "展开全部 ${all.size} 个内核版本",
                                    color = Rose.Primary,
                                    fontSize = fsp(12.5f),
                                    modifier = Modifier.weight(1f)
                                )
                                Icon(
                                    imageVector = Icons.Rounded.Refresh,
                                    contentDescription = null,
                                    tint = Rose.Primary,
                                    modifier = Modifier.size(16.dp)
                                )
                            }
                        }
                    }
                }
            }

            item("kernel_list_title") {
                GgSectionTitle("驱动列表（${ui.kernelDrivers.size}）", fontSize = 13.5f, startPadding = GgSpacing.MdPlus)
            }
            item("kernel_list_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    if (ui.kernelDrivers.isEmpty()) {
                        Column(
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(horizontal = 18.dp, vertical = 18.dp)
                        ) {
                            Text("未发现 .ko 驱动文件", color = Rose.TextSecond, fontSize = fsp(13f))
                            Spacer(Modifier.height(4.dp))
                            Text(
                                "点击上方“导入 .ko 驱动”，选择与本机内核匹配的模块即可自动适配刷入。",
                                color = Rose.TextDim,
                                fontSize = fsp(11.5f)
                            )
                        }
                    } else {
                        ui.kernelDrivers.forEachIndexed { index, candidate ->
                            if (index > 0) GgDivider()
                            HomeKernelDriverRow(ui = ui, candidate = candidate)
                        }
                    }
                }
            }

            item("kernel_thirdparty") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Layers,
                        title = "已存在的第三方驱动",
                        value = if (thirdPartyNodes.isEmpty()) "未检测到" else thirdPartyNodes.joinToString(" ")
                    )
                }
            }

            item("kernel_tips") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 18.dp, vertical = 16.dp)
                    ) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Icon(
                                imageVector = Icons.Rounded.WarningAmber,
                                contentDescription = null,
                                tint = Rose.Yellow,
                                modifier = Modifier.size(18.dp)
                            )
                            Spacer(Modifier.width(8.dp))
                            Text(
                                "刷入须知",
                                color = Rose.Text,
                                fontSize = fsp(14f),
                                fontWeight = FontWeight.Medium
                            )
                        }
                        Spacer(Modifier.height(8.dp))
                        Text(
                            "• 内核模块必须与本机内核版本 / vermagic 完全一致，强刷不匹配的模块会导致内核崩溃。\n" +
                                "• 工具会按机型内核自动排序并逐个安全尝试，失败会自动回退普通 Root 后端。\n" +
                                "• 驱动源码已适配 Linux 4.4 ~ 7.x（含 4.4 旧签名、4.12 以下内存分配回退、6.12+ miscdevice 变化），按机型内核源码编译即可。\n" +
                                "• 内置 RT 全内核驱动包覆盖 4.9 ~ 6.6 及 OPPO / ColorOS / 一加 / 红米定制内核，已自动匹配本机内核。\n" +
                                "• 内置驱动仅适配其编译时对应的内核；其他机型请导入对应内核的 .ko。\n" +
                                "• 刷入 / 卸载需要 Root 权限（Magisk、KernelSU、APatch 等）。",
                            color = Rose.TextSecond,
                            fontSize = fsp(11.5f),
                            lineHeight = fsp(18f)
                        )
                    }
                }
            }
        }
    }
}

// ============================================================
// 子页面 3：运行日志（独立界面）
// ============================================================
@Composable
private fun HomeLogSubPage(onBack: () -> Unit) {
    val clip = LocalClipboardManager.current
    var lines by remember { mutableStateOf(AppLog.snapshot()) }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
            .navigationBarsPadding()
    ) {
        HomeSubPageTopBar(
            title = "运行日志",
            onBack = onBack,
            trailing = {
                Row(horizontalArrangement = Arrangement.spacedBy(GgSpacing.Xs)) {
                    GgIconActionButton(
                        icon = Icons.Rounded.ContentCopy,
                        contentDescription = "复制",
                        tint = Rose.TextSecond,
                        boxSize = GgControlHeight.Chip,
                        iconSize = 19.dp,
                        shape = CircleShape,
                        onClick = {
                            if (lines.isEmpty()) {
                                Session.toast("暂无日志可复制")
                            } else {
                                clip.setText(AnnotatedString(lines.joinToString("\n")))
                                Session.toast("已复制运行日志")
                            }
                        }
                    )
                    GgIconActionButton(
                        icon = Icons.Rounded.DeleteOutline,
                        contentDescription = "清空",
                        tint = Rose.Red.copy(alpha = 0.85f),
                        boxSize = GgControlHeight.Chip,
                        iconSize = GgIconSize.Lg,
                        shape = CircleShape,
                        onClick = {
                            AppLog.clear()
                            lines = emptyList()
                            Session.toast("日志已清空")
                        }
                    )
                }
            }
        )

        Box(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth()
                .padding(horizontal = GgSpacing.Xl, vertical = GgSpacing.Md)
                .clip(GgShapes.Dialog)
                .background(Rose.Card)
                .border(GgBorder.Thin, Rose.Divider, GgShapes.Dialog)
                .verticalScroll(rememberScrollState())
                .padding(GgSpacing.Xl)
        ) {
            Text(
                text = if (lines.isEmpty()) tr("暂无日志") else lines.joinToString("\n"),
                style = monoStyle(11, Rose.TextSecond),
                lineHeight = fsp(17.5f)
            )
        }
        Spacer(Modifier.height(12.dp))
    }
}

