package com.littlecodesauce.gglwb.ui.home

import android.content.Context
import android.content.Intent
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.activity.compose.BackHandler
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.Android
import androidx.compose.material.icons.rounded.Info
import androidx.compose.material.icons.rounded.Apps
import androidx.compose.material.icons.rounded.SystemUpdate
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.core.content.FileProvider
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Ui
import com.littlecodesauce.gglwb.engine.Shell
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgDivider
import com.littlecodesauce.gglwb.ui.components.GgSectionTitle
import com.littlecodesauce.gglwb.ui.components.GgSegmentTab
import com.littlecodesauce.gglwb.ui.components.GgSettingInfoRow
import com.littlecodesauce.gglwb.ui.components.GgSurfaceCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.clickableWithTooltip
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgIconSize
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose
import java.io.File
import java.util.Locale
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/** 软件库内置应用：APK 打包在 assets 中，释放后交给系统安装器或 Root 静默安装。 */
internal data class BundledApp(
    val packageName: String,
    val displayName: String,
    val tabLabel: String,
    val iconText: String,
    val tagline: String,
    val assetPath: String,
    val fileName: String,
    val iconColors: List<Color>
)

internal object BundledApkStore {
    val APPS = listOf(
        BundledApp(
            packageName = "com.wenbo.chiji",
            displayName = "快来文博吃鸡呀",
            tabLabel = "吃鸡",
            iconText = "吃",
            tagline = "PUBG 风格迷你吃鸡 · 纯离线小游戏",
            assetPath = "apk/wenbo_chiji.apk",
            fileName = "wenbo_chiji.apk",
            iconColors = listOf(Color(0xFFFFB74D), Color(0xFFE64A19))
        ),
        BundledApp(
            packageName = "com.wenbo.gedou",
            displayName = "文博格斗",
            tabLabel = "格斗",
            iconText = "斗",
            tagline = "10 位英雄 · 6 张地图 · 横屏格斗",
            assetPath = "apk/wenbo_gedou.apk",
            fileName = "wenbo_gedou.apk",
            iconColors = listOf(Color(0xFF4FC3F7), Color(0xFF0D47A1))
        ),
        BundledApp(
            packageName = "com.wenbo.fireline",
            displayName = "文博枪战",
            tabLabel = "枪战",
            iconText = "枪",
            tagline = "5V5 团队竞技 · 3D 第一人称枪战",
            assetPath = "apk/wenbo_fireline.apk",
            fileName = "wenbo_fireline.apk",
            iconColors = listOf(Color(0xFFBA68C8), Color(0xFF4A148C))
        ),
        BundledApp(
            packageName = "com.wenbo.rongyao",
            displayName = "文博荣耀",
            tabLabel = "荣耀",
            iconText = "荣",
            tagline = "单机 MOBA · 4 张地图 · 10 位英雄",
            assetPath = "apk/wenbo_rongyao.apk",
            fileName = "wenbo_rongyao.apk",
            iconColors = listOf(Color(0xFF81C784), Color(0xFF1B5E20))
        )
    )

    fun targetFile(ctx: Context, app: BundledApp): File = File(File(ctx.filesDir, "open_apps"), app.fileName)

    fun ensureExtracted(ctx: Context, app: BundledApp): File {
        val target = targetFile(ctx, app)
        target.parentFile?.mkdirs()
        val assetSize = runCatching {
            ctx.assets.openFd(app.assetPath).use { it.length }
        }.getOrDefault(-1L)
        val upToDate = target.isFile && target.length() > 0L &&
            (assetSize <= 0L || target.length() == assetSize)
        if (!upToDate) {
            ctx.assets.open(app.assetPath).use { input ->
                target.outputStream().use { output -> input.copyTo(output) }
            }
        }
        return target
    }

    fun packageArchiveInfo(ctx: Context, file: File): PackageInfo? = runCatching {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ctx.packageManager.getPackageArchiveInfo(file.absolutePath, PackageManager.PackageInfoFlags.of(0))
        } else {
            @Suppress("DEPRECATION")
            ctx.packageManager.getPackageArchiveInfo(file.absolutePath, 0)
        }
    }.getOrNull()

    fun installedInfo(ctx: Context, app: BundledApp): PackageInfo? = runCatching {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ctx.packageManager.getPackageInfo(app.packageName, PackageManager.PackageInfoFlags.of(0))
        } else {
            @Suppress("DEPRECATION")
            ctx.packageManager.getPackageInfo(app.packageName, 0)
        }
    }.getOrNull()

    fun isInstalled(ctx: Context, app: BundledApp): Boolean = installedInfo(ctx, app) != null

    /** 打开系统安装器；未授予“安装未知应用”时先跳到授权页。 */
    fun requestInstall(ctx: Context, app: BundledApp): Boolean {
        val file = runCatching { ensureExtracted(ctx, app) }.getOrNull() ?: return false
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            !ctx.packageManager.canRequestPackageInstalls()
        ) {
            val intent = Intent(
                Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                Uri.parse("package:${ctx.packageName}")
            ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            runCatching { ctx.startActivity(intent) }
                .onFailure { Session.toast("无法打开安装权限设置") }
            Session.toast("请先允许安装未知应用，然后返回再次点击安装")
            return false
        }
        val uri = FileProvider.getUriForFile(ctx, "${ctx.packageName}.fileprovider", file)
        val intent = Intent(Intent.ACTION_VIEW)
            .setDataAndType(uri, "application/vnd.android.package-archive")
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        return runCatching { ctx.startActivity(intent) }
            .onFailure { Session.toast("未找到系统安装器：${it.message ?: "未知错误"}") }
            .isSuccess
    }

    /** Root 静默安装（覆盖安装），失败时回退到系统安装器。 */
    fun rootInstall(ctx: Context, app: BundledApp): Pair<Boolean, String> {
        val file = runCatching { ensureExtracted(ctx, app) }.getOrNull()
            ?: return false to "无法释放内置 APK"
        val quoted = "'" + file.absolutePath.replace("'", "'\\''") + "'"
        val result = Shell.runAs("pm install -r -d $quoted", asRoot = true)
        val output = result.out.joinToString("\n").trim()
        val ok = result.exitCode == 0 && output.contains("Success", ignoreCase = true)
        return ok to output.ifBlank { "exit ${result.exitCode}" }
    }

    fun launch(ctx: Context, app: BundledApp): Boolean {
        val launch = ctx.packageManager.getLaunchIntentForPackage(app.packageName)
            ?.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        if (launch != null) {
            return runCatching { ctx.startActivity(launch) }
                .onFailure { Session.toast("启动失败：${it.message ?: "未知错误"}") }
                .isSuccess
        }
        val fallback = Intent(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_LAUNCHER)
            .setPackage(app.packageName)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        return runCatching { ctx.startActivity(fallback) }
            .onFailure { Session.toast("应用尚未安装，请先安装") }
            .isSuccess
    }

    fun requestUninstall(ctx: Context, app: BundledApp) {
        val intent = Intent(Intent.ACTION_DELETE, Uri.parse("package:${app.packageName}"))
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        runCatching { ctx.startActivity(intent) }
            .onFailure { Session.toast("无法打开系统卸载界面") }
    }

    fun formatSize(bytes: Long): String = when {
        bytes >= 1024L * 1024L -> String.format(Locale.US, "%.1f MB", bytes / (1024.0 * 1024.0))
        bytes >= 1024L -> String.format(Locale.US, "%.0f KB", bytes / 1024.0)
        else -> "$bytes B"
    }
}

@Composable
internal fun HomeAppsSubPage(ui: Ui, onBack: () -> Unit) {
    val ctx = LocalContext.current
    val lifecycleOwner = LocalLifecycleOwner.current
    val scope = rememberCoroutineScope()

    var selectedIndex by remember { mutableIntStateOf(0) }
    val currentApp = BundledApkStore.APPS[selectedIndex]
    var installed by remember(currentApp.packageName) { mutableStateOf(BundledApkStore.isInstalled(ctx, currentApp)) }
    var installing by remember(currentApp.packageName) { mutableStateOf(false) }
    val apkFile = remember(currentApp.packageName) {
        runCatching { BundledApkStore.ensureExtracted(ctx, currentApp) }.getOrNull()
    }
    val archiveInfo = remember(apkFile) { apkFile?.let { BundledApkStore.packageArchiveInfo(ctx, it) } }

    DisposableEffect(lifecycleOwner, currentApp) {
        val observer = LifecycleEventObserver { _, event ->
            if (event == Lifecycle.Event.ON_RESUME) {
                installed = BundledApkStore.isInstalled(ctx, currentApp)
                installing = false
            }
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose { lifecycleOwner.lifecycle.removeObserver(observer) }
    }

    BackHandler(enabled = true) { onBack() }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(Rose.Surface)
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
                    .clickableWithTooltip(tooltip = tr("返回")) { onBack() },
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = Icons.AutoMirrored.Rounded.ArrowBack,
                    contentDescription = tr("返回"),
                    tint = Rose.Text,
                    modifier = Modifier.size(GgIconSize.Xl)
                )
            }
            Spacer(Modifier.width(4.dp))
            Text(
                text = tr("软件库"),
                color = Rose.Text,
                fontSize = fsp(19f),
                fontWeight = FontWeight.SemiBold,
                modifier = Modifier.weight(1f)
            )
            GgBadge(
                text = tr("内置应用"),
                textColor = Rose.Primary,
                backgroundColor = Rose.PrimarySoft,
                shape = GgShapes.Pill,
                fontSize = 11.5f,
                horizontalPadding = GgSpacing.Md,
                verticalPadding = GgSpacing.Xs,
                translate = true
            )
            Spacer(Modifier.width(8.dp))
        }

        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth()
                .navigationBarsPadding(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item("apps_hero") {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(
                            brush = Brush.linearGradient(
                                listOf(Color(0xFF2B1B4D), Color(0xFF151024), Color(0xFF0B0912))
                            ),
                            shape = GgShapes.Xxl
                        )
                        .border(1.dp, Color.White.copy(alpha = 0.08f), GgShapes.Xxl)
                        .padding(20.dp)
                ) {
                    Column {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Box(
                                modifier = Modifier
                                    .size(42.dp)
                                    .background(Rose.Primary.copy(alpha = 0.18f), CircleShape)
                                    .border(1.dp, Rose.Primary.copy(alpha = 0.45f), CircleShape),
                                contentAlignment = Alignment.Center
                            ) {
                                Icon(
                                    imageVector = Icons.Rounded.Apps,
                                    contentDescription = null,
                                    tint = Rose.Primary,
                                    modifier = Modifier.size(22.dp)
                                )
                            }
                            Spacer(Modifier.width(12.dp))
                            Column(Modifier.weight(1f)) {
                                Text(
                                    text = "软件库 · 应用入口",
                                    color = Color.White,
                                    fontSize = fsp(18f),
                                    fontWeight = FontWeight.Bold
                                )
                                Text(
                                    text = "内置 APK 随安装包分发，离线也能装",
                                    color = Color.White.copy(alpha = 0.55f),
                                    fontSize = fsp(11.5f)
                                )
                            }
                        }
                        Spacer(Modifier.height(14.dp))
                        Text(
                            text = "把喜欢的世界，装进这台设备。",
                            color = Color.White.copy(alpha = 0.82f),
                            fontSize = fsp(13f)
                        )
                    }
                }
            }

            item("apps_tabs") {
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    BundledApkStore.APPS.forEachIndexed { index, app ->
                        GgSegmentTab(
                            label = app.tabLabel,
                            selected = selectedIndex == index,
                            modifier = Modifier.weight(1f),
                            onClick = { selectedIndex = index }
                        )
                    }
                }
            }

            item("apps_section") { GgSectionTitle("内置 APK", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }

            item("apps_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 18.dp, vertical = 16.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Box(
                            modifier = Modifier
                                .size(52.dp)
                                .background(
                                    Brush.linearGradient(currentApp.iconColors),
                                    RoundedCornerShape(15.dp)
                                ),
                            contentAlignment = Alignment.Center
                        ) {
                            Text(
                                text = currentApp.iconText,
                                color = Color.White,
                                fontSize = fsp(24f),
                                fontWeight = FontWeight.Bold
                            )
                        }
                        Spacer(Modifier.width(14.dp))
                        Column(Modifier.weight(1f)) {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Text(
                                    text = currentApp.displayName,
                                    color = Rose.Text,
                                    fontSize = fsp(15.5f),
                                    fontWeight = FontWeight.SemiBold,
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                                Spacer(Modifier.width(6.dp))
                                GgBadge(
                                    text = if (installed) "已安装" else "未安装",
                                    textColor = if (installed) Rose.Green else Rose.TextSecond,
                                    backgroundColor = if (installed) Rose.Green.copy(alpha = 0.14f) else Rose.Chip,
                                    fontSize = 10.5f,
                                    translate = false
                                )
                            }
                            Spacer(Modifier.height(3.dp))
                            Text(
                                text = currentApp.tagline,
                                color = Rose.TextSecond,
                                fontSize = fsp(11.5f),
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                            Spacer(Modifier.height(2.dp))
                            Text(
                                text = "${currentApp.packageName} · " +
                                    (apkFile?.let { BundledApkStore.formatSize(it.length()) } ?: "--"),
                                color = Rose.TextDim,
                                fontSize = fsp(10.5f),
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                        }
                    }

                    GgDivider()

                    GgSettingInfoRow(
                        icon = Icons.Rounded.Android,
                        title = "应用包名",
                        value = currentApp.packageName
                    )
                    GgDivider()
                    GgSettingInfoRow(
                        icon = Icons.Rounded.SystemUpdate,
                        title = "内置版本",
                        value = archiveInfo?.let { info ->
                            @Suppress("DEPRECATION")
                            val code = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) info.longVersionCode else info.versionCode.toLong()
                            "${info.versionName ?: "1.0"} ($code)"
                        } ?: "1.0"
                    )
                    GgDivider()
                    GgSettingInfoRow(
                        icon = Icons.Rounded.Info,
                        title = "安装状态",
                        value = if (installed) "已安装，可直接启动" else "APK 已就绪，等待安装"
                    )
                }
            }

            item("apps_actions") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(Modifier.padding(16.dp)) {
                        Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                            RoseButton(
                                label = if (installed) "覆盖安装" else "安装 APK",
                                filled = true,
                                enabled = !installing,
                                modifier = Modifier.weight(1f)
                            ) {
                                installing = true
                                BundledApkStore.requestInstall(ctx, currentApp)
                                installing = false
                                installed = BundledApkStore.isInstalled(ctx, currentApp)
                            }
                            RoseButton(
                                label = "直接打开",
                                filled = false,
                                enabled = installed,
                                modifier = Modifier.weight(1f)
                            ) {
                                BundledApkStore.launch(ctx, currentApp)
                            }
                        }
                        if (ui.hasRootPermission) {
                            Spacer(Modifier.height(10.dp))
                            RoseButton(
                                label = if (installing) "正在安装…" else "Root 静默安装",
                                filled = false,
                                enabled = !installing,
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                installing = true
                                scope.launch {
                                    val (ok, detail) = withContext(Dispatchers.IO) {
                                        BundledApkStore.rootInstall(ctx, currentApp)
                                    }
                                    installing = false
                                    installed = BundledApkStore.isInstalled(ctx, currentApp)
                                    Session.toast(
                                        if (ok) "静默安装完成" else "静默安装失败：${detail.take(120)}"
                                    )
                                }
                            }
                        }
                        Spacer(Modifier.height(10.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                            RoseButton(
                                label = "应用详情",
                                filled = false,
                                modifier = Modifier.weight(1f)
                            ) {
                                val intent = Intent(
                                    Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                                    Uri.parse("package:${currentApp.packageName}")
                                ).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                                runCatching { ctx.startActivity(intent) }
                            }
                            RoseButton(
                                label = "卸载",
                                filled = false,
                                enabled = installed,
                                modifier = Modifier.weight(1f)
                            ) {
                                BundledApkStore.requestUninstall(ctx, currentApp)
                            }
                        }
                    }
                }
            }

            item("apps_tip") { GgSectionTitle("使用说明", fontSize = 13.5f, startPadding = GgSpacing.MdPlus) }
            item("apps_tip_card") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(Modifier.padding(horizontal = 18.dp, vertical = 14.dp)) {
                        TipLine("APK 已打包在应用内，无需联网下载；首次安装需允许“安装未知应用”。")
                        Spacer(Modifier.height(8.dp))
                        TipLine("安装完成后点击“直接打开”即可启动《${currentApp.displayName}》。")
                        Spacer(Modifier.height(8.dp))
                        TipLine("Root 环境可使用静默安装覆盖旧版本，普通环境会交给系统安装器处理。")
                    }
                }
            }
        }
    }
}

@Composable
private fun TipLine(text: String) {
    Row(verticalAlignment = Alignment.Top) {
        Box(
            modifier = Modifier
                .padding(top = 6.dp)
                .size(5.dp)
                .background(Rose.Primary.copy(alpha = 0.8f), CircleShape)
        )
        Spacer(Modifier.width(9.dp))
        Text(
            text = text,
            color = Rose.TextSecond,
            fontSize = fsp(11.5f),
            lineHeight = fsp(17f)
        )
    }
}
