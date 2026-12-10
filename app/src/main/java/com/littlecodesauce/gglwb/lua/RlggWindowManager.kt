package com.littlecodesauce.gglwb.lua

import android.annotation.SuppressLint
import android.graphics.PixelFormat
import android.os.Build
import android.provider.Settings
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.webkit.WebView
import org.json.JSONArray
import org.json.JSONObject
import java.util.IdentityHashMap
import java.util.concurrent.CopyOnWriteArraySet
import kotlin.math.roundToInt

internal class RlggWindowManager(private val bridge: RlggJavaBridge) {
    private class Entry {
        var params: WindowManager.LayoutParams? = null
        var added: Boolean = false
        var moveable: Boolean = false
        var savedVisibility: Int? = null
        var policyVisibility: Int? = null
        var policyAlpha: Float? = null
        val callbacks = LinkedHashMap<String, RlggLuaCallback>()
        val tags = LinkedHashMap<String, Any?>()
        var lastRawX = 0f
        var lastRawY = 0f
        var startRawX = 0f
        var startRawY = 0f
        var startX = 0
        var startY = 0
    }

    private val lock = Any()
    private val entries = IdentityHashMap<View, Entry>()
    private var closed = false

    init {
        activeManagers.add(this)
    }

    fun dispatch(fn: String, args: JSONArray): Any? = when (fn) {
        "BindView" -> {
            val view = view(args.opt(0))
            synchronized(lock) { entries.getOrPut(view) { Entry() } }
            true
        }
        "AddView" -> addView(view(args.opt(0)), bridge.decode(args.opt(1)))
        "RemoveView" -> removeView(view(args.opt(0)), destroy = false)
        "UpdateViewLayout" -> updateViewLayout(view(args.opt(0)), bridge.decode(args.opt(1)))
        "UpdateView" -> updateView(view(args.opt(0)))
        "GetLayoutParams" -> layoutParams(view(args.opt(0)))
        "ContainsView" -> synchronized(lock) { entries[view(args.opt(0))]?.added == true }
        "Hide" -> setHidden(view(args.opt(0)), true)
        "Show" -> setHidden(view(args.opt(0)), false)
        "HideAll" -> setAllHidden(true)
        "ShowAll" -> setAllHidden(false)
        "SetVisibility" -> setVisibility(view(args.opt(0)), args.optInt(1))
        "Destroy" -> removeView(view(args.opt(0)), destroy = true)
        "DestroyAll", "Exit" -> destroyAll()
        "SetMoveable" -> setMoveable(view(args.opt(0)), args.optBoolean(1))
        "AddOnTouchListener" -> addTouch(
            view(args.opt(0)), args.optString(1), bridge.decode(args.opt(2)) as? RlggLuaCallback
        )
        "RemoveOnTouchListener" -> removeTouch(view(args.opt(0)), args.optString(1), all = false)
        "RemoveAllOnTouchListener", "CancelOnTouchListener" ->
            removeTouch(view(args.opt(0)), "", all = true)
        "NewWindowManagerLayoutParams" -> params(bridge.decode(args.opt(0)), null)
        "GetInstance" -> windowManager()
        "GetContext" -> bridge.requireContext()
        "SetTag" -> setTag(view(args.opt(0)), args.optString(1), bridge.decode(args.opt(2)))
        "GetTag" -> synchronized(lock) { entries[view(args.opt(0))]?.tags?.get(args.optString(1)) }
        else -> throw IllegalArgumentException("Unsupported windowManager method: $fn")
    }

    fun close() {
        synchronized(lock) {
            if (closed) return
            closed = true
        }
        destroyAll()
        activeManagers.remove(this)
    }

    private fun addView(view: View, rawParams: Any?): Boolean = bridge.onMain {
        ensureOverlayPermission()
        val entry = synchronized(lock) { entries.getOrPut(view) { Entry() } }
        if (entry.added) throw IllegalStateException("View is already attached to this session WindowManager")
        val params = params(rawParams, entry.params)
        entry.params = params
        windowManager().addView(view, params)
        entry.added = true
        refreshTouchListener(view, entry)
        applyHidePolicy(view, entry)
        true
    }

    private fun removeView(view: View, destroy: Boolean): Boolean = bridge.onMain {
        val entry = synchronized(lock) { entries[view] }
        if (entry?.added == true) {
            runCatching { windowManager().removeViewImmediate(view) }
            entry.added = false
        }
        if (entry != null) {
            view.setOnTouchListener(null)
            entry.callbacks.clear()
            if (destroy) {
                synchronized(lock) { entries.remove(view) }
                if (view is WebView) runCatching { view.destroy() }
            }
        }
        true
    }

    private fun updateViewLayout(view: View, rawParams: Any?): Boolean = bridge.onMain {
        val entry = requireEntry(view)
        val updated = params(rawParams, entry.params)
        entry.params = updated
        if (entry.added) windowManager().updateViewLayout(view, updated)
        true
    }

    private fun updateView(view: View): Boolean = bridge.onMain {
        val entry = requireEntry(view)
        val params = entry.params ?: throw IllegalStateException("View has no WindowManager.LayoutParams")
        if (entry.added) windowManager().updateViewLayout(view, params)
        true
    }

    private fun layoutParams(view: View): WindowManager.LayoutParams = synchronized(lock) {
        val entry = entries.getOrPut(view) { Entry() }
        (view.layoutParams as? WindowManager.LayoutParams)?.let { entry.params = it }
        entry.params ?: params(null, null).also { entry.params = it }
    }

    private fun setHidden(view: View, hidden: Boolean): Boolean = bridge.onMain {
        val entry = requireEntry(view)
        if (hidden) {
            if (entry.savedVisibility == null) entry.savedVisibility = view.visibility
            view.visibility = View.GONE
        } else {
            view.visibility = entry.savedVisibility ?: View.VISIBLE
            entry.savedVisibility = null
        }
        true
    }

    private fun setAllHidden(hidden: Boolean): Boolean = bridge.onMain {
        val snapshot = synchronized(lock) { entries.entries.toList() }
        for ((view, entry) in snapshot) {
            if (!entry.added) continue
            if (hidden) {
                if (view.visibility == View.VISIBLE) {
                    entry.savedVisibility = view.visibility
                    view.visibility = View.GONE
                }
            } else if (entry.savedVisibility != null) {
                view.visibility = entry.savedVisibility ?: View.VISIBLE
                entry.savedVisibility = null
            }
        }
        true
    }

    private fun setVisibility(view: View, visibility: Int): Boolean = bridge.onMain {
        require(visibility == View.VISIBLE || visibility == View.INVISIBLE || visibility == View.GONE) {
            "Visibility must be 0 (VISIBLE), 4 (INVISIBLE) or 8 (GONE)"
        }
        view.visibility = visibility
        true
    }

    private fun destroyAll(): Boolean {
        val snapshot = synchronized(lock) { entries.keys.toList() }
        snapshot.forEach { removeView(it, destroy = true) }
        synchronized(lock) { entries.clear() }
        return true
    }

    private fun setMoveable(view: View, moveable: Boolean): Boolean = bridge.onMain {
        val entry = requireEntry(view)
        entry.moveable = moveable
        refreshTouchListener(view, entry)
        true
    }

    private fun addTouch(view: View, callbackId: String, callback: RlggLuaCallback?): Boolean = bridge.onMain {
        if (callback == null || callback.id != callbackId || callbackId.isBlank()) {
            throw IllegalArgumentException("addOnTouchListener expects a registered Lua function")
        }
        val entry = requireEntry(view)
        entry.callbacks[callbackId] = callback
        refreshTouchListener(view, entry)
        true
    }

    private fun removeTouch(view: View, callbackId: String, all: Boolean): Boolean = bridge.onMain {
        val entry = requireEntry(view)
        if (all) entry.callbacks.clear() else entry.callbacks.remove(callbackId)
        refreshTouchListener(view, entry)
        true
    }

    @SuppressLint("ClickableViewAccessibility")
    private fun refreshTouchListener(view: View, entry: Entry) {
        if (entry.callbacks.isEmpty() && !entry.moveable) {
            view.setOnTouchListener(null)
            return
        }
        view.setOnTouchListener { _, event ->
            if (entry.moveable) handleMove(view, entry, event)
            entry.callbacks.keys.toList().forEach { callbackId ->
                bridge.enqueueCallback(callbackId, arrayOf(view, event))
            }
            true
        }
    }

    private fun handleMove(view: View, entry: Entry, event: MotionEvent) {
        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                val params = entry.params ?: return
                entry.startRawX = event.rawX
                entry.startRawY = event.rawY
                entry.startX = params.x
                entry.startY = params.y
                entry.lastRawX = params.x.toFloat()
                entry.lastRawY = params.y.toFloat()
            }
            MotionEvent.ACTION_MOVE -> {
                val params = entry.params ?: return
                val nextX = entry.startX + (event.rawX - entry.startRawX).roundToInt()
                val nextY = entry.startY + (event.rawY - entry.startRawY).roundToInt()
                if (nextX == entry.lastRawX.toInt() && nextY == entry.lastRawY.toInt()) return
                params.x = nextX
                params.y = nextY
                entry.lastRawX = nextX.toFloat()
                entry.lastRawY = nextY.toFloat()
                if (entry.added) windowManager().updateViewLayout(view, params)
            }
        }
    }

    private fun setTag(view: View, key: String, value: Any?): Boolean {
        val entry = synchronized(lock) { entries.getOrPut(view) { Entry() } }
        entry.tags[key] = value ?: JSONObject.NULL
        return true
    }

    private fun params(raw: Any?, current: WindowManager.LayoutParams?): WindowManager.LayoutParams {
        if (raw is WindowManager.LayoutParams) {
            raw.type = WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
            return raw
        }
        val result = WindowManager.LayoutParams()
        if (current != null) result.copyFrom(current)
        if (current == null) {
            result.width = WindowManager.LayoutParams.WRAP_CONTENT
            result.height = WindowManager.LayoutParams.WRAP_CONTENT
            result.gravity = Gravity.CENTER
            result.flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
            result.format = PixelFormat.RGBA_8888
        }
        if (raw != null) {
            val values = raw as? Map<*, *>
                ?: throw IllegalArgumentException("Window layout params must be a table or WindowManager.LayoutParams")
            for ((key, value) in values) {
                if (key !is String || value !is Number) {
                    throw IllegalArgumentException("Window layout param values must be numeric: $key")
                }
                when (key) {
                    "width" -> result.width = value.toInt()
                    "height" -> result.height = value.toInt()
                    "x" -> result.x = value.toInt()
                    "y" -> result.y = value.toInt()
                    "gravity" -> result.gravity = value.toInt()
                    "flags" -> result.flags = value.toInt()
                    "format" -> result.format = value.toInt()
                    "type" -> Unit // Overlay type is enforced below.
                    "alpha" -> result.alpha = value.toFloat()
                    "softInputMode" -> result.softInputMode = value.toInt()
                    "windowAnimations" -> result.windowAnimations = value.toInt()
                    else -> throw IllegalArgumentException("Unsupported WindowManager.LayoutParams field: $key")
                }
            }
        }
        result.type = WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        return result
    }

    private fun requireEntry(view: View): Entry = synchronized(lock) {
        entries[view] ?: throw IllegalStateException("View is not bound to this session windowManager")
    }

    private fun view(raw: Any?): View = bridge.decode(raw) as? View
        ?: throw IllegalArgumentException("windowManager expects an Android View handle")

    private fun windowManager(): WindowManager = bridge.requireContext().getSystemService(WindowManager::class.java)
        ?: throw IllegalStateException("Android WindowManager service is unavailable")

    private fun ensureOverlayPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M && !Settings.canDrawOverlays(bridge.requireContext())) {
            throw SecurityException("RLGG windowManager requires SYSTEM_ALERT_WINDOW (悬浮窗) permission")
        }
    }

    private fun applyHidePolicy() = bridge.onMain {
        val snapshot = synchronized(lock) { entries.entries.toList() }
        for ((view, entry) in snapshot) {
            if (entry.added) applyHidePolicy(view, entry)
        }
    }

    /** 仅改变 RLGG 窗口的显示状态，不声称绕过任何游戏检测。调用必须位于主线程。 */
    private fun applyHidePolicy(view: View, entry: Entry) {
        if (entry.policyVisibility == null) entry.policyVisibility = view.visibility
        if (entry.policyAlpha == null) entry.policyAlpha = view.alpha
        if (currentHideLevel == 3) {
            view.visibility = View.GONE
            return
        }
        entry.policyVisibility?.let { view.visibility = it }
        entry.policyVisibility = null
        val originalAlpha = entry.policyAlpha ?: 1f
        view.alpha = when (currentHideLevel) {
            1 -> originalAlpha * 0.8f
            2 -> originalAlpha * 0.55f
            else -> originalAlpha
        }
        if (currentHideLevel == 0) entry.policyAlpha = null
    }

    companion object {
        private val activeManagers = CopyOnWriteArraySet<RlggWindowManager>()

        @Volatile
        private var currentHideLevel: Int = 0

        fun applyGameHideLevel(level: Int) {
            currentHideLevel = level.coerceIn(0, 3)
            activeManagers.forEach { manager ->
                if (!manager.closed) runCatching { manager.applyHidePolicy() }
            }
        }
    }
}
