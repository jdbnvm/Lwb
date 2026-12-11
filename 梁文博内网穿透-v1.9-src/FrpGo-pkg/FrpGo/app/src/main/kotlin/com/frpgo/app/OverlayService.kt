package com.frpgo.app

import android.app.Service
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.provider.Settings
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.TextView

/**
 * 悬浮窗：一是让 App 进程保持"可见"（系统更不容易杀），二是随时能看到隧道状态。
 *
 * 展开态是一枚胶囊，右侧的「—」可以手动收起；8 秒没碰会自动缩成一个小圆点贴边，
 * 点一下圆点再展开。收起后拖动是小圆点跟着走，松手吸边，不会误展开。
 */
class OverlayService : Service() {

    companion object {
        const val ACTION_START = "com.frpgo.app.overlay.START"
        const val ACTION_STOP = "com.frpgo.app.overlay.STOP"

        private const val IDLE_COLLAPSE_MS = 8000L
        private const val BUBBLE_DP = 46
        private const val DOT_ACTIVE = "#2E7D32"
        private const val DOT_IDLE = "#8A8A8A"
        private const val DOT_WARN = "#E07B00"
        private const val DOT_ERR = "#C62828"

        fun start(ctx: Context) {
            try {
                ctx.startService(Intent(ctx, OverlayService::class.java).setAction(ACTION_START))
            } catch (_: Exception) {
            }
        }

        fun stop(ctx: Context) {
            try {
                ctx.startService(Intent(ctx, OverlayService::class.java).setAction(ACTION_STOP))
            } catch (_: Exception) {
            }
        }
    }

    private var wm: WindowManager? = null
    private var root: FrameLayout? = null
    private var pill: LinearLayout? = null
    private var bubble: TextView? = null
    private var dot: TextView? = null
    private var line1: TextView? = null
    private var line2: TextView? = null
    private val params = WindowManager.LayoutParams()

    private var handler: Handler? = null
    private var updateLoop: Runnable? = null
    private var collapseTask: Runnable? = null

    private var collapsed = false
    private var expandX = 0

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            teardown()
            stopSelf()
            return START_NOT_STICKY
        }
        if (!Settings.canDrawOverlays(this)) {
            stopSelf()
            return START_NOT_STICKY
        }
        if (root == null) show()
        startLoop()
        scheduleCollapse()
        return START_STICKY
    }

    override fun onDestroy() {
        teardown()
        super.onDestroy()
    }

    private fun dp(v: Int): Int = (v * resources.displayMetrics.density).toInt()

    private fun show() {
        val mgr = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        wm = mgr

        val frame = FrameLayout(this).apply {
            background = GradientDrawable().apply {
                cornerRadius = dp(20).toFloat()
                setColor(Color.parseColor("#E6101826"))
                setStroke(dp(1), Color.parseColor("#4D57C7F0"))
            }
            elevation = dp(6).toFloat()
        }

        // ---------- 展开态：胶囊 ----------
        val box = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(12), dp(8), dp(10), dp(8))
        }
        val row = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        dot = TextView(this).apply {
            text = "●"
            setTextColor(Color.parseColor(DOT_IDLE))
            textSize = 11f
        }
        line1 = TextView(this).apply {
            text = "梁文博"
            setTextColor(Color.WHITE)
            textSize = 13f
            setPadding(dp(6), 0, dp(8), 0)
            maxLines = 1
        }
        val flexible = View(this).apply {
            layoutParams = LinearLayout.LayoutParams(0, 0, 1f)
        }
        val fold = TextView(this).apply {
            text = "收起"
            setTextColor(Color.parseColor("#DCE8F6"))
            textSize = 11f
            setPadding(dp(10), dp(5), dp(10), dp(5))
            background = GradientDrawable().apply {
                cornerRadius = dp(10).toFloat()
                setColor(Color.parseColor("#33FFFFFF"))
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { leftMargin = dp(8) }
            setOnClickListener { collapse() }
        }
        row.addView(dot)
        row.addView(line1)
        row.addView(flexible)
        row.addView(fold)

        line2 = TextView(this).apply {
            text = ""
            setTextColor(Color.parseColor("#B9C4D2"))
            textSize = 10f
            maxLines = 1
            setPadding(dp(1), dp(3), 0, 0)
        }
        box.addView(row)
        box.addView(line2)

        // ---------- 收起态：只有一个圆点，精确居中 ----------
        val bub = TextView(this).apply {
            text = "●"
            setTextColor(Color.parseColor(DOT_IDLE))
            textSize = 13f
            gravity = Gravity.CENTER
            includeFontPadding = false
            visibility = View.GONE
        }

        frame.addView(box, FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.WRAP_CONTENT,
            FrameLayout.LayoutParams.WRAP_CONTENT
        ))
        frame.addView(bub, FrameLayout.LayoutParams(dp(BUBBLE_DP), dp(BUBBLE_DP)))

        pill = box
        bubble = bub

        params.apply {
            width = WindowManager.LayoutParams.WRAP_CONTENT
            height = WindowManager.LayoutParams.WRAP_CONTENT
            type = WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
            flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
            format = PixelFormat.TRANSLUCENT
            gravity = Gravity.TOP or Gravity.START
            x = dp(12)
            y = dp(120)
        }

        frame.setOnTouchListener(object : View.OnTouchListener {
            var downX = 0f
            var downY = 0f
            var startX = 0
            var startY = 0
            var moved = false

            override fun onTouch(v: View, e: MotionEvent): Boolean {
                when (e.action) {
                    MotionEvent.ACTION_DOWN -> {
                        downX = e.rawX
                        downY = e.rawY
                        startX = params.x
                        startY = params.y
                        moved = false
                        true
                    }
                    MotionEvent.ACTION_MOVE -> {
                        val dx = e.rawX - downX
                        val dy = e.rawY - downY
                        if (kotlin.math.abs(dx) > dp(6) || kotlin.math.abs(dy) > dp(6)) moved = true
                        if (moved) {
                            params.x = startX + dx.toInt()
                            params.y = startY + dy.toInt()
                            wm?.updateViewLayout(root, params)
                        }
                        true
                    }
                    MotionEvent.ACTION_UP -> {
                        if (moved) {
                            snapToEdge()
                        } else if (collapsed) {
                            expand()          // 只有"点一下"才展开
                        } else {
                            openApp()
                        }
                        scheduleCollapse()
                        true
                    }
                    else -> false
                }
                return true
            }
        })

        try {
            mgr.addView(frame, params)
            root = frame
            refresh()
        } catch (_: Exception) {
            root = null
        }
    }

    private fun startLoop() {
        if (handler != null) return
        val h = Handler(Looper.getMainLooper())
        handler = h
        val loop = object : Runnable {
            override fun run() {
                // 视图被系统移掉（例如权限变化）时尝试重建
                if (root == null && Settings.canDrawOverlays(this@OverlayService)) {
                    show()
                }
                refresh()
                h.postDelayed(this, 1000)
            }
        }
        updateLoop = loop
        h.post(loop)
    }

    private fun openApp() {
        try {
            startActivity(
                Intent(this, MainActivity::class.java)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
            )
        } catch (_: Exception) {
        }
    }

    private fun scheduleCollapse() {
        val h = handler ?: return
        collapseTask?.let { h.removeCallbacks(it) }
        val r = Runnable { collapse() }
        collapseTask = r
        h.postDelayed(r, IDLE_COLLAPSE_MS)
    }

    /** 手动或自动收起：只留圆点并贴边 */
    private fun collapse() {
        val frame = root ?: return
        if (collapsed) return
        collapsed = true
        expandX = params.x
        pill?.visibility = View.GONE
        bubble?.visibility = View.VISIBLE
        params.width = dp(BUBBLE_DP)
        params.height = dp(BUBBLE_DP)
        snapToEdge()
        handler?.let { h -> collapseTask?.let { h.removeCallbacks(it) } }
    }

    private fun expand() {
        val frame = root ?: return
        collapsed = false
        bubble?.visibility = View.GONE
        pill?.visibility = View.VISIBLE
        params.width = WindowManager.LayoutParams.WRAP_CONTENT
        params.height = WindowManager.LayoutParams.WRAP_CONTENT
        refresh()
        params.x = expandX.coerceAtLeast(0)
        try {
            wm?.updateViewLayout(frame, params)
        } catch (_: Exception) {
        }
        scheduleCollapse()
    }

    /** 松手后吸到最近的屏幕边 */
    private fun snapToEdge() {
        val frame = root ?: return
        val screenW = resources.displayMetrics.widthPixels
        val w = dp(BUBBLE_DP)
        val curW = if (collapsed) w else (frame.width.takeIf { it > 0 } ?: dp(140))
        val center = params.x + curW / 2
        params.x = if (center < screenW / 2) 0 else (screenW - curW).coerceAtLeast(0)
        try {
            wm?.updateViewLayout(frame, params)
        } catch (_: Exception) {
        }
    }

    private fun refresh() {
        val cf = CfEngine.state
        val frp = FrpEngine.state
        val info = when {
            cf == CfState.ONLINE -> Triple(
                DOT_ACTIVE, "快速隧道 在线", CfEngine.url.ifEmpty { CfEngine.target }
            )
            frp == EngState.RUNNING -> Triple(
                DOT_ACTIVE,
                if (FrpEngine.starting) "frp 连接中…" else "frp 运行中 · ${FrpEngine.connected} 条",
                FrpEngine.label.ifEmpty { "" }
            )
            cf == CfState.STARTING -> Triple(DOT_WARN, "正在连接…", CfEngine.message.ifEmpty { "" })
            cf == CfState.ERROR -> Triple(DOT_ERR, "快速隧道出错", CfEngine.message.ifEmpty { "" })
            frp == EngState.ERROR -> Triple(DOT_ERR, "frp 出错", FrpEngine.lastError.take(40))
            else -> Triple(DOT_IDLE, "未运行", "点我打开梁文博内网穿透")
        }
        val (color, title, sub) = info
        dot?.setTextColor(Color.parseColor(color))
        bubble?.setTextColor(Color.parseColor(color))
        line1?.text = title
        if (!collapsed) {
            line2?.text = sub
            line2?.visibility = if (sub.isEmpty()) View.GONE else View.VISIBLE
        }
    }

    private fun teardown() {
        updateLoop?.let { handler?.removeCallbacks(it) }
        collapseTask?.let { handler?.removeCallbacks(it) }
        updateLoop = null
        collapseTask = null
        handler = null
        try {
            root?.let { wm?.removeView(it) }
        } catch (_: Exception) {
        }
        root = null
    }
}
