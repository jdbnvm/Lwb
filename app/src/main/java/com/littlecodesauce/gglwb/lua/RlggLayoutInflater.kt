package com.littlecodesauce.gglwb.lua

import android.graphics.Color
import android.graphics.drawable.Drawable
import android.util.TypedValue
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

internal class RlggLayoutInflater(private val bridge: RlggJavaBridge) {

    fun inflate(rawSpec: Any?, @Suppress("UNUSED_PARAMETER") environment: Any?, group: ViewGroup?): View = bridge.onMain {
        val spec = rawSpec as? Map<*, *> ?: throw IllegalArgumentException("luajava.loadlayout expects a layout table")
        val view = inflateNode(spec)
        group?.addView(view, childParams(group, view, spec))
        view
    }

    private fun inflateNode(spec: Map<*, *>): View {
        val type = value(spec, 1) as? Class<*>
            ?: throw IllegalArgumentException("Layout table index 1 must be an imported View class")
        requireSupported(type)
        val context = bridge.requireContext()
        val view = try {
            type.getConstructor(android.content.Context::class.java).newInstance(context) as View
        } catch (e: ReflectiveOperationException) {
            throw IllegalArgumentException("Cannot create ${type.name}(Context): ${e.message}", e)
        }

        val keys = spec.keys.filterIsInstance<String>().toSet()
        for (key in keys) applyAttribute(view, key, spec[key])
        val width = dimension(spec["layout_width"] ?: RlggLayoutValues.WRAP_CONTENT, RlggLayoutValues.WRAP_CONTENT)
        val height = dimension(spec["layout_height"] ?: RlggLayoutValues.WRAP_CONTENT, RlggLayoutValues.WRAP_CONTENT)
        view.layoutParams = ViewGroup.MarginLayoutParams(width, height).also { params ->
            applyMargins(params, spec)
        }

        if (view is ViewGroup) {
            val children = spec.entries
                .mapNotNull { entry -> (entry.key as? Number)?.toInt()?.takeIf { it >= 2 }?.let { it to entry.value } }
                .sortedBy { it.first }
            for ((_, rawChild) in children) {
                val childSpec = rawChild as? Map<*, *>
                    ?: throw IllegalArgumentException("Layout child must be a table")
                val child = inflateNode(childSpec)
                view.addView(child, childParams(view, child, childSpec))
            }
        } else if (spec.keys.any { it is Number && it.toInt() >= 2 }) {
            throw IllegalArgumentException("${type.name} cannot contain child Views")
        }
        return view
    }

    private fun requireSupported(type: Class<*>) {
        val supported = type == LinearLayout::class.java || type == FrameLayout::class.java ||
            type == TextView::class.java || type == Button::class.java ||
            type == EditText::class.java || type == ScrollView::class.java
        if (!supported) {
            throw IllegalArgumentException(
                "Unsupported loadlayout View ${type.name}; supported: LinearLayout, FrameLayout, TextView, Button, EditText, ScrollView"
            )
        }
    }

    private fun applyAttribute(view: View, key: String, raw: Any?) {
        when (key) {
            "layout_width", "layout_height", "margin", "layout_margin",
            "layout_marginLeft", "layout_marginTop", "layout_marginRight", "layout_marginBottom",
            "layout_marginStart", "layout_marginEnd", "layout_gravity", "layout_weight" -> Unit
            "id" -> view.id = (raw as? Number)?.toInt()
                ?: throw IllegalArgumentException("View id must be numeric")
            "visibility" -> view.visibility = when (raw) {
                is Number -> raw.toInt()
                is String -> when (raw.lowercase()) {
                    "visible" -> View.VISIBLE
                    "invisible" -> View.INVISIBLE
                    "gone" -> View.GONE
                    else -> throw IllegalArgumentException("Unknown visibility: $raw")
                }
                else -> throw IllegalArgumentException("visibility must be numeric or visible/invisible/gone")
            }
            "padding" -> {
                val values = edges(raw, "padding")
                view.setPadding(values[0], values[1], values[2], values[3])
            }
            "gravity" -> {
                val gravity = RlggLayoutValues.gravity(raw)
                when (view) {
                    is LinearLayout -> view.gravity = gravity
                    is TextView -> view.gravity = gravity
                    is FrameLayout -> view.foregroundGravity = gravity
                    else -> throw IllegalArgumentException("gravity is unsupported for ${view.javaClass.name}")
                }
            }
            "orientation" -> {
                val linear = view as? LinearLayout
                    ?: throw IllegalArgumentException("orientation requires LinearLayout")
                linear.orientation = when (raw) {
                    is Number -> if (raw.toInt() == 0) LinearLayout.HORIZONTAL else LinearLayout.VERTICAL
                    is String -> when (raw.lowercase()) {
                        "horizontal" -> LinearLayout.HORIZONTAL
                        "vertical" -> LinearLayout.VERTICAL
                        else -> throw IllegalArgumentException("orientation must be horizontal or vertical")
                    }
                    else -> throw IllegalArgumentException("orientation must be horizontal or vertical")
                }
            }
            "text" -> {
                val text = view as? TextView
                    ?: throw IllegalArgumentException("text requires TextView, Button or EditText")
                text.text = raw?.toString().orEmpty()
            }
            "hint" -> {
                val text = view as? TextView
                    ?: throw IllegalArgumentException("hint requires TextView, Button or EditText")
                text.hint = raw?.toString().orEmpty()
            }
            "textColor" -> {
                val text = view as? TextView
                    ?: throw IllegalArgumentException("textColor requires TextView, Button or EditText")
                text.setTextColor(color(raw))
            }
            "textSize" -> {
                val text = view as? TextView
                    ?: throw IllegalArgumentException("textSize requires TextView, Button or EditText")
                val size = RlggLayoutValues.dimension(raw, RlggDimensionUnit.SP)
                val unit = when (size.unit) {
                    RlggDimensionUnit.PX -> TypedValue.COMPLEX_UNIT_PX
                    RlggDimensionUnit.DP -> TypedValue.COMPLEX_UNIT_DIP
                    RlggDimensionUnit.SP -> TypedValue.COMPLEX_UNIT_SP
                }
                text.setTextSize(unit, size.value)
            }
            "inputType" -> {
                val edit = view as? EditText
                    ?: throw IllegalArgumentException("inputType requires EditText")
                edit.inputType = (raw as? Number)?.toInt()
                    ?: throw IllegalArgumentException("inputType requires a numeric value")
            }
            "singleLine" -> {
                val text = view as? TextView
                    ?: throw IllegalArgumentException("singleLine requires TextView, Button or EditText")
                text.setSingleLine(raw == true)
            }
            "backgroundColor" -> view.setBackgroundColor(color(raw))
            "background", "backgroundDrawable" -> when (raw) {
                is Drawable -> view.background = raw
                else -> view.setBackgroundColor(color(raw))
            }
            "onClick" -> {
                val callback = raw as? RlggLuaCallback
                    ?: throw IllegalArgumentException("onClick must be a Lua function")
                view.setOnClickListener(bridge.callbackProxy(callback, View.OnClickListener::class.java) as View.OnClickListener)
            }
            "onTouch" -> {
                val callback = raw as? RlggLuaCallback
                    ?: throw IllegalArgumentException("onTouch must be a Lua function")
                view.setOnTouchListener(bridge.callbackProxy(callback, View.OnTouchListener::class.java) as View.OnTouchListener)
            }
            else -> throw IllegalArgumentException("Unsupported loadlayout property '$key' for ${view.javaClass.name}")
        }
    }

    private fun childParams(parent: ViewGroup, child: View, spec: Map<*, *>): ViewGroup.LayoutParams {
        val width = dimension(spec["layout_width"] ?: child.layoutParams?.width ?: RlggLayoutValues.WRAP_CONTENT, RlggLayoutValues.WRAP_CONTENT)
        val height = dimension(spec["layout_height"] ?: child.layoutParams?.height ?: RlggLayoutValues.WRAP_CONTENT, RlggLayoutValues.WRAP_CONTENT)
        val params = when (parent) {
            is LinearLayout -> LinearLayout.LayoutParams(width, height).also { lp ->
                spec["layout_weight"]?.let { lp.weight = (it as Number).toFloat() }
                spec["layout_gravity"]?.let { lp.gravity = RlggLayoutValues.gravity(it) }
            }
            is FrameLayout -> FrameLayout.LayoutParams(width, height).also { lp ->
                spec["layout_gravity"]?.let { lp.gravity = RlggLayoutValues.gravity(it) }
            }
            else -> ViewGroup.MarginLayoutParams(width, height)
        }
        applyMargins(params, spec)
        return params
    }

    private fun applyMargins(params: ViewGroup.MarginLayoutParams, spec: Map<*, *>) {
        val raw = spec["margin"] ?: spec["layout_margin"]
        if (raw != null) {
            val values = edges(raw, "margin")
            params.setMargins(values[0], values[1], values[2], values[3])
        }
        spec["layout_marginLeft"]?.let { params.leftMargin = dimension(it, 0) }
        spec["layout_marginTop"]?.let { params.topMargin = dimension(it, 0) }
        spec["layout_marginRight"]?.let { params.rightMargin = dimension(it, 0) }
        spec["layout_marginBottom"]?.let { params.bottomMargin = dimension(it, 0) }
        spec["layout_marginStart"]?.let { params.marginStart = dimension(it, 0) }
        spec["layout_marginEnd"]?.let { params.marginEnd = dimension(it, 0) }
    }

    private fun edges(raw: Any?, property: String): IntArray {
        val values = when (raw) {
            is List<*> -> when (raw.size) {
                1 -> List(4) { raw[0] }
                2 -> listOf(raw[0], raw[1], raw[0], raw[1])
                4 -> raw
                else -> throw IllegalArgumentException("$property list must contain 1, 2 or 4 values")
            }
            is Map<*, *> -> listOf(
                raw["left"] ?: raw["start"] ?: 0,
                raw["top"] ?: 0,
                raw["right"] ?: raw["end"] ?: 0,
                raw["bottom"] ?: 0
            )
            else -> List(4) { raw }
        }
        return IntArray(4) { dimension(values[it], 0) }
    }

    private fun dimension(raw: Any?, defaultPixels: Int): Int {
        if (raw is Int && (raw == RlggLayoutValues.MATCH_PARENT || raw == RlggLayoutValues.WRAP_CONTENT)) return raw
        val value = RlggLayoutValues.dimension(raw)
        if (value.unit == RlggDimensionUnit.PX && value.value == defaultPixels.toFloat() && defaultPixels < 0) {
            return defaultPixels
        }
        val metrics = bridge.requireContext().resources.displayMetrics
        return when (value.unit) {
            RlggDimensionUnit.PX -> value.value.toInt()
            RlggDimensionUnit.DP -> (value.value * metrics.density).toInt()
            RlggDimensionUnit.SP -> (value.value * metrics.scaledDensity).toInt()
        }
    }

    private fun color(raw: Any?): Int = when (raw) {
        is Number -> raw.toInt()
        is String -> try {
            Color.parseColor(raw)
        } catch (e: IllegalArgumentException) {
            throw IllegalArgumentException("Invalid Android color: $raw", e)
        }
        else -> throw IllegalArgumentException("Color must be an integer or #RGB/#ARGB/#RRGGBB/#AARRGGBB string")
    }

    private fun value(spec: Map<*, *>, index: Int): Any? = spec.entries.firstOrNull {
        (it.key as? Number)?.toInt() == index
    }?.value
}
