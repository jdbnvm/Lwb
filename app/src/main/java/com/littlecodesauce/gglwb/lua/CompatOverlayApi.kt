package com.littlecodesauce.gglwb.lua

import android.annotation.SuppressLint
import android.content.Context
import android.graphics.BitmapFactory
import android.graphics.Color
import android.graphics.PixelFormat
import android.os.Build
import android.provider.Settings
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.ImageView
import android.widget.TextView
import com.littlecodesauce.gglwb.core.Session
import java.net.URL

/**
 * ELGG `drawText` / `image` 的真实屏幕叠加实现。
 *
 * 使用系统的 TYPE_APPLICATION_OVERLAY 窗口，需要悬浮窗权限；没有权限时返回 null，
 * 与 ELGG 的行为保持一致（调用方得到 nil）。
 */
internal object CompatOverlayApi {
    private class Entry(
        val view: View,
        val params: WindowManager.LayoutParams,
        val textView: TextView?,
        val imageView: ImageView?,
        val sessionId: Long
    )

    private val lock = Any()
    private val entries = LinkedHashMap<Int, Entry>()
    private var seq = 1000
    private var secure = false

    fun drawText(sessionId: Long, text: String, color: String, x: Int, y: Int, sizeSp: Int): Int? {
        if (text.isEmpty()) return null
        val ctx = Session.appContextForLua() ?: return null
        if (!canOverlay(ctx)) return null
        synchronized(lock) {
            pruneInactiveLocked()
            val wm = windowManager(ctx) ?: return null
            val view = TextView(ctx).apply {
                this.text = text
                setTextColor(parseColor(color))
                textSize = sizeSp.coerceIn(6, 200).toFloat()
                setShadowLayer(4f, 0f, 0f, Color.BLACK)
            }
            val params = baseParams(x, y).apply {
                width = WindowManager.LayoutParams.WRAP_CONTENT
                height = WindowManager.LayoutParams.WRAP_CONTENT
            }
            if (secure) params.flags = params.flags or WindowManager.LayoutParams.FLAG_SECURE
            return runCatching {
                wm.addView(view, params)
                val id = ++seq
                entries[id] = Entry(view, params, view, null, sessionId)
                id
            }.getOrNull()
        }
    }

    fun updateText(
        sessionId: Long,
        id: Int,
        text: String,
        color: String,
        x: Int,
        y: Int,
        sizeSp: Int
    ): Boolean {
        val ctx = Session.appContextForLua() ?: return false
        synchronized(lock) {
            val entry = entries[id] ?: return false
            val view = entry.textView ?: return false
            val wm = windowManager(ctx) ?: return false
            if (text.isNotEmpty()) view.text = text
            if (color.isNotEmpty()) view.setTextColor(parseColor(color))
            if (sizeSp > 0) view.textSize = sizeSp.coerceIn(6, 200).toFloat()
            if (x != Int.MIN_VALUE) entry.params.x = x
            if (y != Int.MIN_VALUE) entry.params.y = y
            return runCatching { wm.updateViewLayout(view, entry.params); true }.getOrDefault(false)
        }
    }

    fun showImage(sessionId: Long, src: String): Int? {
        if (src.isEmpty()) return null
        val ctx = Session.appContextForLua() ?: return null
        if (!canOverlay(ctx)) return null
        synchronized(lock) {
            pruneInactiveLocked()
            val wm = windowManager(ctx) ?: return null
            val view = ImageView(ctx).apply {
                adjustViewBounds = true
            }
            val params = baseParams(0, 0).apply {
                width = WindowManager.LayoutParams.WRAP_CONTENT
                height = WindowManager.LayoutParams.WRAP_CONTENT
                gravity = Gravity.CENTER
            }
            if (secure) params.flags = params.flags or WindowManager.LayoutParams.FLAG_SECURE
            return runCatching {
                wm.addView(view, params)
                val id = ++seq
                entries[id] = Entry(view, params, null, view, sessionId)
                loadImage(view, src)
                id
            }.getOrNull()
        }
    }

    fun setVisible(id: Int, visible: Boolean): Boolean {
        synchronized(lock) {
            val entry = entries[id] ?: return false
            entry.view.visibility = if (visible) View.VISIBLE else View.GONE
            return true
        }
    }

    fun remove(id: Int): Boolean {
        val ctx = Session.appContextForLua() ?: return false
        synchronized(lock) {
            val entry = entries.remove(id) ?: return false
            val wm = windowManager(ctx)
            runCatching { wm?.removeView(entry.view) }
            return true
        }
    }

    fun setSecure(flag: Boolean): Boolean {
        secure = flag
        val ctx = Session.appContextForLua() ?: return false
        synchronized(lock) {
            val wm = windowManager(ctx) ?: return false
            entries.values.forEach { entry ->
                entry.params.flags = if (flag) {
                    entry.params.flags or WindowManager.LayoutParams.FLAG_SECURE
                } else {
                    entry.params.flags and WindowManager.LayoutParams.FLAG_SECURE.inv()
                }
                runCatching { wm.updateViewLayout(entry.view, entry.params) }
            }
            return true
        }
    }

    private fun loadImage(view: ImageView, src: String) {
        if (src.startsWith("http://", true) || src.startsWith("https://", true)) {
            Thread {
                runCatching {
                    URL(src).openStream().use { BitmapFactory.decodeStream(it) }
                }.getOrNull()?.let { bitmap ->
                    view.post { view.setImageBitmap(bitmap) }
                }
            }.apply { isDaemon = true }.start()
        } else {
            runCatching { BitmapFactory.decodeFile(src) }.getOrNull()?.let(view::setImageBitmap)
        }
    }

    private fun pruneInactiveLocked() {
        if (entries.isEmpty()) return
        val ctx = Session.appContextForLua()
        val wm = ctx?.let { windowManager(it) }
        val iterator = entries.entries.iterator()
        while (iterator.hasNext()) {
            val item = iterator.next()
            if (!LuaScriptEngine.isActiveSession(item.value.sessionId)) {
                runCatching { wm?.removeView(item.value.view) }
                iterator.remove()
            }
        }
    }

    @SuppressLint("RtlHardcoded")
    private fun baseParams(x: Int, y: Int): WindowManager.LayoutParams {
        val type = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }
        return WindowManager.LayoutParams(
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            type,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            this.x = x
            this.y = y
        }
    }

    private fun canOverlay(ctx: Context): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.M || Settings.canDrawOverlays(ctx)

    private fun windowManager(ctx: Context): WindowManager? =
        runCatching { ctx.getSystemService(Context.WINDOW_SERVICE) as? WindowManager }.getOrNull()

    private fun parseColor(text: String): Int {
        val trimmed = text.trim()
        if (trimmed.isEmpty()) return Color.WHITE
        return runCatching { Color.parseColor(trimmed) }.getOrElse {
            runCatching { Color.parseColor("#$trimmed") }.getOrElse {
                trimmed.toLongOrNull()?.let { it.toInt() } ?: Color.WHITE
            }
        }
    }
}
