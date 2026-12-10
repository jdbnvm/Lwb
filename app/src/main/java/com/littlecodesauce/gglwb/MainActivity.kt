package com.littlecodesauce.gglwb

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.BitmapFactory
import android.media.MediaPlayer
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.Settings
import android.view.Surface
import android.graphics.SurfaceTexture
import android.view.TextureView
import android.view.View
import android.view.ViewGroup
import androidx.activity.ComponentActivity
import androidx.activity.SystemBarStyle
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.FastOutSlowInEasing
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.scaleIn
import androidx.compose.animation.scaleOut
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.clickable
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.wrapContentSize
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Fill
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.compose.ui.zIndex
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.littlecodesauce.gglwb.R
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Sheet
import com.littlecodesauce.gglwb.core.Ui
import com.littlecodesauce.gglwb.data.AppIconCache
import com.littlecodesauce.gglwb.service.OverlayManager
import com.littlecodesauce.gglwb.service.OverlayState
import com.littlecodesauce.gglwb.ui.PanelScreen
import com.littlecodesauce.gglwb.ui.ToastBubble
import com.littlecodesauce.gglwb.ui.components.clickableLongPress
import com.littlecodesauce.gglwb.ui.components.ggGlassSurface
import com.littlecodesauce.gglwb.ui.home.HomeScreen
import com.littlecodesauce.gglwb.ui.home.PermissionSetupDialog
import com.littlecodesauce.gglwb.ui.sheet.SheetHost
import com.littlecodesauce.gglwb.ui.splash.CharityPosterSplash
import com.littlecodesauce.gglwb.ui.theme.DarkMode
import com.littlecodesauce.gglwb.ui.theme.GgNextTheme
import com.littlecodesauce.gglwb.ui.theme.LocalDynamicVideoBackground
import com.littlecodesauce.gglwb.ui.theme.Motion
import com.littlecodesauce.gglwb.ui.theme.Rose
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.withContext
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.roundToInt
import kotlin.math.sin
import kotlin.random.Random

/**
 * 主 Activity：
 * - 默认进入软件自身主页（包含启动悬浮球按钮与软件自身设置页：语言、主题、关于等）
 * - 点击悬浮球展开修改器界面 (PanelScreen) 时隐藏悬浮球；最小化收起面板后恢复显示悬浮球
 * - 长按悬浮球可展开原版 GG 风格的左右加减速变速条（`<<` `[G]` `>>` + 倍率显示）
 */
class MainActivity : ComponentActivity() {

    private var pendingOverlayStart = false
    private val permissionRefreshVersion = mutableIntStateOf(0)

    /** 请求当前分辨率下屏幕支持的最高刷新率；最终是否启用仍由系统功耗策略决定。 */
    private fun enableHighRefreshRate() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return
        runCatching {
            val display = display ?: return@runCatching
            val current = display.mode
            val best = display.supportedModes
                .filter { it.physicalWidth == current.physicalWidth && it.physicalHeight == current.physicalHeight }
                .maxByOrNull { it.refreshRate }
                ?: return@runCatching
            val params = window.attributes
            params.preferredDisplayModeId = best.modeId
            @Suppress("DEPRECATION")
            params.preferredRefreshRate = best.refreshRate
            window.attributes = params
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableHighRefreshRate()
        enableEdgeToEdge(
            statusBarStyle = SystemBarStyle.auto(
                android.graphics.Color.TRANSPARENT,
                android.graphics.Color.TRANSPARENT
            ),
            navigationBarStyle = SystemBarStyle.auto(
                android.graphics.Color.TRANSPARENT,
                android.graphics.Color.TRANSPARENT
            )
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            window.isNavigationBarContrastEnforced = false
            window.isStatusBarContrastEnforced = false
        }
        Session.init(application)

        if (intent?.getBooleanExtra(EXTRA_PANEL, false) == true && isPermissionSetupDone()) {
            Session.setFloatingBallVisible(true)
            Session.setPanelVisible(true)
        }

        setContent {
            GgNextTheme {
                val ui by Session.ui.collectAsStateWithLifecycle()
                val toast by Session.toastState.collectAsStateWithLifecycle()
                val overlayPermissionLauncher = rememberLauncherForActivityResult(
                    ActivityResultContracts.StartActivityForResult()
                ) {
                    permissionRefreshVersion.intValue++
                    if (pendingOverlayStart) {
                        pendingOverlayStart = false
                        if (OverlayManager.canDraw(applicationContext)) {
                            OverlayManager.start(applicationContext)
                        } else {
                            Session.toast("未授予悬浮窗权限，暂时无法启动悬浮窗")
                        }
                    }
                }
                val allFilesPermissionLauncher = rememberLauncherForActivityResult(
                    ActivityResultContracts.StartActivityForResult()
                ) {
                    permissionRefreshVersion.intValue++
                }
                val notificationPermissionLauncher = rememberLauncherForActivityResult(
                    ActivityResultContracts.RequestPermission()
                ) {
                    permissionRefreshVersion.intValue++
                }
                val systemDark = isSystemInDarkTheme()
                val isDark = when (ui.darkMode) {
                    DarkMode.DARK -> true
                    DarkMode.LIGHT -> false
                    DarkMode.FOLLOW -> systemDark
                }

                LaunchedEffect(isDark) {
                    val barStyle = if (isDark) {
                        SystemBarStyle.dark(android.graphics.Color.TRANSPARENT)
                    } else {
                        SystemBarStyle.light(
                            android.graphics.Color.TRANSPARENT,
                            android.graphics.Color.TRANSPARENT
                        )
                    }
                    enableEdgeToEdge(
                        statusBarStyle = barStyle,
                        navigationBarStyle = barStyle
                    )
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                        window.isNavigationBarContrastEnforced = false
                        window.isStatusBarContrastEnforced = false
                    }
                }

                var splashStage by remember {
                    mutableStateOf(if (savedInstanceState == null) SplashStage.ANIM else SplashStage.NONE)
                }
                // 记录最后一个非 NONE 阶段，确保进入主页的溶解动画期间海报仍可见
                var lastSplashStage by remember {
                    mutableStateOf(if (savedInstanceState == null) SplashStage.ANIM else SplashStage.NONE)
                }
                LaunchedEffect(splashStage) {
                    if (splashStage != SplashStage.NONE) lastSplashStage = splashStage
                }

                val customBackgroundPath = ui.settings["custom_background_path"]
                    ?.takeIf { it.isNotBlank() && java.io.File(it).isFile }
                val customVideoPath = ui.settings["custom_video_background_path"]
                    ?.takeIf { it.isNotBlank() && java.io.File(it).isFile }
                val dynamicVideoBackground = customBackgroundPath == null &&
                    ui.settings["dynamic_video_background"] != "0"
                val mediaBackground = dynamicVideoBackground || customBackgroundPath != null
                val starMoonEffects = ui.settings["star_moon_effects"] == "1"
                CompositionLocalProvider(LocalDynamicVideoBackground provides mediaBackground) {
                    StarMoonClickEffects(
                        enabled = starMoonEffects,
                        modifier = Modifier.fillMaxSize()
                    ) {
                    Box(
                        Modifier
                            .fillMaxSize()
                            .then(if (mediaBackground) Modifier.background(Rose.Surface) else Modifier)
                    ) {
                        customBackgroundPath?.let { path ->
                            CustomImageBackground(path = path, modifier = Modifier.fillMaxSize())
                            Box(Modifier.fillMaxSize().background(Color.Black.copy(alpha = 0.30f)))
                        }
                        if (dynamicVideoBackground) {
                            DynamicVideoBackground(customPath = customVideoPath, modifier = Modifier.fillMaxSize())
                            Box(Modifier.fillMaxSize().background(Color.Black.copy(alpha = 0.30f)))
                        }
                        HomeScreen(
                        ui = ui,
                        onStartOverlay = {
                            if (OverlayManager.canDraw(applicationContext)) {
                                OverlayManager.start(applicationContext)
                            } else {
                                pendingOverlayStart = true
                                Session.toast("启动悬浮窗需要系统悬浮窗权限")
                                runCatching {
                                    overlayPermissionLauncher.launch(
                                        Intent(
                                            Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                                            Uri.parse("package:$packageName")
                                        )
                                    )
                                }.onFailure {
                                    pendingOverlayStart = false
                                    Session.toast("无法打开系统悬浮窗授权页")
                                }
                            }
                        },
                        onStopOverlay = {
                            OverlayManager.stop(applicationContext)
                        }
                    )

                    val showInActivityPanel = ui.panelVisible && !OverlayState.panelAttachedToWindow
                    AnimatedVisibility(
                        visible = showInActivityPanel,
                        enter = fadeIn(tween(180)) + scaleIn(tween(180), initialScale = 0.94f),
                        exit = fadeOut(tween(140)) + scaleOut(tween(140), targetScale = 0.96f),
                        modifier = Modifier.fillMaxSize().zIndex(10f)
                    ) {
                        PanelScreen(
                            ui = ui,
                            onNav = Session::selectTab,
                            onMenu = { Session.openSheet(Sheet.TOOLBAR_ORDER) },
                            onMinimize = {
                                Session.minimize()
                            }
                        )
                    }

                    if (!showInActivityPanel) {
                        SheetHost(ui)
                        toast?.let { msg ->
                            ToastBubble(msg) { Session.consumeToast() }
                        }
                    }

                    val overlayGrantedNow = hasOverlayPermission()
                    val allFilesGrantedNow = hasAllFilesPermission()
                    val notificationGrantedNow = hasNotificationPermission()
                    val allPermissionsGranted = overlayGrantedNow && allFilesGrantedNow && notificationGrantedNow

                    val showFallbackBall = ui.settings["permission_setup_v1_done"] == "1" &&
                        allPermissionsGranted &&
                        OverlayManager.canDraw(applicationContext) &&
                        ui.floatingBallVisible &&
                        !ui.panelVisible &&
                        !OverlayState.ballAttachedToWindow &&
                        !OverlayState.running
                    if (showFallbackBall) {
                        InAppFloatingBall(
                            ui = ui,
                            onClick = { Session.setPanelVisible(true) },
                            onLongPress = { Session.toggleSpeedBar() }
                        )
                    }

                    if (splashStage == SplashStage.NONE && ui.settingsLoaded &&
                        (ui.settings["permission_setup_v1_done"] != "1" || !allPermissionsGranted)
                    ) {
                        PermissionSetupDialog(
                            refreshVersion = permissionRefreshVersion.intValue,
                            hasRootPermission = ui.hasRootPermission,
                            overlayGranted = overlayGrantedNow,
                            allFilesGranted = allFilesGrantedNow,
                            notificationGranted = notificationGrantedNow,
                            onRequestOverlay = {
                                pendingOverlayStart = false
                                runCatching {
                                    overlayPermissionLauncher.launch(
                                        Intent(
                                            Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                                            Uri.parse("package:$packageName")
                                        )
                                    )
                                }.onFailure {
                                    Session.toast("无法打开系统悬浮窗授权页")
                                }
                            },
                            onRequestAllFiles = {
                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                                    runCatching {
                                        allFilesPermissionLauncher.launch(
                                            Intent(
                                                Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                                                Uri.parse("package:$packageName")
                                            )
                                        )
                                    }.onFailure {
                                        runCatching {
                                            allFilesPermissionLauncher.launch(
                                                Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION)
                                            )
                                        }.onFailure {
                                            Session.toast("无法打开所有文件访问授权页")
                                        }
                                    }
                                }
                            },
                            onRequestNotifications = {
                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                                    notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
                                }
                            },
                            onRefreshRoot = {
                                Session.refreshRootStatus(promptIfMissing = true)
                            },
                            onComplete = {
                                if (allPermissionsGranted) {
                                    Session.setSetting("permission_setup_v1_done", "1")
                                } else {
                                    Session.toast("请先授予全部权限后再进入")
                                }
                            }
                        )
                    }

                    AnimatedVisibility(
                        visible = splashStage != SplashStage.NONE,
                        enter = fadeIn(tween(1)),
                        exit = fadeOut(tween(520)),
                        modifier = Modifier.fillMaxSize().zIndex(100f)
                    ) {
                        Box(Modifier.fillMaxSize().background(Color.Black)) {
                            when (lastSplashStage) {
                                SplashStage.ANIM ->
                                    SadEyeSplash(onFinished = { splashStage = SplashStage.POSTER })
                                SplashStage.POSTER ->
                                    CharityPosterSplash(onFinished = { splashStage = SplashStage.NONE })
                                SplashStage.NONE ->
                                    Spacer(Modifier.fillMaxSize())
                            }
                        }
                    }
                    }
                    }
                }
            }
        }
    }

    override fun onResume() {
        super.onResume()
        permissionRefreshVersion.intValue++
        val st = Session.ui.value
        if (isPermissionSetupDone() && st.floatingBallVisible &&
            OverlayManager.canDraw(applicationContext) && !OverlayState.running
        ) {
            OverlayManager.start(applicationContext)
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.getBooleanExtra(EXTRA_PANEL, false) && isPermissionSetupDone()) {
            Session.setFloatingBallVisible(true)
            Session.setPanelVisible(true)
        }
    }

    private fun hasOverlayPermission(): Boolean = Settings.canDrawOverlays(this)

    private fun hasAllFilesPermission(): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.R || Environment.isExternalStorageManager()

    private fun hasNotificationPermission(): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED

    private fun isPermissionSetupDone(): Boolean =
        Session.ui.value.settings["permission_setup_v1_done"] == "1" &&
            hasOverlayPermission() && hasAllFilesPermission() && hasNotificationPermission()

    companion object {
        const val EXTRA_PANEL = "open_panel"
    }
}

@Composable
fun CustomImageBackground(path: String, modifier: Modifier = Modifier) {
    var image by remember(path) { mutableStateOf<ImageBitmap?>(null) }
    LaunchedEffect(path) {
        val loaded = withContext(Dispatchers.IO) {
            runCatching {
                val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
                BitmapFactory.decodeFile(path, bounds)
                var sampleSize = 1
                val maxDimension = maxOf(bounds.outWidth, bounds.outHeight)
                while (maxDimension / (sampleSize * 2) >= 2048) sampleSize *= 2
                val options = BitmapFactory.Options().apply { inSampleSize = sampleSize }
                BitmapFactory.decodeFile(path, options)?.asImageBitmap()
            }.getOrNull()
        }
        image = loaded
    }
    image?.let {
        Image(
            bitmap = it,
            contentDescription = null,
            modifier = modifier,
            contentScale = ContentScale.Crop
        )
    }
}

@Composable
private fun DynamicVideoBackground(customPath: String? = null, modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val lifecycleOwner = LocalLifecycleOwner.current
    val textureView = remember {
        TextureView(context).apply {
            layoutParams = ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
            )
            isClickable = false
            isFocusable = false
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
        }
    }

    // 每次进入随机挑选一个内置视频作为本次固定背景（进入后不再切换）
    val initialVideoIndex = remember { Random.nextInt(0, 2) }

    DisposableEffect(textureView, lifecycleOwner, customPath) {
        val player = MediaPlayer()
        val customVideo = customPath?.takeIf { it.isNotBlank() && java.io.File(it).isFile }
        val builtInVideos = listOf(
            R.raw.dynamic_theme,
            R.raw.dynamic_theme_wind_chimes
        )
        var builtInIndex = initialVideoIndex.coerceIn(0, builtInVideos.lastIndex)
        val failedBuiltIns = mutableSetOf<Int>()
        var videoSurface: Surface? = null
        var prepared = false
        val handler = android.os.Handler(android.os.Looper.getMainLooper())

        fun syncPlayback() {
            runCatching {
                val shouldPlay = prepared && videoSurface != null &&
                    lifecycleOwner.lifecycle.currentState.isAtLeast(Lifecycle.State.RESUMED)
                if (shouldPlay) {
                    if (!player.isPlaying) player.start()
                } else if (prepared && player.isPlaying) {
                    player.pause()
                }
            }
        }

        fun updateVideoTransform() {
            runCatching {
                val viewWidth = textureView.width.toFloat()
                val viewHeight = textureView.height.toFloat()
                val videoWidth = player.videoWidth.toFloat()
                val videoHeight = player.videoHeight.toFloat()
                if (viewWidth <= 0f || viewHeight <= 0f || videoWidth <= 0f || videoHeight <= 0f) {
                    return@runCatching
                }
                val scale = maxOf(viewWidth / videoWidth, viewHeight / videoHeight)
                val matrix = android.graphics.Matrix()
                matrix.setScale(
                    videoWidth * scale / viewWidth,
                    videoHeight * scale / viewHeight,
                    viewWidth / 2f,
                    viewHeight / 2f
                )
                textureView.setTransform(matrix)
            }
        }

        fun prepareCurrent(): Boolean {
            prepared = false
            return runCatching {
                player.reset()
                player.setSurface(videoSurface)
                player.setVolume(0f, 0f)
                // 本次进入固定播放同一个视频并循环，不做轮换
                player.isLooping = true
                if (customVideo != null) {
                    player.setDataSource(customVideo)
                } else {
                    player.setDataSource(
                        context,
                        Uri.parse("android.resource://${context.packageName}/${builtInVideos[builtInIndex]}")
                    )
                }
                player.prepareAsync()
            }.isSuccess
        }

        fun playNextBuiltIn(markCurrentFailed: Boolean) {
            if (customVideo != null) return
            if (markCurrentFailed) failedBuiltIns += builtInIndex
            repeat(builtInVideos.size) {
                builtInIndex = (builtInIndex + 1) % builtInVideos.size
                if (builtInIndex !in failedBuiltIns) {
                    if (prepareCurrent()) return
                    failedBuiltIns += builtInIndex
                }
            }
        }

        val lifecycleObserver = LifecycleEventObserver { _, event ->
            if (event == Lifecycle.Event.ON_RESUME || event == Lifecycle.Event.ON_PAUSE ||
                event == Lifecycle.Event.ON_STOP
            ) {
                syncPlayback()
            }
        }

        textureView.surfaceTextureListener = object : TextureView.SurfaceTextureListener {
            override fun onSurfaceTextureAvailable(surfaceTexture: SurfaceTexture, width: Int, height: Int) {
                videoSurface?.release()
                videoSurface = Surface(surfaceTexture)
                runCatching { player.setSurface(videoSurface) }
                updateVideoTransform()
                syncPlayback()
            }

            override fun onSurfaceTextureSizeChanged(surfaceTexture: SurfaceTexture, width: Int, height: Int) {
                updateVideoTransform()
            }

            override fun onSurfaceTextureDestroyed(surfaceTexture: SurfaceTexture): Boolean {
                runCatching { player.setSurface(null) }
                videoSurface?.release()
                videoSurface = null
                syncPlayback()
                return true
            }

            override fun onSurfaceTextureUpdated(surfaceTexture: SurfaceTexture) = Unit
        }

        player.setOnPreparedListener {
            prepared = true
            updateVideoTransform()
            syncPlayback()
        }
        player.setOnCompletionListener {
            // 循环播放，固定背景不切换；仅清理失败标记
            if (customVideo == null) failedBuiltIns.clear()
        }
        player.setOnErrorListener { _, _, _ ->
            prepared = false
            if (customVideo == null) playNextBuiltIn(markCurrentFailed = true)
            true
        }
        lifecycleOwner.lifecycle.addObserver(lifecycleObserver)
        if (!prepareCurrent() && customVideo == null) {
            playNextBuiltIn(markCurrentFailed = true)
        }

        onDispose {
            handler.removeCallbacksAndMessages(null)
            lifecycleOwner.lifecycle.removeObserver(lifecycleObserver)
            textureView.surfaceTextureListener = null
            player.setOnPreparedListener(null)
            player.setOnCompletionListener(null)
            player.setOnErrorListener(null)
            runCatching { player.setSurface(null) }
            runCatching { player.release() }
            videoSurface?.release()
            videoSurface = null
        }
    }

    AndroidView(factory = { textureView }, modifier = modifier)
}

private class StarMoonBurst(
    val id: Long,
    val origin: Offset,
    val particles: List<StarMoonParticle>
) {
    val progress = Animatable(0f)
}

private data class StarMoonParticle(
    val angle: Float,
    val distance: Float,
    val size: Float,
    val rotation: Float,
    val moon: Boolean,
    val color: Color
)

@Composable
private fun StarMoonClickEffects(
    enabled: Boolean,
    modifier: Modifier = Modifier,
    content: @Composable () -> Unit
) {
    val bursts = remember { mutableStateListOf<StarMoonBurst>() }
    val nextBurstId = remember { longArrayOf(0L) }
    val density = LocalDensity.current
    val baseTravel = with(density) { 72.dp.toPx() }

    LaunchedEffect(enabled) {
        if (!enabled) bursts.clear()
    }

    val tapObserver = if (enabled) {
        Modifier.pointerInput(baseTravel) {
            awaitEachGesture {
                val down = awaitFirstDown(
                    requireUnconsumed = false,
                    pass = PointerEventPass.Initial
                )
                val id = ++nextBurstId[0]
                val random = Random(id.toInt())
                val particles = List(12) { index ->
                    StarMoonParticle(
                        angle = random.nextFloat() * (2f * PI.toFloat()),
                        distance = baseTravel * (0.55f + random.nextFloat() * 0.75f),
                        size = with(density) { (4.5f + random.nextFloat() * 5.5f).dp.toPx() },
                        rotation = random.nextFloat() * 360f,
                        moon = index % 4 == 0,
                        color = when (random.nextInt(4)) {
                            0 -> Rose.Primary
                            1 -> Rose.Yellow
                            2 -> Color(0xFFFFE8A3)
                            else -> Color(0xFFBFE7FF)
                        }
                    )
                }
                if (bursts.size >= 12) bursts.removeAt(0)
                bursts += StarMoonBurst(id, down.position, particles)
            }
        }
    } else {
        Modifier
    }

    Box(modifier.then(tapObserver)) {
        content()
        if (enabled) {
        bursts.forEach { burst ->
            LaunchedEffect(burst.id) {
                burst.progress.animateTo(
                    targetValue = 1f,
                    animationSpec = tween(durationMillis = 720, easing = FastOutSlowInEasing)
                )
                bursts.remove(burst)
            }
        }

        Canvas(Modifier.fillMaxSize()) {
            bursts.forEach { burst ->
                val progress = burst.progress.value
                val travel = 1f - (1f - progress) * (1f - progress)
                val alpha = (1f - progress).coerceIn(0f, 1f)
                burst.particles.forEach { particle ->
                    val enterScale = (progress / 0.14f).coerceIn(0f, 1f)
                    val radius = particle.size * enterScale * (1f - progress * 0.22f)
                    if (radius > 0f && alpha > 0f) {
                        val center = burst.origin + Offset(
                            x = cos(particle.angle) * particle.distance * travel,
                            y = sin(particle.angle) * particle.distance * travel + 18.dp.toPx() * progress * progress
                        )
                        val path = if (particle.moon) crescentPath(radius) else starPath(radius)
                        withTransform({
                            translate(center.x, center.y)
                            rotate(particle.rotation + progress * 90f, Offset.Zero)
                        }) {
                            drawCircle(
                                color = particle.color.copy(alpha = alpha * 0.12f),
                                radius = radius * 1.7f
                            )
                            drawPath(
                                path = path,
                                color = particle.color.copy(alpha = alpha * 0.95f)
                            )
                        }
                    }
                }
            }
        }
        }
    }
}

private fun starPath(radius: Float): Path = Path().apply {
    for (point in 0 until 10) {
        val angle = -PI.toFloat() / 2f + point * PI.toFloat() / 5f
        val pointRadius = if (point % 2 == 0) radius else radius * 0.44f
        val x = cos(angle) * pointRadius
        val y = sin(angle) * pointRadius
        if (point == 0) moveTo(x, y) else lineTo(x, y)
    }
    close()
}

private fun crescentPath(radius: Float): Path = Path().apply {
    moveTo(radius * 0.35f, -radius)
    cubicTo(
        -radius * 0.95f, -radius * 0.92f,
        -radius * 1.12f, radius * 0.82f,
        radius * 0.25f, radius
    )
    cubicTo(
        -radius * 0.35f, radius * 0.52f,
        -radius * 0.35f, -radius * 0.52f,
        radius * 0.35f, -radius
    )
    close()
}

private fun splashPhase(progress: Float, start: Float, end: Float): Float =
    FastOutSlowInEasing.transform(((progress - start) / (end - start)).coerceIn(0f, 1f))

private enum class SplashStage { ANIM, POSTER, NONE }

@Composable
private fun SadEyeSplash(onFinished: () -> Unit) {
    val timeline = remember { Animatable(0f) }
    var completionSent by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) {
        timeline.animateTo(1f, animationSpec = tween(3600, easing = LinearEasing))
        if (!completionSent) {
            completionSent = true
            onFinished()
        }
    }
    BackHandler(enabled = true) { }

    val progress = timeline.value
    val reveal = splashPhase(progress, 0.02f, 0.32f)
    val blink = splashPhase(progress, 0.69f, 0.77f) * (1f - splashPhase(progress, 0.79f, 0.87f))
    // 彩蛋：多数启动只有眼睛；偶尔落下一滴泪，偶尔露出愤怒神情，均为随机触发。
    val easterEggVariant = remember { listOf(0, 0, 0, 0, 0, 0, 1, 2).random(Random) }
    val tearProgress = if (easterEggVariant == 1) splashPhase(progress, 0.43f, 0.91f) else 0f
    val angry = easterEggVariant == 2
    val exitAlpha = 1f - splashPhase(progress, 0.91f, 1f)

    Box(
        Modifier
            .fillMaxSize()
            .background(Brush.verticalGradient(listOf(Color(0xFF10131B), Color(0xFF020306))))
            .graphicsLayer { alpha = exitAlpha }
            .pointerInput(Unit) { detectTapGestures { } }
    ) {
        Canvas(Modifier.fillMaxSize().graphicsLayer { alpha = reveal }) {
            val eyeCenter = Offset(size.width / 2f, size.height * 0.43f)
            val eyeWidth = size.width * 0.72f
            val eyeHeight = eyeWidth * 0.31f
            val eyeRect = Rect(
                eyeCenter.x - eyeWidth / 2f, eyeCenter.y - eyeHeight / 2f,
                eyeCenter.x + eyeWidth / 2f, eyeCenter.y + eyeHeight / 2f
            )
            drawCircle(
                brush = Brush.radialGradient(
                    listOf(Color(0xFF667894).copy(alpha = 0.16f), Color.Transparent),
                    center = eyeCenter, radius = eyeWidth * 0.72f
                ),
                center = eyeCenter, radius = eyeWidth * 0.72f
            )
            val eyePath = Path().apply {
                moveTo(eyeRect.left, eyeCenter.y)
                quadraticBezierTo(eyeCenter.x, eyeRect.top - eyeHeight * 0.16f, eyeRect.right, eyeCenter.y)
                quadraticBezierTo(eyeCenter.x, eyeRect.bottom + eyeHeight * 0.20f, eyeRect.left, eyeCenter.y)
                close()
            }
            drawPath(
                eyePath,
                brush = Brush.verticalGradient(
                    listOf(Color(0xFF78808B), Color(0xFF272E39)),
                    startY = eyeRect.top, endY = eyeRect.bottom
                )
            )
            val irisRadius = eyeHeight * 0.43f
            drawCircle(Color(0xFF11151D), irisRadius * 1.16f, eyeCenter)
            drawCircle(
                brush = Brush.radialGradient(
                    listOf(Color(0xFF8796AC), Color(0xFF344154), Color(0xFF10141B)),
                    center = eyeCenter, radius = irisRadius
                ),
                radius = irisRadius, center = eyeCenter
            )
            drawCircle(Color(0xFF030407), irisRadius * 0.49f, eyeCenter)
            drawCircle(
                Color.White.copy(alpha = 0.70f), irisRadius * 0.16f,
                eyeCenter + Offset(-irisRadius * 0.28f, -irisRadius * 0.32f)
            )
            drawPath(eyePath, Color(0xFF030407).copy(alpha = blink), style = Fill)
            drawArc(
                color = Color(0xFF050609), startAngle = 190f, sweepAngle = 160f, useCenter = false,
                topLeft = eyeRect.topLeft, size = eyeRect.size, style = Stroke(8.dp.toPx())
            )
            drawArc(
                color = Color(0xFF4A5363).copy(alpha = 0.8f), startAngle = 10f, sweepAngle = 160f, useCenter = false,
                topLeft = eyeRect.topLeft, size = eyeRect.size, style = Stroke(3.dp.toPx())
            )
            if (angry) {
                // 愤怒彩蛋：瞳孔泛红，眼睛上方压出两道内低外高的眉线。
                drawCircle(
                    brush = Brush.radialGradient(
                        listOf(Color(0xFFFF3B3B).copy(alpha = 0.26f), Color.Transparent),
                        center = eyeCenter, radius = irisRadius * 1.5f
                    ),
                    radius = irisRadius * 1.5f, center = eyeCenter
                )
                val browColor = Color(0xFF1A0708)
                drawLine(
                    color = browColor,
                    start = Offset(eyeRect.left + eyeWidth * 0.03f, eyeRect.top - eyeHeight * 0.30f),
                    end = Offset(eyeCenter.x - eyeWidth * 0.10f, eyeRect.top + eyeHeight * 0.06f),
                    strokeWidth = 10.dp.toPx(),
                    cap = androidx.compose.ui.graphics.StrokeCap.Round
                )
                drawLine(
                    color = browColor,
                    start = Offset(eyeRect.right - eyeWidth * 0.03f, eyeRect.top - eyeHeight * 0.30f),
                    end = Offset(eyeCenter.x + eyeWidth * 0.10f, eyeRect.top + eyeHeight * 0.06f),
                    strokeWidth = 10.dp.toPx(),
                    cap = androidx.compose.ui.graphics.StrokeCap.Round
                )
            }
            if (tearProgress > 0f) {
                val tearX = eyeCenter.x + eyeWidth * 0.27f
                val tearY = eyeCenter.y + eyeHeight * 0.26f + tearProgress * eyeHeight * 2.3f
                drawCircle(
                    brush = Brush.radialGradient(
                        listOf(Color(0xFFD6E7FF).copy(alpha = 0.85f * (1f - tearProgress * 0.65f)), Color.Transparent),
                        center = Offset(tearX, tearY), radius = 18.dp.toPx()
                    ),
                    center = Offset(tearX, tearY), radius = 18.dp.toPx()
                )
            }
        }
        Text(
            text = "Lwb",
            modifier = Modifier
                .align(Alignment.Center)
                .offset(y = 128.dp)
                .graphicsLayer {
                    alpha = splashPhase(progress, 0.18f, 0.48f)
                    translationY = 18f * (1f - reveal)
                },
            color = Color(0xFFE4E7ED),
            fontSize = 48.sp,
            fontFamily = FontFamily.Serif,
            fontWeight = FontWeight.Normal,
            letterSpacing = 5.sp
        )
    }
}

@Composable
private fun GgNextSplash(onFinished: () -> Unit) {
    val timeline = remember { Animatable(0f) }
    var completionSent by remember { mutableStateOf(false) }

    LaunchedEffect(Unit) {
        timeline.animateTo(1f, animationSpec = tween(3000, easing = LinearEasing))
        if (!completionSent) {
            completionSent = true
            onFinished()
        }
    }
    BackHandler(enabled = true) { }

    val progress = timeline.value
    val enterProgress = splashPhase(progress, 0f, 0.30f)
    val nameProgress = splashPhase(progress, 0.26f, 0.58f)
    val exitAlpha = 1f - splashPhase(progress, 0.88f, 1f)
    val cyan = Color(0xFFC6FF5E)
    val blue = Color(0xFF69D89B)

    Box(
        modifier = Modifier
            .fillMaxSize()
            .graphicsLayer { alpha = exitAlpha }
            .background(
                Brush.verticalGradient(
                    listOf(Color(0xFF0B100D), Color(0xFF050806))
                )
            )
            .pointerInput(Unit) { detectTapGestures { } }
    ) {
        Canvas(
            Modifier
                .fillMaxSize()
                .graphicsLayer { alpha = enterProgress }
        ) {
            val center = Offset(size.width / 2f, size.height / 2f)
            val radius = minOf(size.width, size.height) * 0.27f
            val orbitWidth = radius * 2.65f
            val orbitHeight = radius * 1.12f
            val orbitTopLeft = Offset(
                center.x - orbitWidth / 2f,
                center.y - orbitHeight / 2f
            )
            val orbitSize = Size(orbitWidth, orbitHeight)
            val warmProgress = splashPhase(progress, 0.58f, 0.94f)

            // 参考视频的冷暖变化：后段从金属冷色过渡为公益暖光。
            if (warmProgress > 0f) {
                drawCircle(
                    brush = Brush.radialGradient(
                        colors = listOf(
                            Color(0xFFFFB86B).copy(alpha = 0.20f * warmProgress),
                            Color.Transparent
                        ),
                        center = center,
                        radius = radius * 2.1f
                    ),
                    radius = radius * 2.1f,
                    center = center
                )
            }

            // 多层金属环：暗色厚度、银色主体和细高光同步缓慢旋转，形成 3D 质感。
            withTransform({ rotate(degrees = -28f + progress * 105f, pivot = center) }) {
                drawArc(
                    color = Color(0xFF020403).copy(alpha = 0.72f),
                    startAngle = 8f,
                    sweepAngle = 318f,
                    useCenter = false,
                    topLeft = orbitTopLeft + Offset(0f, 9.dp.toPx()),
                    size = orbitSize,
                    style = Stroke(width = 15.dp.toPx())
                )
                drawArc(
                    brush = Brush.sweepGradient(
                        listOf(
                            Color(0xFF27322F), Color(0xFFE2E9E6),
                            Color(0xFF66736E), Color(0xFFF1F5F3), Color(0xFF27322F)
                        ),
                        center = center
                    ),
                    startAngle = 8f,
                    sweepAngle = 318f,
                    useCenter = false,
                    topLeft = orbitTopLeft,
                    size = orbitSize,
                    style = Stroke(width = 9.dp.toPx())
                )
                drawArc(
                    color = Color.White.copy(alpha = 0.48f),
                    startAngle = 202f,
                    sweepAngle = 82f,
                    useCenter = false,
                    topLeft = orbitTopLeft,
                    size = orbitSize,
                    style = Stroke(width = 1.2.dp.toPx())
                )
            }

            drawCircle(
                brush = Brush.radialGradient(
                    colors = listOf(cyan.copy(alpha = 0.11f), Color.Transparent),
                    center = center,
                    radius = radius * 1.8f
                ),
                radius = radius * 1.8f,
                center = center
            )
            drawCircle(
                color = Color(0xFF9DB39F).copy(alpha = 0.14f),
                radius = radius * 0.72f,
                center = center,
                style = Stroke(width = 1.dp.toPx())
            )

            withTransform({ rotate(degrees = -20f, pivot = center) }) {
                drawArc(
                    color = Color(0xFF6F8872).copy(alpha = 0.30f),
                    startAngle = 0f,
                    sweepAngle = 360f,
                    useCenter = false,
                    topLeft = orbitTopLeft,
                    size = orbitSize,
                    style = Stroke(width = 1.dp.toPx())
                )
                drawArc(
                    color = cyan.copy(alpha = 0.85f),
                    startAngle = -80f + progress * 300f,
                    sweepAngle = 72f,
                    useCenter = false,
                    topLeft = orbitTopLeft,
                    size = orbitSize,
                    style = Stroke(width = 1.8.dp.toPx())
                )

                val angle = (progress * 2f * PI - PI / 2f).toFloat()
                val lightPoint = Offset(
                    center.x + cos(angle) * orbitWidth / 2f,
                    center.y + sin(angle) * orbitHeight / 2f
                )
                drawCircle(
                    color = cyan.copy(alpha = 0.12f),
                    radius = 14.dp.toPx(),
                    center = lightPoint
                )
                drawCircle(
                    color = cyan.copy(alpha = 0.34f),
                    radius = 7.dp.toPx(),
                    center = lightPoint
                )
                drawCircle(
                    color = Color(0xFFF4FFE8),
                    radius = 2.8.dp.toPx(),
                    center = lightPoint
                )
            }

            withTransform({ rotate(degrees = 32f + progress * 45f, pivot = center) }) {
                val secondaryWidth = radius * 2.1f
                val secondaryHeight = radius * 0.86f
                val secondaryTopLeft = Offset(
                    center.x - secondaryWidth / 2f,
                    center.y - secondaryHeight / 2f
                )
                val secondarySize = Size(secondaryWidth, secondaryHeight)
                drawArc(
                    color = blue.copy(alpha = 0.30f),
                    startAngle = 35f,
                    sweepAngle = 250f,
                    useCenter = false,
                    topLeft = secondaryTopLeft,
                    size = secondarySize,
                    style = Stroke(width = 0.8.dp.toPx())
                )

                val angle = ((1f - progress) * 2f * PI + PI * 0.35).toFloat()
                val lightPoint = Offset(
                    center.x + cos(angle) * secondaryWidth / 2f,
                    center.y + sin(angle) * secondaryHeight / 2f
                )
                drawCircle(
                    color = blue.copy(alpha = 0.16f),
                    radius = 9.dp.toPx(),
                    center = lightPoint
                )
                drawCircle(
                    color = Color(0xFFD7FFEB),
                    radius = 2.2.dp.toPx(),
                    center = lightPoint
                )
            }
        }

        Text(
            text = "GGLwb",
            modifier = Modifier
                .align(Alignment.Center)
                .graphicsLayer {
                    alpha = enterProgress
                    translationY = 14f * (1f - enterProgress)
                    scaleX = 0.92f + 0.08f * enterProgress
                    scaleY = scaleX
                },
            color = Color(0xFFF1F6EF),
            fontSize = 44.sp,
            fontWeight = FontWeight.Bold,
            letterSpacing = 3.sp
        )
        Text(
            text = "公益宣传 · 让科技有温度",
            modifier = Modifier
                .align(Alignment.Center)
                .offset(y = 54.dp)
                .graphicsLayer { alpha = nameProgress },
            color = Color(0xFFFFD2A1).copy(alpha = 0.88f),
            fontSize = 12.sp,
            fontWeight = FontWeight.Medium,
            letterSpacing = 2.sp
        )
        Text(
            text = "梁文博 · 公益宣传",
            modifier = Modifier
                .align(Alignment.BottomCenter)
                .padding(bottom = 44.dp)
                .graphicsLayer {
                    alpha = nameProgress
                    translationY = 12f * (1f - nameProgress)
                },
            color = Color(0xFF9DAC9E),
            fontSize = 13.sp,
            fontWeight = FontWeight.Medium,
            letterSpacing = 4.sp
        )
    }
}

/**
 * 应用内悬浮球（同时支持短按打开面板、长按呼出原版 GG 变速调节栏 `<< [G] >>`）
 */
@Composable
private fun InAppFloatingBall(
    ui: Ui,
    onClick: () -> Unit,
    onLongPress: () -> Unit
) {
    var offsetX by remember { mutableFloatStateOf(36f) }
    var offsetY by remember { mutableFloatStateOf(420f) }
    var pressed by remember { mutableStateOf(false) }
    val scale by animateFloatAsState(if (pressed) 0.9f else 1f, Motion.Fast, label = "ballScale")
    val sizeDp = (ui.settings["icons_size"]?.toIntOrNull() ?: 48).coerceIn(32, 80).dp

    Box(
        Modifier
            .fillMaxSize()
            .zIndex(50f)
    ) {
        Column(
            modifier = Modifier
                .offset { IntOffset(offsetX.roundToInt(), offsetY.roundToInt()) }
                .wrapContentSize(unbounded = true)
                .pointerInput(Unit) {
                    detectDragGestures { change, dragAmount ->
                        change.consume()
                        offsetX = (offsetX + dragAmount.x).coerceAtLeast(0f)
                        offsetY = (offsetY + dragAmount.y).coerceAtLeast(48f)
                    }
                },
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(5.dp)
            ) {
                if (ui.speedBarExpanded) {
                    Box(
                        Modifier
                            .size(38.dp)
                            .clip(CircleShape)
                            .background(Rose.CardHigh.copy(alpha = 0.96f))
                            .border(1.dp, Rose.Primary.copy(alpha = 0.65f), CircleShape)
                            .clickableLongPress(
                                onClick = { Session.stepSpeed(false) },
                                onLongPress = { Session.resetSpeed() }
                            ),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = "<<",
                            color = Rose.Text,
                            fontSize = 14.sp,
                            fontWeight = FontWeight.Bold,
                            maxLines = 1
                        )
                    }
                }

                val ctx = LocalContext.current
                val targetProc = ui.target
                val targetBmp = remember(targetProc?.packageName, targetProc?.apkPath, targetProc?.uid) {
                    if (targetProc != null) {
                        AppIconCache.get(ctx, targetProc.packageName, targetProc.apkPath, targetProc.uid)
                    } else null
                }
                val selfBmp = remember { AppIconCache.get(ctx, ctx.packageName) }
                val shownBmp = targetBmp ?: selfBmp
                val ballBg = if (Rose.IsDark) Color(0xEE151E18) else Color(0xEEFCFEF9)
                Box(
                    Modifier
                        .size(sizeDp)
                        .scale(scale)
                        .ggGlassSurface(
                            shape = CircleShape,
                            baseColor = ballBg,
                            borderColor = Rose.Primary,
                            borderWidth = 2.dp,
                            respectBgOpacity = true,
                            bgOpacityScale = 0.94f,
                            accentColor = Rose.Primary,
                            highlightStrength = 1.25f
                        )
                        .pointerInput(Unit) {
                            detectTapGestures(
                                onPress = {
                                    pressed = true
                                    tryAwaitRelease()
                                    pressed = false
                                },
                                onTap = { onClick() },
                                onLongPress = { onLongPress() }
                            )
                        },
                    contentAlignment = Alignment.Center
                ) {
                    if (shownBmp != null) {
                        Image(
                            bitmap = shownBmp,
                            contentDescription = targetProc?.label ?: "GGLwb",
                            contentScale = ContentScale.Crop,
                            modifier = Modifier
                                .fillMaxSize()
                                .padding(2.5.dp)
                                .clip(CircleShape)
                        )
                    } else {
                        Box(
                            Modifier
                                .size(sizeDp * 0.46f)
                                .border(2.dp, Rose.Primary, CircleShape),
                            contentAlignment = Alignment.Center
                        ) {
                            Box(
                                Modifier
                                    .size(sizeDp * 0.13f)
                                    .background(Rose.Primary, CircleShape)
                            )
                        }
                    }
                }

                if (ui.speedBarExpanded) {
                    Box(
                        Modifier
                            .size(38.dp)
                            .clip(CircleShape)
                            .background(Rose.CardHigh.copy(alpha = 0.96f))
                            .border(1.dp, Rose.Primary.copy(alpha = 0.65f), CircleShape)
                            .clickableLongPress(
                                onClick = { Session.stepSpeed(true) },
                                onLongPress = { Session.setSpeedBarExpanded(false) }
                            ),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = ">>",
                            color = Rose.Text,
                            fontSize = 14.sp,
                            fontWeight = FontWeight.Bold,
                            maxLines = 1
                        )
                    }
                }
            }

            if (ui.speedBarExpanded || ui.speedMultiplier != 1.0f) {
                Spacer(Modifier.height(3.dp))
                Box(
                    Modifier
                        .clip(RoundedCornerShape(8.dp))
                        .background(Rose.CardHigh.copy(alpha = 0.96f))
                        .border(1.dp, Rose.Primary.copy(alpha = 0.55f), RoundedCornerShape(8.dp))
                        .clickableLongPress(
                            onClick = { Session.resetSpeed() },
                            onLongPress = { Session.setSpeedBarExpanded(false) }
                        )
                        .padding(horizontal = 8.dp, vertical = 2.dp),
                    contentAlignment = Alignment.Center
                ) {
                    Text(
                        text = ui.speedText,
                        color = if (ui.speedMultiplier != 1.0f) Rose.Primary else Rose.Text,
                        fontSize = 11.5.sp,
                        fontFamily = FontFamily.Monospace,
                        fontWeight = FontWeight.Bold,
                        maxLines = 1
                    )
                }
            }
        }
    }
}
