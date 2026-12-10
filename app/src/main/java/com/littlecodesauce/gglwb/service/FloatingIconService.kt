package com.littlecodesauce.gglwb.service

import android.animation.Animator
import android.animation.AnimatorListenerAdapter
import android.animation.ValueAnimator
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PixelFormat
import android.graphics.RadialGradient
import android.graphics.RectF
import android.graphics.Shader
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Build.VERSION_CODES.S
import android.os.Build.VERSION_CODES.UPSIDE_DOWN_CAKE
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.TypedValue
import android.view.Display
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.view.animation.PathInterpolator
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.TextView
import androidx.core.content.getSystemService
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import com.littlecodesauce.gglwb.MainActivity
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.data.AppIconCache
import com.littlecodesauce.gglwb.data.AppLog
import com.littlecodesauce.gglwb.engine.RootMemDaemon
import com.littlecodesauce.gglwb.lua.LuaFloatingPanel
import com.littlecodesauce.gglwb.lua.LuaScriptEngine
import com.littlecodesauce.gglwb.lua.RlggWindowManager
import com.littlecodesauce.gglwb.ui.theme.AppFontCache
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.launch
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min
import kotlin.math.sqrt

/**
 * 悬浮球 + 覆盖面板前台服务：
 * - 支持目标进程图标实时联动显示（选中进程后悬浮球展示目标进程图标，并覆以毛玻璃高光环）
 * - 支持毛玻璃（Android 12+ 系统级窗口背景模糊 + 表面毛玻璃折射）与动态光照效果实时同步
 */
class FloatingIconService : Service() {

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private val mainHandler = Handler(Looper.getMainLooper())
    private lateinit var wm: WindowManager
    private var ballRoot: LinearLayout? = null
    private var ball: HotIconView? = null
    private var speedDecBtn: TextView? = null
    private var speedIncBtn: TextView? = null
    private var speedLabel: TextView? = null
    private var scriptStopBtn: TextView? = null
    private var panelRoot: FrameLayout? = null
    private var ballParams: WindowManager.LayoutParams? = null
    private var panelParams: WindowManager.LayoutParams? = null
    private var panelShown = false
    private var panelCompose: ComposePanel? = null

    private data class LuaWindow(
        val sessionId: Long,
        val ballRoot: TextView,
        val ballParams: WindowManager.LayoutParams,
        var panelRoot: FrameLayout? = null,
        var panelParams: WindowManager.LayoutParams? = null,
        var panelCompose: ComposePanel? = null,
        var panelShown: Boolean = false,
        var animating: Boolean = false,
        var panelAnimator: ValueAnimator? = null
    )

    private val luaWindows = LinkedHashMap<Long, LuaWindow>()

    // ===== 大更新：扩展动画 & 实用功能 =====
    private lateinit var prefs: SharedPreferences
    private var screenW = 1080
    private var screenH = 1920
    private var snapAnimator: ValueAnimator? = null
    private var quickMenuRoot: LinearLayout? = null
    private var quickMenuAnimator: ValueAnimator? = null

    // 拖拽节流：按屏幕实际刷新率限制 updateViewLayout 频率，避免 90/120Hz 下掉帧
    private var lastDragWmCall = 0L
    private fun throttledUpdate(container: View, lp: WindowManager.LayoutParams) {
        val now = System.currentTimeMillis()
        val minInterval = (1000f / maxOf(60f, displayRefreshRate())).toLong().coerceIn(4L, 16L)
        if (now - lastDragWmCall < minInterval) return
        lastDragWmCall = now
        runCatching { wm.updateViewLayout(container, lp) }
    }

    /** 当前屏幕（优先使用 Service 关联的 Display，旧系统回退 defaultDisplay） */
    private fun currentDisplay(): Display? {
        return runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) display
            else @Suppress("DEPRECATION") wm.defaultDisplay
        }.getOrNull()
    }

    /** 屏幕支持的最高刷新率 */
    private fun displayRefreshRate(): Float {
        val d = currentDisplay() ?: return 60f
        @Suppress("DEPRECATION")
        return runCatching { d.refreshRate }.getOrDefault(60f).coerceIn(60f, 240f)
    }

    /** 与主界面一致：为悬浮窗申请同分辨率下的最高刷新率模式 */
    private val maxDisplayModeId: Int by lazy {
        val d = currentDisplay() ?: return@lazy 0
        runCatching {
            val current = d.mode
            d.supportedModes
                .filter {
                    it.physicalWidth == current.physicalWidth &&
                        it.physicalHeight == current.physicalHeight
                }
                .maxByOrNull { it.refreshRate }?.modeId ?: 0
        }.getOrDefault(0)
    }

    private fun applyHighRefresh(lp: WindowManager.LayoutParams) {
        if (maxDisplayModeId > 0) {
            lp.preferredDisplayModeId = maxDisplayModeId
            @Suppress("DEPRECATION")
            lp.preferredRefreshRate = displayRefreshRate()
        }
    }

    override fun onCreate() {
        super.onCreate()
        Session.init(application)
        OverlayState.running = true
        prefs = getSharedPreferences("gg_next_overlay", Context.MODE_PRIVATE)
        startForegroundNotification()
        wm = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        instance = this
        // 记录屏幕尺寸给边缘吸附用
        @Suppress("DEPRECATION")
        runCatching {
            val d = wm.defaultDisplay
            val p = android.graphics.Point()
            d.getRealSize(p)
            screenW = p.x
            screenH = p.y
        }
        observeSessionState()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        OverlayState.running = true
        if (intent == null) {
            if (Session.ui.value.floatingBallVisible && ballRoot == null) buildBall()
            LuaScriptEngine.floatingSessionIds().forEach(::showLuaWindow)
            stopIfIdle()
            return START_STICKY
        }
        if (intent.action != ACTION_SHOW_LUA_PANEL && ballRoot == null) {
            buildBall()
        }
        when (intent.action) {
            ACTION_TOGGLE_PANEL -> togglePanel()
            ACTION_SHOW_PANEL -> showPanel()
            ACTION_HIDE_PANEL -> hidePanel()
            ACTION_SHOW_LUA_PANEL -> showLuaWindow(intent.getLongExtra(EXTRA_SESSION_ID, 0L))
        }
        return START_STICKY
    }

    private fun refreshBallWindowLayout() {
        val root = ballRoot ?: return
        val lp = ballParams ?: return
        lp.width = WindowManager.LayoutParams.WRAP_CONTENT
        lp.height = WindowManager.LayoutParams.WRAP_CONTENT
        if (OverlayState.ballAttachedToWindow) {
            runCatching { wm.updateViewLayout(root, lp) }
        }
    }

    private fun gameHideLevel(): Int =
        (Session.ui.value.settings["game_hide_level"]?.toIntOrNull() ?: 0).coerceIn(0, 3)

    /** 对游戏隐藏只处理进程和路径特征，不再改变窗口透明度或隐藏操作面板。 */
    private fun applyGameHideLevel(level: Int) {
        RootMemDaemon.setGameHideLevel(level)
        ballRoot?.let { root ->
            root.alpha = 1f
            root.visibility = if (Session.ui.value.panelVisible) View.GONE else View.VISIBLE
        }
        panelRoot?.let { root ->
            root.alpha = 1f
            root.visibility = View.VISIBLE
        }
        luaWindows.values.forEach { window ->
            if (!window.animating) {
                window.ballRoot.alpha = 1f
                window.panelRoot?.alpha = 1f
            }
            window.ballRoot.visibility = if (window.panelShown) View.GONE else View.VISIBLE
            window.panelRoot?.visibility = if (window.panelShown) View.VISIBLE else View.GONE
        }
        RlggWindowManager.applyGameHideLevel(0)
    }

    private fun observeSessionState() {
        serviceScope.launch {
            Session.ui
                .map { it.panelVisible }
                .distinctUntilChanged()
                .collect { visible ->
                    if (visible && !panelShown) {
                        showPanel()
                    } else if (!visible && panelShown) {
                        hidePanel()
                    }
                    ballRoot?.visibility = if (visible) View.GONE else View.VISIBLE
                    if (!visible) {
                        refreshBallWindowLayout()
                    }
                    applyGameHideLevel(gameHideLevel())
                }
        }
        serviceScope.launch {
            Session.ui
                .map { it.settings["game_hide_level"]?.toIntOrNull()?.coerceIn(0, 3) ?: 0 }
                .distinctUntilChanged()
                .collect { level -> applyGameHideLevel(level) }
        }
        serviceScope.launch {
            LuaScriptEngine.state
                .map { it.running }
                .distinctUntilChanged()
                .collect { running ->
                    scriptStopBtn?.visibility = if (running) View.VISIBLE else View.GONE
                    refreshBallWindowLayout()
                }
        }
        serviceScope.launch {
            Session.ui
                .map { it.settings["icons_size"]?.toIntOrNull() ?: 48 }
                .distinctUntilChanged()
                .collect { sizeDp ->
                    val px = dp(sizeDp.coerceIn(28, 84))
                    val b = ball ?: return@collect
                    b.layoutParams = LinearLayout.LayoutParams(px, px)
                    refreshBallWindowLayout()
                }
        }
        serviceScope.launch {
            Session.ui
                .map {
                    listOf(
                        it.speedBarExpanded,
                        it.speedText,
                        it.preset,
                        it.darkMode,
                        it.dynamicColor,
                        it.speedMultiplier,
                        it.customFontPath,
                        it.target?.pid ?: -1,
                        it.target?.packageName.orEmpty(),
                        it.target?.apkPath.orEmpty(),
                        it.metrics.glassEnabled,
                        it.metrics.glassBlur,
                        it.metrics.bgOpacity,
                        it.metrics.showProcessIconOnBall
                    )
                }
                .distinctUntilChanged()
                .collect {
                    val cur = Session.ui.value
                    val expanded = cur.speedBarExpanded
                    val speedTxt = cur.speedText
                    val preset = cur.preset
                    val darkMode = cur.darkMode
                    val metrics = cur.metrics
                    val customTf = AppFontCache.typefaceFor(cur.customFontPath)
                    val isNight = (resources.configuration.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK) == android.content.res.Configuration.UI_MODE_NIGHT_YES
                    val isDark = when (darkMode) {
                        com.littlecodesauce.gglwb.ui.theme.DarkMode.LIGHT -> false
                        com.littlecodesauce.gglwb.ui.theme.DarkMode.DARK -> true
                        com.littlecodesauce.gglwb.ui.theme.DarkMode.FOLLOW -> isNight
                    }
                    val accentColorInt = if (cur.dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        runCatching {
                            val resId = if (isDark) android.R.color.system_accent1_200 else android.R.color.system_accent1_600
                            getColor(resId)
                        }.getOrElse {
                            val c = preset.seedFor(isDark)
                            (c.value shr 32).toInt()
                        }
                    } else {
                        val c = preset.seedFor(isDark)
                        (c.value shr 32).toInt()
                    }

                    val targetProc = cur.target
                    val targetBmp = if (targetProc != null) {
                        AppIconCache.getBitmap(
                            this@FloatingIconService,
                            targetProc.packageName,
                            targetProc.apkPath,
                            targetProc.uid
                        )
                    } else null

                    ball?.setThemeAccent(accentColorInt, isDark)
                    ball?.setCustomTypeface(customTf)
                    ball?.setTargetIcon(targetBmp)
                    ball?.setVisualEffects(
                        glassEnabled = metrics.glassEnabled,
                        glassBlur = metrics.glassBlur,
                        bgOpacity = metrics.bgOpacity
                    )

                    val panelLp = panelParams
                    val pRoot = panelRoot
                    if (panelShown && panelLp != null && pRoot != null && OverlayState.panelAttachedToWindow) {
                        OverlayManager.applyPanelWindowBlur(
                            panelLp, metrics.glassEnabled, metrics.glassBlur, resources.displayMetrics.density
                        )
                        runCatching { wm.updateViewLayout(pRoot, panelLp) }
                    }

                    val glassAlpha = if (metrics.glassEnabled) {
                        ((metrics.bgOpacity.coerceIn(0.25f, 1.0f) * 0.88f) * 255).toInt().coerceIn(85, 242)
                    } else {
                        ((metrics.bgOpacity.coerceIn(0.25f, 1.0f) * 0.96f) * 255).toInt().coerceIn(110, 250)
                    }
                    val baseBtnRgb = if (isDark) 0x151E18 else 0xFFFFFF
                    val btnBgColor = (glassAlpha shl 24) or baseBtnRgb
                    val borderAlpha = if (isDark) 0x88 else 0xBB
                    val btnBorderColor = (accentColorInt and 0x00FFFFFF) or (borderAlpha shl 24)
                    val btnTextColor = if (isDark) Color.parseColor("#F1F6EF") else Color.parseColor("#121217")

                    val boldTf = customTf?.let { Typeface.create(it, Typeface.BOLD) } ?: Typeface.DEFAULT_BOLD
                    val monoTf = customTf ?: Typeface.MONOSPACE

                    speedDecBtn?.background = GradientDrawable().apply {
                        shape = GradientDrawable.OVAL
                        setColor(btnBgColor)
                        setStroke(dp(1), btnBorderColor)
                    }
                    speedDecBtn?.setTextColor(btnTextColor)
                    speedDecBtn?.typeface = boldTf

                    speedIncBtn?.background = GradientDrawable().apply {
                        shape = GradientDrawable.OVAL
                        setColor(btnBgColor)
                        setStroke(dp(1), btnBorderColor)
                    }
                    speedIncBtn?.setTextColor(btnTextColor)
                    speedIncBtn?.typeface = boldTf

                    speedLabel?.background = GradientDrawable().apply {
                        shape = GradientDrawable.RECTANGLE
                        cornerRadius = dp(8).toFloat()
                        setColor(btnBgColor)
                        setStroke(dp(1), btnBorderColor)
                    }
                    speedLabel?.setTextColor(btnTextColor)
                    speedLabel?.typeface = monoTf

                    speedDecBtn?.visibility = if (expanded) View.VISIBLE else View.GONE
                    speedIncBtn?.visibility = if (expanded) View.VISIBLE else View.GONE
                    val showBadge = expanded || cur.speedMultiplier != 1.0f
                    speedLabel?.visibility = if (showBadge) View.VISIBLE else View.GONE
                    speedLabel?.text = speedTxt
                    refreshBallWindowLayout()
                }
        }
    }

    private fun startForegroundNotification() {
        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            nm.createNotificationChannel(
                NotificationChannel(CHANNEL, "GGLwb 悬浮窗", NotificationManager.IMPORTANCE_LOW)
            )
        }
        val pi = PendingIntent.getActivity(
            this, 0, Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        val n: Notification = builder
            .setContentTitle("GGLwb 正在运行")
            .setContentText("短按悬浮球打开修改器，长按悬浮球调节变速")
            .setSmallIcon(android.R.drawable.ic_menu_manage)
            .setContentIntent(pi)
            .setOngoing(true)
            .build()
        runCatching { startForeground(NOTIFY_ID, n) }
    }

    private fun overlayType(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        else
            @Suppress("DEPRECATION") WindowManager.LayoutParams.TYPE_PHONE

    private fun makeStepButton(text: String, onClick: () -> Unit): TextView {
        return TextView(this).apply {
            this.text = text
            isSingleLine = true
            // includeFontPadding = false  API 28+，minSdk 24 不支持，已禁用
            minWidth = dp(36)
            minimumHeight = dp(36)
            setTextColor(Color.WHITE)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setPadding(0, 0, 0, 0)
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#EE172019"))
                setStroke(dp(1), Color.parseColor("#88C6FF5E"))
            }
            visibility = View.GONE
            setOnClickListener { onClick() }
        }
    }

    private fun buildBall() {
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            clipChildren = false
            clipToPadding = false
            setPadding(dp(4), dp(2), dp(4), dp(2))
        }

        val topRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            clipChildren = false
            clipToPadding = false
        }

        val decBtn = makeStepButton("<<") { Session.stepSpeed(false) }.apply {
            setOnLongClickListener {
                Session.resetSpeed()
                true
            }
        }
        val incBtn = makeStepButton(">>") { Session.stepSpeed(true) }.apply {
            setOnLongClickListener {
                Session.setSpeedBarExpanded(false)
                true
            }
        }

        val iconView = HotIconView(this)
        val sizeDp = Session.setting("icons_size").toIntOrNull()?.coerceIn(28, 84) ?: 48
        iconView.setDefaultIcon(
            android.graphics.BitmapFactory.decodeResource(
                resources,
                com.littlecodesauce.gglwb.R.drawable.floating_default
            )
        )

        topRow.addView(
            decBtn,
            LinearLayout.LayoutParams(dp(36), dp(36)).apply { rightMargin = dp(5) }
        )
        topRow.addView(iconView, LinearLayout.LayoutParams(dp(sizeDp), dp(sizeDp)))
        topRow.addView(
            incBtn,
            LinearLayout.LayoutParams(dp(36), dp(36)).apply { leftMargin = dp(5) }
        )

        val badge = TextView(this).apply {
            text = "1.0x"
            isSingleLine = true
            // includeFontPadding = false  API 28+，minSdk 24 不支持，已禁用
            minWidth = dp(44)
            setTextColor(Color.WHITE)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f)
            typeface = Typeface.MONOSPACE
            gravity = Gravity.CENTER
            setPadding(dp(8), dp(3), dp(8), dp(3))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                setColor(Color.parseColor("#EE151E18"))
                setStroke(dp(1), Color.parseColor("#88C6FF5E"))
            }
            visibility = View.GONE
            setOnClickListener {
                Session.resetSpeed()
            }
            setOnLongClickListener {
                Session.setSpeedBarExpanded(false)
                true
            }
        }

        val scriptStop = TextView(this).apply {
            text = "停止脚本"
            isSingleLine = true
            // includeFontPadding = false  API 28+，minSdk 24 不支持，已禁用
            minWidth = dp(64)
            setTextColor(Color.parseColor("#FFF43F5E"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
            setPadding(dp(10), dp(4), dp(10), dp(4))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                setColor(Color.parseColor("#EE3B171F"))
                setStroke(dp(1), Color.parseColor("#CCFB7185"))
            }
            visibility = if (LuaScriptEngine.isRunning()) View.VISIBLE else View.GONE
            setOnClickListener { LuaScriptEngine.stopScript() }
        }

        container.addView(
            topRow,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        )
        container.addView(
            badge,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { topMargin = dp(3) }
        )
        container.addView(
            scriptStop,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { topMargin = dp(3) }
        )

        var longPressTriggered = false
        val longPressRunnable = Runnable {
            if (!dragging) {
                longPressTriggered = true
                iconView.isPressedState = false
                iconView.invalidate()
                // 大更新：长按弹出快捷菜单（替换旧的速度条展开）
                toggleQuickMenu()
            }
        }

        val touchListener = View.OnTouchListener { v, e ->
            when (e.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    downX = e.rawX
                    downY = e.rawY
                    startX = ballParams?.x ?: 16
                    startY = ballParams?.y ?: 320
                    dragging = false
                    longPressTriggered = false
                    iconView.isPressedState = true
                    iconView.invalidate()
                    mainHandler.removeCallbacks(longPressRunnable)
                    mainHandler.postDelayed(longPressRunnable, 420L)
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = e.rawX - downX
                    val dy = e.rawY - downY
                    if (!dragging && (abs(dx) > dp(8) || abs(dy) > dp(8))) {
                        dragging = true
                        mainHandler.removeCallbacks(longPressRunnable)
                        snapAnimator?.cancel()
                    }
                    if (dragging) {
                        ballParams?.let { lp ->
                            lp.x = (startX + dx.toInt()).coerceAtLeast(0)
                            lp.y = (startY + dy.toInt()).coerceAtLeast(0)
                            throttledUpdate(container, lp)
                        }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    mainHandler.removeCallbacks(longPressRunnable)
                    iconView.isPressedState = false
                    iconView.invalidate()

                    if (dragging) {
                        ballParams?.let { lp ->
                            runCatching { wm.updateViewLayout(container, lp) }
                            saveBallPos(lp.x, lp.y)
                        }
                    } else if (longPressTriggered) {
                        // 长按触发了 toggleQuickMenu，不再额外做事
                    } else {
                        haptic()
                        v.performClick()
                        iconView.quickBlink()
                        showPanel()
                    }
                    dragging = false
                    longPressTriggered = false
                    true
                }
                MotionEvent.ACTION_CANCEL -> {
                    mainHandler.removeCallbacks(longPressRunnable)
                    iconView.isPressedState = false
                    iconView.invalidate()
                    dragging = false
                    longPressTriggered = false
                    true
                }
                else -> false
            }
        }
        iconView.setOnTouchListener(touchListener)

        val restoredX = prefs.getInt("ball_x", 24)
        val restoredY = prefs.getInt("ball_y", 320)

        val lp = WindowManager.LayoutParams(
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            overlayType(),
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            // 大更新：恢复上次保存的位置
            x = restoredX.coerceIn(dp(12), (screenW - dp(60)).coerceAtLeast(dp(12)))
            y = restoredY.coerceIn(dp(12), (screenH - dp(120)).coerceAtLeast(dp(12)))
            applyHighRefresh(this)
        }
        ballRoot = container
        ball = iconView
        speedDecBtn = decBtn
        speedIncBtn = incBtn
        speedLabel = badge
        scriptStopBtn = scriptStop
        ballParams = lp
        attachScriptStopTouch(scriptStop, container)
        val added = runCatching { wm.addView(container, lp) }
            .onFailure { AppLog.add("overlay", "ball addView failed: ${it.message}") }
            .isSuccess
        OverlayState.ballAttachedToWindow = added
        if (Session.ui.value.panelVisible) {
            container.visibility = View.GONE
        }
        applyGameHideLevel(gameHideLevel())
    }

    private var downX = 0f
    private var downY = 0f
    private var startX = 0
    private var startY = 0
    private var dragging = false

    private fun togglePanel() {
        if (panelShown) {
            hidePanel()
        } else {
            showPanel()
        }
    }

    private fun showPanel() {
        if (panelShown) {
            ballRoot?.visibility = View.GONE
            return
        }
        val root = object : FrameLayout(this) {
            override fun dispatchKeyEvent(event: KeyEvent): Boolean {
                if (event.keyCode == KeyEvent.KEYCODE_BACK && event.action == KeyEvent.ACTION_UP) {
                    if (!Session.popSheet()) {
                        hidePanel()
                    }
                    return true
                }
                return super.dispatchKeyEvent(event)
            }
        }.apply {
            setBackgroundColor(Color.TRANSPARENT)
        }
        val compose = ComposePanel(this, onClose = { hidePanel() })
        compose.attach(root)

        ViewCompat.setOnApplyWindowInsetsListener(root) { v, insets ->
            val sysBars = insets.getInsets(WindowInsetsCompat.Type.statusBars())
            val cutout = insets.getInsets(WindowInsetsCompat.Type.displayCutout())
            val requiredTop = maxOf(sysBars.top, cutout.top)
            val loc = IntArray(2)
            v.getLocationOnScreen(loc)
            val windowTopY = loc[1].coerceAtLeast(0)
            val extraTop = (requiredTop - windowTopY).coerceAtLeast(0)
            if (v.paddingTop != extraTop) {
                v.setPadding(0, extraTop, 0, 0)
            }
            insets
        }

        val curMetrics = Session.ui.value.metrics
        val lp = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            overlayType(),
            WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            dimAmount = 0f
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_DEFAULT
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                fitInsetsTypes = android.view.WindowInsets.Type.statusBars() or
                    android.view.WindowInsets.Type.displayCutout()
            }
            @Suppress("DEPRECATION")
            softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
            applyHighRefresh(this)
            OverlayManager.applyPanelWindowBlur(
                this, curMetrics.glassEnabled, curMetrics.glassBlur, resources.displayMetrics.density
            )
        }

        val added = runCatching { wm.addView(root, lp) }
            .onFailure { e ->
                AppLog.add("overlay", "panel addView error: ${e.javaClass.simpleName}: ${e.message}")
                compose.detach()
            }
            .isSuccess

        ballRoot?.visibility = View.GONE

        if (added) {
            panelRoot = root
            panelCompose = compose
            panelParams = lp
            panelShown = true
            OverlayState.panelAttachedToWindow = true
            Session.setPanelVisible(true)
            applyGameHideLevel(gameHideLevel())
            root.post { ViewCompat.requestApplyInsets(root) }
        } else {
            OverlayState.panelAttachedToWindow = false
            Session.setPanelVisible(true)
        }
    }

    private fun hidePanel() {
        ballRoot?.visibility = View.VISIBLE
        refreshBallWindowLayout()
        if (!panelShown) {
            Session.setPanelVisible(false)
            applyGameHideLevel(gameHideLevel())
            return
        }
        panelShown = false
        OverlayState.panelAttachedToWindow = false
        Session.setPanelVisible(false)
        ball?.showProgress = false
        ball?.invalidate()
        runCatching {
            panelCompose?.detach()
            panelRoot?.let { wm.removeView(it) }
        }
        panelCompose = null
        panelRoot = null
        applyGameHideLevel(gameHideLevel())
    }

    private fun showLuaWindow(sessionId: Long) {
        val panel = LuaScriptEngine.floatingPanel(sessionId)
        if (panel == null) {
            removeLuaWindowNow(sessionId)
            return
        }
        luaWindows[sessionId]?.let { window ->
            window.ballRoot.text = panel.ballText.trim().ifEmpty { "Lua" }.take(4)
            applyGameHideLevel(gameHideLevel())
            return
        }
        if (!OverlayManager.canDraw(this)) {
            failLuaWindow(sessionId, "脚本悬浮窗需要悬浮窗权限", null)
            return
        }

        val index = luaWindows.size
        val ballView = TextView(this).apply {
            text = panel.ballText.trim().ifEmpty { "Lua" }.take(4)
            gravity = Gravity.CENTER
            maxLines = 1
            setTextColor(Color.parseColor("#FFF1F6EF"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            typeface = Typeface.DEFAULT_BOLD
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor("#F5243228"))
                setStroke(dp(1), Color.parseColor("#CCC6FF5E"))
            }
        }
        val lp = WindowManager.LayoutParams(
            dp(56),
            dp(56),
            overlayType(),
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = dp(20 + (index % 3) * 12)
            y = dp(120 + (index % 8) * 64)
            applyHighRefresh(this)
        }
        val window = LuaWindow(sessionId, ballView, lp)
        attachLuaBallTouch(window)
        try {
            wm.addView(ballView, lp)
            luaWindows[sessionId] = window
        } catch (t: Throwable) {
            runCatching { wm.removeView(ballView) }
            failLuaWindow(sessionId, "脚本悬浮球创建失败", t)
        }
        applyGameHideLevel(gameHideLevel())
    }

    private fun attachLuaBallTouch(window: LuaWindow) {
        var downRawX = 0f
        var downRawY = 0f
        var initialX = 0
        var initialY = 0
        var moved = false
        window.ballRoot.setOnTouchListener { _, event ->
            if (window.animating) return@setOnTouchListener true
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    downRawX = event.rawX
                    downRawY = event.rawY
                    initialX = window.ballParams.x
                    initialY = window.ballParams.y
                    moved = false
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = event.rawX - downRawX
                    val dy = event.rawY - downRawY
                    if (!moved && (abs(dx) > dp(8) || abs(dy) > dp(8))) moved = true
                    if (moved) {
                        window.ballParams.x = (initialX + dx.toInt())
                            .coerceIn(0, (screenW - dp(40)).coerceAtLeast(0))
                        window.ballParams.y = (initialY + dy.toInt())
                            .coerceIn(0, (screenH - dp(40)).coerceAtLeast(0))
                        runCatching { wm.updateViewLayout(window.ballRoot, window.ballParams) }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    if (!moved) toggleLuaPanel(window.sessionId)
                    moved = false
                    true
                }
                MotionEvent.ACTION_CANCEL -> {
                    moved = false
                    true
                }
                else -> false
            }
        }
    }

    private fun toggleLuaPanel(sessionId: Long) {
        val window = luaWindows[sessionId] ?: return
        if (window.animating) return
        if (window.panelShown) hideLuaPanel(sessionId) else showLuaPanelWindow(window)
    }

    private fun showLuaPanelWindow(window: LuaWindow) {
        if (window.panelShown || window.animating) return
        val sessionId = window.sessionId
        if (!OverlayManager.canDraw(this)) {
            failLuaWindow(sessionId, "脚本悬浮窗需要悬浮窗权限", null)
            return
        }
        if (window.panelRoot == null) {
            val index = luaWindows.keys.indexOf(sessionId).coerceAtLeast(0)
            val panelWidth = (screenW - dp(24)).coerceAtLeast(dp(240)).coerceAtMost(dp(440))
            val lp = WindowManager.LayoutParams(
                panelWidth,
                WindowManager.LayoutParams.WRAP_CONTENT,
                overlayType(),
                WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED or
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                    WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
                PixelFormat.TRANSLUCENT
            ).apply {
                gravity = Gravity.TOP or Gravity.START
                x = ((screenW - panelWidth) / 2).coerceAtLeast(0)
                y = dp(80 + index * 20)
                dimAmount = 0f
                @Suppress("DEPRECATION")
                softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                applyHighRefresh(this)
            }
            val root = createLuaPanelRoot(window, lp)
            val compose = ComposePanel(
                this,
                onClose = { hideLuaPanel(sessionId) },
                content = {
                    LuaFloatingPanel(sessionId = sessionId, onCollapse = { hideLuaPanel(sessionId) })
                }
            )
            try {
                compose.attach(root)
                wm.addView(root, lp)
                window.panelRoot = root
                window.panelParams = lp
                window.panelCompose = compose
            } catch (t: Throwable) {
                compose.detach()
                runCatching { wm.removeView(root) }
                failLuaWindow(sessionId, "脚本面板创建失败", t)
                return
            }
        }
        window.panelShown = true
        window.animating = true
        window.ballRoot.visibility = View.VISIBLE
        window.panelRoot?.let { root ->
            window.panelParams?.let { lp -> runCatching { wm.updateViewLayout(root, lp) } }
            root.visibility = View.VISIBLE
            root.alpha = 0f
            root.scaleX = 0.12f
            root.scaleY = 0.12f
            root.post {
                if (luaWindows[sessionId] === window && window.panelShown && window.animating) {
                    startLuaPanelAnimator(window, opening = true)
                }
            }
        } ?: run {
            window.panelShown = false
            window.animating = false
        }
        applyGameHideLevel(gameHideLevel())
    }

    private fun startLuaPanelAnimator(window: LuaWindow, opening: Boolean) {
        val root = window.panelRoot ?: return
        val ball = window.ballRoot
        if (luaWindows[window.sessionId] !== window) return

        ball.visibility = View.VISIBLE
        if (!opening) {
            ball.alpha = 0f
            ball.scaleX = 0.15f
            ball.scaleY = 0.15f
        }
        val panelLocation = IntArray(2)
        val ballLocation = IntArray(2)
        root.getLocationOnScreen(panelLocation)
        ball.getLocationOnScreen(ballLocation)
        root.pivotX = ballLocation[0] + ball.width / 2f - panelLocation[0]
        root.pivotY = ballLocation[1] + ball.height / 2f - panelLocation[1]

        val animator = ValueAnimator.ofFloat(0f, 1f)
        window.panelAnimator = animator
        animator.duration = if (opening) 340L else 280L
        animator.interpolator = PathInterpolator(0.22f, 1f, 0.36f, 1f)
        animator.addUpdateListener { animation ->
            if (window.panelAnimator !== animator) return@addUpdateListener
            val time = animation.animatedValue as Float
            val visibleProgress = if (opening) time else 1f - time
            val ballProgress = 1f - visibleProgress
            root.alpha = visibleProgress
            root.scaleX = 0.12f + 0.88f * visibleProgress
            root.scaleY = root.scaleX
            ball.alpha = ballProgress
            ball.scaleX = 0.15f + 0.85f * ballProgress
            ball.scaleY = ball.scaleX
        }
        animator.addListener(object : AnimatorListenerAdapter() {
            override fun onAnimationEnd(animation: Animator) {
                if (window.panelAnimator !== animator || luaWindows[window.sessionId] !== window) return
                window.panelAnimator = null
                window.animating = false
                root.alpha = 1f
                root.scaleX = 1f
                root.scaleY = 1f
                ball.alpha = 1f
                ball.scaleX = 1f
                ball.scaleY = 1f
                if (opening) {
                    ball.visibility = View.GONE
                } else {
                    window.panelShown = false
                    root.visibility = View.GONE
                    ball.visibility = View.VISIBLE
                }
                applyGameHideLevel(gameHideLevel())
            }
        })
        animator.start()
    }

    private fun createLuaPanelRoot(
        window: LuaWindow,
        lp: WindowManager.LayoutParams
    ): FrameLayout {
        return object : FrameLayout(this) {
            private var downRawX = 0f
            private var downRawY = 0f
            private var initialX = 0
            private var initialY = 0
            private var dragArmed = false
            private var dragging = false

            override fun dispatchKeyEvent(event: KeyEvent): Boolean {
                if (event.keyCode == KeyEvent.KEYCODE_BACK) {
                    if (event.action == KeyEvent.ACTION_UP) {
                        val dispatcher = window.panelCompose?.onBackPressedDispatcher
                        if (dispatcher != null) dispatcher.onBackPressed() else hideLuaPanel(window.sessionId)
                    }
                    return true
                }
                return super.dispatchKeyEvent(event)
            }

            override fun dispatchTouchEvent(event: MotionEvent): Boolean {
                if (window.animating) return true
                when (event.actionMasked) {
                    MotionEvent.ACTION_DOWN -> {
                        downRawX = event.rawX
                        downRawY = event.rawY
                        initialX = lp.x
                        initialY = lp.y
                        dragArmed = event.y <= dp(72)
                        dragging = false
                    }
                    MotionEvent.ACTION_MOVE -> {
                        val dx = event.rawX - downRawX
                        val dy = event.rawY - downRawY
                        if (dragArmed && !dragging && (abs(dx) > dp(8) || abs(dy) > dp(8))) {
                            dragging = true
                            val cancel = MotionEvent.obtain(event)
                            cancel.action = MotionEvent.ACTION_CANCEL
                            super.dispatchTouchEvent(cancel)
                            cancel.recycle()
                        }
                    }
                }
                if (dragging) {
                    if (event.actionMasked == MotionEvent.ACTION_MOVE) {
                        lp.x = (initialX + (event.rawX - downRawX).toInt())
                            .coerceIn(0, (screenW - dp(48)).coerceAtLeast(0))
                        lp.y = (initialY + (event.rawY - downRawY).toInt())
                            .coerceIn(0, (screenH - dp(48)).coerceAtLeast(0))
                        runCatching { wm.updateViewLayout(this, lp) }
                    }
                    if (event.actionMasked == MotionEvent.ACTION_UP ||
                        event.actionMasked == MotionEvent.ACTION_CANCEL
                    ) {
                        dragging = false
                        dragArmed = false
                    }
                    return true
                }
                if (event.actionMasked == MotionEvent.ACTION_UP ||
                    event.actionMasked == MotionEvent.ACTION_CANCEL
                ) {
                    dragArmed = false
                }
                return super.dispatchTouchEvent(event)
            }
        }.apply {
            setBackgroundColor(Color.TRANSPARENT)
        }
    }

    private fun hideLuaPanel(sessionId: Long) {
        val window = luaWindows[sessionId] ?: return
        if (!window.panelShown || window.animating) return
        if (window.panelRoot == null) {
            window.panelShown = false
            window.ballRoot.visibility = View.VISIBLE
            return
        }
        window.animating = true
        startLuaPanelAnimator(window, opening = false)
    }

    private fun failLuaWindow(sessionId: Long, message: String, error: Throwable?) {
        val detail = error?.let { ": ${it.javaClass.simpleName}: ${it.message}" }.orEmpty()
        AppLog.add("overlay", "[$sessionId] $message$detail")
        Session.toast(message)
        LuaScriptEngine.closeUiPanel(sessionId, fromUser = true)
    }

    private fun removeLuaWindowNow(sessionId: Long) {
        val window = luaWindows.remove(sessionId)
        if (window != null) disposeLuaWindow(window)
        stopIfIdle()
    }

    private fun disposeLuaWindow(window: LuaWindow) {
        val animator = window.panelAnimator
        window.panelAnimator = null
        animator?.cancel()
        window.animating = false
        runCatching { window.panelCompose?.detach() }
        window.panelRoot?.let { root -> runCatching { wm.removeView(root) } }
        runCatching { wm.removeView(window.ballRoot) }
        window.panelCompose = null
        window.panelRoot = null
        window.panelParams = null
        window.panelShown = false
    }

    private fun stopMainOverlay() {
        hidePanel()
        ballRoot?.let { root -> runCatching { wm.removeView(root) } }
        ballRoot = null
        ball = null
        ballParams = null
        speedDecBtn = null
        speedIncBtn = null
        speedLabel = null
        scriptStopBtn = null
        quickMenuRoot = null
        OverlayState.ballAttachedToWindow = false
        OverlayState.panelAttachedToWindow = false
        OverlayState.running = luaWindows.isNotEmpty()
        stopIfIdle()
    }

    private fun stopIfIdle() {
        if (!OverlayState.ballAttachedToWindow && panelRoot == null && luaWindows.isEmpty()) {
            stopSelf()
        }
    }

    override fun onDestroy() {
        instance = null
        super.onDestroy()
        val luaSessionIds = luaWindows.keys.toList()
        luaWindows.values.forEach(::disposeLuaWindow)
        luaWindows.clear()
        mainHandler.removeCallbacksAndMessages(null)
        serviceScope.cancel()
        OverlayState.running = false
        OverlayState.ballAttachedToWindow = false
        OverlayState.panelAttachedToWindow = false
        snapAnimator?.cancel()
        quickMenuAnimator?.cancel()
        quickMenuRoot = null
        runCatching {
            if (ballRoot != null || panelRoot != null || panelShown) hidePanel()
            ballRoot?.let { wm.removeView(it) }
        }
        ballRoot = null
        ball = null
        ballParams = null
        scriptStopBtn = null
        luaSessionIds.forEach { LuaScriptEngine.closeUiPanel(it, fromUser = true) }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    // ================= 大更新：新增辅助方法 =================

    private fun haptic() {
        runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val vm = getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager
                vm.defaultVibrator.vibrate(VibrationEffect.createOneShot(20, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                @Suppress("DEPRECATION")
                val v = getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    v.vibrate(VibrationEffect.createOneShot(20, VibrationEffect.DEFAULT_AMPLITUDE))
                } else {
                    @Suppress("DEPRECATION")
                    v.vibrate(20)
                }
            }
        }
    }

    private fun saveBallPos(x: Int, y: Int) {
        prefs.edit().putInt("ball_x", x).putInt("ball_y", y).apply()
    }

    private fun attachScriptStopTouch(button: TextView, container: View) {
        var initialRawX = 0f
        var initialRawY = 0f
        var initialWindowX = 0
        var initialWindowY = 0
        var moved = false
        var longPressed = false
        var dragStarted = false
        val longPressRunnable = Runnable {
            if (!moved) {
                longPressed = true
                button.isPressed = false
                haptic()
            }
        }
        button.setOnTouchListener { _, event ->
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    initialRawX = event.rawX
                    initialRawY = event.rawY
                    initialWindowX = ballParams?.x ?: 0
                    initialWindowY = ballParams?.y ?: 0
                    moved = false
                    longPressed = false
                    dragStarted = false
                    button.isPressed = true
                    mainHandler.removeCallbacks(longPressRunnable)
                    mainHandler.postDelayed(longPressRunnable, 420L)
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = event.rawX - initialRawX
                    val dy = event.rawY - initialRawY
                    val beyondSlop = abs(dx) > dp(8) || abs(dy) > dp(8)
                    if (!longPressed && beyondSlop) {
                        moved = true
                        button.isPressed = false
                        mainHandler.removeCallbacks(longPressRunnable)
                    }
                    if (longPressed && beyondSlop) {
                        if (!dragStarted) {
                            dragStarted = true
                            snapAnimator?.cancel()
                        }
                        ballParams?.let { lp ->
                            lp.x = (initialWindowX + dx.toInt()).coerceAtLeast(0)
                            lp.y = (initialWindowY + dy.toInt()).coerceAtLeast(0)
                            throttledUpdate(container, lp)
                        }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    mainHandler.removeCallbacks(longPressRunnable)
                    button.isPressed = false
                    if (dragStarted) {
                        ballParams?.let { lp ->
                            runCatching { wm.updateViewLayout(container, lp) }
                            saveBallPos(lp.x, lp.y)
                        }
                    } else if (!longPressed && !moved) {
                        button.performClick()
                    }
                    moved = false
                    longPressed = false
                    dragStarted = false
                    true
                }
                MotionEvent.ACTION_CANCEL -> {
                    mainHandler.removeCallbacks(longPressRunnable)
                    button.isPressed = false
                    if (dragStarted) {
                        ballParams?.let { lp ->
                            runCatching { wm.updateViewLayout(container, lp) }
                            saveBallPos(lp.x, lp.y)
                        }
                    }
                    moved = false
                    longPressed = false
                    dragStarted = false
                    true
                }
                else -> false
            }
        }
    }

    private fun animateSnapToEdge(targetX: Int, targetY: Int) {
        val lp = ballParams ?: return
        val root = ballRoot ?: return
        val startX = lp.x
        snapAnimator?.cancel()
        snapAnimator = ValueAnimator.ofFloat(0f, 1f).apply {
            duration = 380L
            interpolator = PathInterpolator(0.22f, 1f, 0.36f, 1f)
            addUpdateListener { a ->
                val t = a.animatedValue as Float
                lp.x = (startX + (targetX - startX) * t).toInt()
                throttledUpdate(root, lp)
            }
            start()
        }
    }

    private fun toggleQuickMenu() {
        // 用 menu.parent 做单一真相源（比 quickMenuShown 可靠）
        val menu = quickMenuRoot
        if (menu != null && menu.parent != null) hideQuickMenuNow() else showQuickMenuAnimated()
    }

    private fun hideQuickMenuNow() {
        quickMenuAnimator?.cancel()
        val container = ballRoot
        val menu = quickMenuRoot
        if (container != null && menu != null && menu.parent != null) {
            runCatching { container.removeView(menu) }
            refreshBallWindowLayout()
        }
    }

    private fun showQuickMenuAnimated() {
        val container = ballRoot ?: return
        val existing = quickMenuRoot
        // 强制清理残留
        if (existing != null && existing.parent != null) {
            quickMenuAnimator?.cancel()
            runCatching { container.removeView(existing) }
        }

        if (quickMenuRoot == null) {
            val menu = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
                clipChildren = false
                clipToPadding = false
            }
            val items = listOf(
                Triple("❄️", "冻结") { Session.freezeAllSaved(); hideQuickMenuNow(); haptic() },
                Triple("🎮", "加速") { Session.toggleSpeedBar(); hideQuickMenuNow(); haptic() }
            )
            items.forEach { (icon, description, action) ->
                val btn = TextView(this).apply {
                    text = icon
                    contentDescription = description
                    textSize = 20f
                    gravity = Gravity.CENTER
                    // 删掉 includeFontPadding = false（API 28+，minSdk 24 会崩）
                    setPadding(dp(4), dp(2), dp(4), dp(2))
                    minWidth = dp(38)
                    minimumHeight = dp(38)
                    background = GradientDrawable().apply {
                        shape = GradientDrawable.OVAL
                        setColor(Color.parseColor("#F51C2820"))
                        setStroke(dp(1), Color.parseColor("#CCC6FF5E"))
                    }
                    alpha = 0f
                    scaleX = 0.3f
                    scaleY = 0.3f
                    setOnClickListener { action() }
                }
                menu.addView(btn)
            }
            quickMenuRoot = menu
        }

        val menu = quickMenuRoot!!
        runCatching {
            container.addView(
                menu,
                LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
                )
            )
        }
        // View 尺寸扩大后必须同步 WindowManager，否则菜单区域会触摸穿透到底层应用。
        refreshBallWindowLayout()
        container.post {
            val lp = ballParams ?: return@post
            lp.x = lp.x.coerceIn(0, (screenW - container.width).coerceAtLeast(0))
            runCatching { wm.updateViewLayout(container, lp) }
        }

        val count = menu.childCount
        quickMenuAnimator?.cancel()
        quickMenuAnimator = ValueAnimator.ofFloat(0f, 1f).apply {
            duration = 280L
            interpolator = PathInterpolator(0.34f, 1.56f, 0.64f, 1f)
            addUpdateListener { a ->
                val t = a.animatedValue as Float
                for (i in 0 until count) {
                    val v = menu.getChildAt(i) ?: continue
                    val stagger = kotlin.math.abs(i - (count - 1) / 2f) * 0.05f
                    val localT = (t - stagger).coerceIn(0f, 1f)
                    v.alpha = localT
                    v.scaleX = 0.3f + 0.7f * localT
                    v.scaleY = 0.3f + 0.7f * localT
                    v.translationY = (1 - localT) * dp(16).toFloat()
                }
            }
            start()
        }
        mainHandler.post { haptic() }
    }

    private fun dp(v: Int): Int = (v * resources.displayMetrics.density).toInt()

    private class HotIconView(context: Context) : View(context) {
        private var accentColorInt: Int = Color.parseColor("#C6FF5E")
        private var isDarkTheme: Boolean = true
        private var targetBitmap: Bitmap? = null
        private var defaultBitmap: Bitmap? = null
        private var glassEnabled: Boolean = true
        private var glassBlur: Int = 16
        private var bgOpacity: Float = 0.96f

        private var blinkUntil = 0L

        private val haloPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.FILL
        }
        private val innerBorder = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.STROKE
            strokeWidth = 2.8f
            color = Color.parseColor("#99C6FF5E")
        }
        private val bg = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.parseColor("#EE151E18")
        }
        private val bgPressed = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.parseColor("#F5243228")
        }
        private val frostPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.FILL
        }
        private val specularPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            style = Paint.Style.FILL
        }
        private val bitmapPaint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
        private val clipPath = Path()
        private val dstRect = RectF()
        private val fg = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.parseColor("#F1F6EF")
            textSize = 32f
            typeface = Typeface.DEFAULT_BOLD
            textAlign = Paint.Align.CENTER
        }
        var showProgress = false
        var isPressedState = false

        fun quickBlink() {
            blinkUntil = System.currentTimeMillis() + 420L
            invalidate()
        }

        fun setCustomTypeface(tf: Typeface?) {
            fg.typeface = tf?.let { Typeface.create(it, Typeface.BOLD) } ?: Typeface.DEFAULT_BOLD
            invalidate()
        }

        fun setTargetIcon(bmp: Bitmap?) {
            if (targetBitmap !== bmp) {
                targetBitmap = bmp
                invalidate()
            }
        }

        fun setDefaultIcon(bmp: Bitmap?) {
            if (defaultBitmap !== bmp) {
                defaultBitmap = bmp
                invalidate()
            }
        }

        fun setVisualEffects(
            glassEnabled: Boolean,
            glassBlur: Int,
            bgOpacity: Float
        ) {
            this.glassEnabled = glassEnabled
            this.glassBlur = glassBlur.coerceIn(0, 36)
            this.bgOpacity = bgOpacity.coerceIn(0.25f, 1.0f)
            updateThemePaints()
            invalidate()
        }

        fun setThemeAccent(accentColor: Int, isDark: Boolean = true) {
            this.accentColorInt = accentColor
            this.isDarkTheme = isDark
            updateThemePaints()
            invalidate()
        }

        private fun updateThemePaints() {
            val glassRatio = if (glassEnabled) (glassBlur / 36f) else 0f
            val baseAlpha = ((bgOpacity * (1f - glassRatio * 0.16f)).coerceIn(0.30f, 0.96f) * 255).toInt()
            val rgb = accentColorInt and 0x00FFFFFF
            innerBorder.color = rgb or (if (isDarkTheme) (0xB8 shl 24) else (0xD8 shl 24))
            if (isDarkTheme) {
                bg.color = (baseAlpha shl 24) or 0x151E18
                bgPressed.color = (minOf(255, baseAlpha + 18) shl 24) or 0x243228
                fg.color = Color.parseColor("#F1F6EF")
            } else {
                bg.color = (baseAlpha shl 24) or 0xFFFFFF
                bgPressed.color = (minOf(255, baseAlpha + 15) shl 24) or 0xE6E9F0
                fg.color = Color.parseColor("#1A1216")
            }
        }

        override fun onDraw(canvas: Canvas) {
            val cx = width / 2f
            val cy = height / 2f
            val maxR = minOf(width, height) / 2f
            val r = (maxR - 4f).coerceAtLeast(8f)
            val rgb = accentColorInt and 0x00FFFFFF

            // 毛玻璃球体底色（blink 时轻微提亮）
            val blinkActive = System.currentTimeMillis() < blinkUntil
            val baseBg = if (isPressedState || blinkActive) bgPressed else bg
            canvas.drawCircle(cx, cy, r, baseBg)

            if (glassEnabled) {
                val glassRatio = (glassBlur / 36f).coerceIn(0.15f, 1.0f)
                val sheenTop = if (isDarkTheme) {
                    ((0.20f * glassRatio * 255).toInt() shl 24) or 0xFFFFFF
                } else {
                    ((0.55f * glassRatio * 255).toInt() shl 24) or 0xFFFFFF
                }
                val sheenMid = ((0.10f * glassRatio * 255).toInt() shl 24) or rgb
                frostPaint.shader = LinearGradient(
                    cx - r,
                    cy - r,
                    cx + r,
                    cy + r,
                    intArrayOf(sheenTop, sheenMid, Color.TRANSPARENT),
                    floatArrayOf(0f, 0.52f, 1f),
                    Shader.TileMode.CLAMP
                )
                canvas.drawCircle(cx, cy, r, frostPaint)
            }

            // 3. 目标进程图标；无目标时显示本应用图标
            val bmp = targetBitmap ?: defaultBitmap
            if (bmp != null && !bmp.isRecycled) {
                val iconR = (r - 2.6f).coerceAtLeast(4f)
                dstRect.set(cx - iconR, cy - iconR, cx + iconR, cy + iconR)
                val saveCount = canvas.save()
                clipPath.reset()
                clipPath.addCircle(cx, cy, iconR, Path.Direction.CW)
                canvas.clipPath(clipPath)
                canvas.drawBitmap(bmp, null, dstRect, bitmapPaint)
                canvas.restoreToCount(saveCount)
            } else {
                innerBorder.shader = null
                canvas.drawCircle(cx, cy, r * 0.42f, innerBorder)
                canvas.drawCircle(cx, cy, r * 0.14f, fg)
            }

            innerBorder.shader = null
            canvas.drawCircle(cx, cy, r, innerBorder)
        }
    }

    companion object {
        private const val CHANNEL = "gglwb_overlay"
        private const val NOTIFY_ID = 96
        private const val EXTRA_SESSION_ID = "lua_session_id"
        private const val ACTION_SHOW_LUA_PANEL = "com.littlecodesauce.gglwb.ACTION_SHOW_LUA_PANEL"
        const val ACTION_TOGGLE_PANEL = "com.littlecodesauce.gglwb.ACTION_TOGGLE_PANEL"
        const val ACTION_SHOW_PANEL = "com.littlecodesauce.gglwb.ACTION_SHOW_PANEL"
        const val ACTION_HIDE_PANEL = "com.littlecodesauce.gglwb.ACTION_HIDE_PANEL"

        @Volatile
        private var instance: FloatingIconService? = null

        fun showLuaPanel(context: Context, sessionId: Long): Boolean {
            if (!OverlayManager.canDraw(context)) {
                AppLog.add("overlay", "[$sessionId] Lua overlay permission denied")
                Session.toast("脚本悬浮窗需要悬浮窗权限")
                return false
            }
            return start(context, ACTION_SHOW_LUA_PANEL, sessionId)
        }

        fun removeLuaPanel(sessionId: Long) {
            val service = instance ?: return
            if (Looper.myLooper() == Looper.getMainLooper()) {
                service.removeLuaWindowNow(sessionId)
            } else {
                service.mainHandler.post { service.removeLuaWindowNow(sessionId) }
            }
        }

        fun start(context: Context, action: String? = null, sessionId: Long = 0L): Boolean {
            val i = Intent(context, FloatingIconService::class.java).apply {
                if (action != null) this.action = action
                if (sessionId != 0L) putExtra(EXTRA_SESSION_ID, sessionId)
            }
            return runCatching {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
                    context.startForegroundService(i)
                else
                    context.startService(i)
            }.onFailure {
                AppLog.add("overlay", "service start failed: ${it.message}")
            }.isSuccess
        }

        fun stop(context: Context) {
            val service = instance
            if (service != null) {
                service.mainHandler.post { service.stopMainOverlay() }
            } else {
                runCatching {
                    context.stopService(Intent(context, FloatingIconService::class.java))
                }
            }
        }
    }
}
