package com.littlecodesauce.gglwb.service

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.Point
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.util.TypedValue
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.ImageView
import androidx.core.app.NotificationCompat
import com.littlecodesauce.gglwb.MainActivity
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.music.MusicFloatingPanel
import com.littlecodesauce.gglwb.music.MusicLibrary
import com.littlecodesauce.gglwb.music.MusicPlayerController
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import kotlin.math.abs

/** 独立音乐前台服务：一个可拖动悬浮球、一个可拖动 Compose 面板及独立 MediaPlayer。 */
class MusicPlayerService : Service() {
    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private val mainHandler = Handler(Looper.getMainLooper())
    private lateinit var windowManager: WindowManager
    private lateinit var library: MusicLibrary
    private lateinit var controller: MusicPlayerController

    private var ballView: ImageView? = null
    private var ballParams: WindowManager.LayoutParams? = null
    private var panelRoot: FrameLayout? = null
    private var panelParams: WindowManager.LayoutParams? = null
    private var panelCompose: ComposePanel? = null
    private var panelShown = false
    private var stopping = false
    private var screenWidth = 1080
    private var screenHeight = 1920

    override fun onCreate() {
        super.onCreate()
        instance = this
        runningState.value = true
        windowManager = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        readScreenSize()
        library = MusicLibrary.get(this)
        controller = MusicPlayerController(
            context = this,
            library = library,
            scope = serviceScope,
            onError = Session::toast
        )
        createNotificationChannel()
        updateNotification(MusicPlaybackStateForNotification.Idle)
        serviceScope.launch {
            controller.state.collect { state ->
                val title = library.tracks.value.firstOrNull { it.id == state.currentTrackId }?.title
                updateNotification(
                    when {
                        state.isPreparing -> MusicPlaybackStateForNotification.Preparing(title)
                        state.isPlaying -> MusicPlaybackStateForNotification.Playing(title)
                        state.currentTrackId != null -> MusicPlaybackStateForNotification.Paused(title)
                        else -> MusicPlaybackStateForNotification.Idle
                    }
                )
            }
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (stopping) return START_NOT_STICKY
        if (intent?.action == ACTION_STOP) {
            shutdown()
            return START_NOT_STICKY
        }
        if (OverlayManager.canDraw(this) && ballView == null) buildBall()
        when (intent?.action) {
            ACTION_OPEN, ACTION_SHOW_PANEL -> showPanel()
            ACTION_PLAY -> {
                showPanel()
                intent.getStringExtra(EXTRA_TRACK_ID)?.let(controller::play)
            }
            ACTION_DELETE -> intent.getStringExtra(EXTRA_TRACK_ID)?.let(controller::delete)
        }
        return START_NOT_STICKY
    }

    private fun buildBall() {
        val view = ImageView(this).apply {
            setImageResource(com.littlecodesauce.gglwb.R.drawable.music_ball)
            scaleType = ImageView.ScaleType.FIT_CENTER
            setBackgroundColor(Color.TRANSPARENT)
        }
        val preferences = getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val params = WindowManager.LayoutParams(
            dp(BALL_SIZE_DP),
            dp(BALL_SIZE_DP),
            overlayType(),
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = preferences.getInt(KEY_BALL_X, dp(20))
                .coerceIn(0, (screenWidth - dp(BALL_SIZE_DP)).coerceAtLeast(0))
            y = preferences.getInt(KEY_BALL_Y, dp(180))
                .coerceIn(0, (screenHeight - dp(BALL_SIZE_DP + BALL_BOTTOM_MARGIN_DP)).coerceAtLeast(0))
        }
        attachBallTouch(view, params)
        try {
            windowManager.addView(view, params)
            ballView = view
            ballParams = params
        } catch (error: Throwable) {
            Session.toast("音乐悬浮球创建失败：${error.message.orEmpty()}")
        }
    }

    private fun attachBallTouch(view: View, params: WindowManager.LayoutParams) {
        var downX = 0f
        var downY = 0f
        var startX = 0
        var startY = 0
        var moved = false
        view.setOnTouchListener { _, event ->
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    downX = event.rawX
                    downY = event.rawY
                    startX = params.x
                    startY = params.y
                    moved = false
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = event.rawX - downX
                    val dy = event.rawY - downY
                    if (!moved && (abs(dx) > dp(8) || abs(dy) > dp(8))) moved = true
                    if (moved) {
                        params.x = (startX + dx.toInt())
                            .coerceIn(0, (screenWidth - dp(BALL_SIZE_DP)).coerceAtLeast(0))
                        params.y = (startY + dy.toInt())
                            .coerceIn(0, (screenHeight - dp(BALL_SIZE_DP + BALL_BOTTOM_MARGIN_DP)).coerceAtLeast(0))
                        runCatching { windowManager.updateViewLayout(view, params) }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    if (moved) saveBallPosition(params.x, params.y) else view.performClick()
                    if (!moved) togglePanel()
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

    private fun togglePanel() {
        if (panelShown) hidePanel() else showPanel()
    }

    private fun showPanel() {
        if (!OverlayManager.canDraw(this)) {
            Session.toast("音乐悬浮面板需要悬浮窗权限")
            OverlayManager.requestPermission(this)
            return
        }
        if (panelShown) {
            panelRoot?.visibility = View.VISIBLE
            return
        }
        if (panelRoot == null) {
            val width = (screenWidth - dp(96)).coerceAtLeast(dp(200)).coerceAtMost(dp(330))
            val params = WindowManager.LayoutParams(
                width,
                WindowManager.LayoutParams.WRAP_CONTENT,
                overlayType(),
                WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED or
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                    WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
                PixelFormat.TRANSLUCENT
            ).apply {
                gravity = Gravity.TOP or Gravity.START
                x = ((screenWidth - width) / 2).coerceAtLeast(0)
                y = dp(90)
                OverlayManager.applyPanelWindowBlur(
                    this, true, 20, resources.displayMetrics.density
                )
            }
            val root = createPanelRoot(params)
            val compose = ComposePanel(
                this,
                onClose = { hidePanel() },
                content = {
                    MusicFloatingPanel(
                        controller = controller,
                        library = library,
                        onCollapse = { hidePanel() },
                        onStop = { shutdown() }
                    )
                }
            )
            try {
                compose.attach(root)
                windowManager.addView(root, params)
                panelRoot = root
                panelParams = params
                panelCompose = compose
            } catch (error: Throwable) {
                compose.detach()
                runCatching { windowManager.removeView(root) }
                Session.toast("音乐面板创建失败：${error.message.orEmpty()}")
                return
            }
        }
        panelShown = true
        panelRoot?.visibility = View.VISIBLE
        ballView?.visibility = View.VISIBLE
    }

    private fun createPanelRoot(params: WindowManager.LayoutParams): FrameLayout {
        return object : FrameLayout(this) {
            private var downX = 0f
            private var downY = 0f
            private var initialX = 0
            private var initialY = 0
            private var dragArmed = false
            private var dragging = false

            override fun dispatchKeyEvent(event: KeyEvent): Boolean {
                if (event.keyCode == KeyEvent.KEYCODE_BACK && event.action == KeyEvent.ACTION_UP) {
                    hidePanel()
                    return true
                }
                return super.dispatchKeyEvent(event)
            }

            override fun dispatchTouchEvent(event: MotionEvent): Boolean {
                when (event.actionMasked) {
                    MotionEvent.ACTION_DOWN -> {
                        downX = event.rawX
                        downY = event.rawY
                        initialX = params.x
                        initialY = params.y
                        dragArmed = event.y <= dp(72)
                        dragging = false
                    }
                    MotionEvent.ACTION_MOVE -> {
                        val dx = event.rawX - downX
                        val dy = event.rawY - downY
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
                        params.x = (initialX + (event.rawX - downX).toInt())
                            .coerceIn(0, (screenWidth - dp(48)).coerceAtLeast(0))
                        params.y = (initialY + (event.rawY - downY).toInt())
                            .coerceIn(0, (screenHeight - dp(72)).coerceAtLeast(0))
                        runCatching { windowManager.updateViewLayout(this, params) }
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

    private fun hidePanel() {
        panelShown = false
        panelRoot?.visibility = View.GONE
        ballView?.visibility = View.VISIBLE
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            manager.createNotificationChannel(
                NotificationChannel(CHANNEL_ID, "音乐播放", NotificationManager.IMPORTANCE_LOW).apply {
                    description = "显示音乐播放状态与停止操作"
                }
            )
        }
    }

    private fun updateNotification(state: MusicPlaybackStateForNotification) {
        val launchIntent = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val stopIntent = PendingIntent.getService(
            this,
            1,
            Intent(this, MusicPlayerService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val (title, text) = when (state) {
            MusicPlaybackStateForNotification.Idle -> "GGLwb 音乐播放器" to "点击音乐悬浮球打开面板"
            is MusicPlaybackStateForNotification.Preparing ->
                "GGLwb 音乐播放器" to "正在准备：${state.title.orEmpty()}"
            is MusicPlaybackStateForNotification.Playing ->
                (state.title ?: "GGLwb 音乐播放器") to "正在播放"
            is MusicPlaybackStateForNotification.Paused ->
                (state.title ?: "GGLwb 音乐播放器") to "已暂停"
        }
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_media_play)
            .setContentTitle(title)
            .setContentText(text)
            .setContentIntent(launchIntent)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setCategory(NotificationCompat.CATEGORY_SERVICE)
            .addAction(android.R.drawable.ic_media_pause, "停止", stopIntent)
            .build()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(NOTIFY_ID, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK)
        } else {
            startForeground(NOTIFY_ID, notification)
        }
    }

    private fun shutdown() {
        if (stopping) return
        stopping = true
        controller.release()
        disposeOverlay()
        @Suppress("DEPRECATION")
        stopForeground(true)
        stopSelf()
    }

    private fun disposeOverlay() {
        panelShown = false
        runCatching { panelCompose?.detach() }
        panelRoot?.let { runCatching { windowManager.removeView(it) } }
        ballView?.let { runCatching { windowManager.removeView(it) } }
        panelCompose = null
        panelRoot = null
        panelParams = null
        ballView = null
        ballParams = null
    }

    private fun saveBallPosition(x: Int, y: Int) {
        getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            .putInt(KEY_BALL_X, x)
            .putInt(KEY_BALL_Y, y)
            .apply()
    }

    private fun readScreenSize() {
        @Suppress("DEPRECATION")
        runCatching {
            val point = Point()
            windowManager.defaultDisplay.getRealSize(point)
            screenWidth = point.x
            screenHeight = point.y
        }
    }

    private fun overlayType(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION") WindowManager.LayoutParams.TYPE_PHONE
        }

    private fun dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()

    override fun onDestroy() {
        stopping = true
        controller.release()
        serviceScope.cancel()
        disposeOverlay()
        instance = null
        runningState.value = false
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private sealed interface MusicPlaybackStateForNotification {
        data object Idle : MusicPlaybackStateForNotification
        data class Preparing(val title: String?) : MusicPlaybackStateForNotification
        data class Playing(val title: String?) : MusicPlaybackStateForNotification
        data class Paused(val title: String?) : MusicPlaybackStateForNotification
    }

    companion object {
        private const val CHANNEL_ID = "gglwb_music_playback"
        private const val NOTIFY_ID = 197
        private const val BALL_SIZE_DP = 42
        private const val BALL_BOTTOM_MARGIN_DP = 24
        private const val PREFS = "gg_next_music_overlay"
        private const val KEY_BALL_X = "ball_x"
        private const val KEY_BALL_Y = "ball_y"
        private const val EXTRA_TRACK_ID = "music_track_id"
        private const val ACTION_OPEN = "com.littlecodesauce.gglwb.music.OPEN"
        private const val ACTION_SHOW_PANEL = "com.littlecodesauce.gglwb.music.SHOW_PANEL"
        private const val ACTION_PLAY = "com.littlecodesauce.gglwb.music.PLAY"
        private const val ACTION_DELETE = "com.littlecodesauce.gglwb.music.DELETE"
        private const val ACTION_STOP = "com.littlecodesauce.gglwb.music.STOP"

        @Volatile
        private var instance: MusicPlayerService? = null

        private val runningState = MutableStateFlow(false)
        val running: StateFlow<Boolean> = runningState.asStateFlow()

        val isRunning: Boolean get() = instance != null

        fun open(context: Context): Boolean {
            if (!OverlayManager.canDraw(context)) return startWithOverlay(context, ACTION_OPEN)
            instance?.let { service ->
                service.mainHandler.post { service.showPanel() }
                return true
            }
            return startWithOverlay(context, ACTION_OPEN)
        }

        fun play(context: Context, trackId: String): Boolean {
            if (!OverlayManager.canDraw(context)) return startWithOverlay(context, ACTION_PLAY, trackId)
            instance?.let { service ->
                service.mainHandler.post {
                    service.showPanel()
                    service.controller.play(trackId)
                }
                return true
            }
            return startWithOverlay(context, ACTION_PLAY, trackId)
        }

        /** 所有 UI 删除都经由此入口，确保当前歌曲先由控制器安全切换或停止。 */
        fun delete(context: Context, trackId: String): Boolean {
            instance?.let { service ->
                service.mainHandler.post { service.controller.delete(trackId) }
                return true
            }
            return start(context, ACTION_DELETE, trackId)
        }

        fun stop(context: Context) {
            val service = instance
            if (service != null) {
                service.mainHandler.post { service.shutdown() }
            } else {
                runCatching { context.stopService(Intent(context, MusicPlayerService::class.java)) }
            }
        }

        private fun startWithOverlay(context: Context, action: String, trackId: String? = null): Boolean {
            if (!OverlayManager.canDraw(context)) {
                Session.toast("音乐悬浮窗需要系统悬浮窗权限")
                OverlayManager.requestPermission(context)
                return false
            }
            return start(context, action, trackId)
        }

        private fun start(context: Context, action: String, trackId: String? = null): Boolean {
            val intent = Intent(context, MusicPlayerService::class.java).apply {
                this.action = action
                if (trackId != null) putExtra(EXTRA_TRACK_ID, trackId)
            }
            return runCatching {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    context.startForegroundService(intent)
                } else {
                    context.startService(intent)
                }
            }.onFailure {
                Session.toast("无法启动音乐播放服务：${it.message.orEmpty()}")
            }.isSuccess
        }
    }
}
