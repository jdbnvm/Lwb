package com.littlecodesauce.gglwb.lua

import org.json.JSONArray
import org.json.JSONObject

/**
 * GGLwb Lua 5.5.1 交互弹窗与声明式 UI 协议模型。
 *
 * 为两类场景提供统一数据模型：
 * 1. 原版 GameGuardian 交互弹窗 (`gg.alert`, `gg.choice`, `gg.multiChoice`, `gg.prompt`, `gg.makeRequest` 联网确认)
 * 2. 面向混合插件系统（「Lua 写界面 + C++ 写功能」）的声明式 UI 节点树 (`ui.*`)
 */
sealed class LuaDialogRequest {
    abstract val requestId: Long

    data class Alert(
        override val requestId: Long,
        val text: String,
        val positive: String = "确定",
        val negative: String? = null,
        val neutral: String? = null
    ) : LuaDialogRequest()

    data class Choice(
        override val requestId: Long,
        val items: List<String>,
        val selectedIndex: Int = -1,
        val message: String? = null
    ) : LuaDialogRequest()

    data class MultiChoice(
        override val requestId: Long,
        val items: List<String>,
        val initialSelection: Set<Int> = emptySet(),
        val message: String? = null
    ) : LuaDialogRequest()

    data class PromptField(
        val index: Int,
        val label: String,
        val defaultValue: String,
        val type: String, // text, number, checkbox, file, path, new_file, setting, speed, seekbar
        val seekMin: Double = 0.0,
        val seekMax: Double = 100.0,
        val isSeekBar: Boolean = false
    )

    data class Prompt(
        override val requestId: Long,
        val fields: List<PromptField>
    ) : LuaDialogRequest()

    data class NetworkConsent(
        override val requestId: Long,
        val host: String,
        val url: String
    ) : LuaDialogRequest()
}

/**
 * 声明式 UI 节点（由 Lua `ui.*` 构建并序列化，宿主映射至 GGLwb GgPrimitives / Rose Compose 控件）。
 */
data class LuaUiNode(
    val id: String? = null,
    val type: String,
    val text: String? = null,
    val label: String? = null,
    val subtitle: String? = null,
    val placeholder: String? = null,
    val value: String? = null,
    val checked: Boolean = false,
    val enabled: Boolean = true,
    val filled: Boolean = false,
    val monospace: Boolean = false,
    val tone: String = "default", // default, primary, success, warning, danger, dim
    val min: Float = 0f,
    val max: Float = 100f,
    val sliderValue: Float = 0f,
    val spacing: Int = 8,
    val size: Int = 8,
    val iconName: String? = null,
    val imagePath: String? = null,
    val items: List<String> = emptyList(),
    val selectedIndex: Int = -1,
    val onClickId: String? = null,
    val onChangeId: String? = null,
    val onSelectId: String? = null,
    val onSubmitId: String? = null,
    val children: List<LuaUiNode> = emptyList()
)

data class LuaFunctionItem(
    val id: String,
    val name: String,
    val category: String = "通用",
    val description: String = "",
    val checked: Boolean = false,
    val enabled: Boolean = true,
    val onChangeId: String
)

data class LuaUiPanelState(
    val title: String = "脚本面板",
    val subtitle: String = "",
    val dismissible: Boolean = true,
    val mode: String = "modal",
    val ballText: String = "Lua",
    val kind: String = "declarative",
    val functions: List<LuaFunctionItem> = emptyList(),
    val scriptPath: String = "",
    val scriptLaunchCallbackId: String? = null,
    val root: LuaUiNode
)

data class LuaUiEvent(
    val type: String, // "event" | "closed"
    val callbackId: String? = null,
    val payloadJson: String = "null"
)

data class LuaScriptSessionInfo(
    val sessionId: Long,
    val scriptName: String,
    val dialogPending: Boolean = false
)

internal object LuaUiSessionRouter {
    fun <T> find(sessionId: Long, sessions: Map<Long, T>): T? = sessions[sessionId]
}

data class LuaScriptState(
    val sessionId: Long = 0L,
    val running: Boolean = false,
    val scriptPath: String = "",
    val scriptName: String = "",
    val lastError: String = "",
    val logs: List<String> = emptyList(),
    val uiButtonVisible: Boolean = false,
    val activeDialog: LuaDialogRequest? = null,
    val pendingDialogAvailable: Boolean = false,
    val activeUiPanel: LuaUiPanelState? = null,
    val activeSessions: List<LuaScriptSessionInfo> = emptyList()
)

object LuaUiProtocol {

    fun parsePanel(obj: JSONObject): LuaUiPanelState? =
        (jsonValue(obj) as? Map<String, Any?>)?.let(::parsePanel)

    internal fun parsePanel(values: Map<String, Any?>): LuaUiPanelState? {
        val kind = values.string("kind", "declarative").lowercase()
        val rootValues = values["root"] as? Map<String, Any?>
        if (rootValues == null && kind != "functionpanel") return null
        val functions = if (kind == "functionpanel") {
            (values["functions"] as? List<*>)?.mapNotNull { raw ->
                val fields = raw as? Map<*, *> ?: return@mapNotNull null
                val id = fields["id"]?.toString().orEmpty()
                val name = fields["name"]?.toString().orEmpty()
                val callback = fields["onChangeId"]?.toString().orEmpty()
                if (id.isBlank() || name.isBlank() || callback.isBlank()) return@mapNotNull null
                LuaFunctionItem(
                    id = id,
                    name = name,
                    category = fields["category"]?.toString()?.ifBlank { "通用" } ?: "通用",
                    description = fields["description"]?.toString().orEmpty(),
                    checked = fields["checked"] as? Boolean ?: false,
                    enabled = fields["enabled"] as? Boolean ?: true,
                    onChangeId = callback
                )
            }.orEmpty()
        } else emptyList()
        return LuaUiPanelState(
            title = values.string("title", "脚本面板").ifBlank { "脚本面板" },
            subtitle = values.string("subtitle"),
            dismissible = values.boolean("dismissible", true),
            mode = values.string("mode", "modal").lowercase(),
            ballText = values.string("ballText", "Lua").ifBlank { "Lua" },
            kind = kind,
            functions = functions,
            scriptPath = values.string("scriptPath"),
            scriptLaunchCallbackId = values.string("scriptLaunchCallbackId").takeIf { it.isNotEmpty() },
            root = rootValues?.let(::parseNode) ?: LuaUiNode(type = "column")
        )
    }

    fun parseNode(obj: JSONObject): LuaUiNode =
        parseNode(jsonValue(obj) as Map<String, Any?>)

    internal fun parseNode(values: Map<String, Any?>): LuaUiNode {
        val type = values.string("type", "text").lowercase()
        val children = (values["children"] as? List<*>)?.map { child ->
            (child as? Map<String, Any?>)?.let(::parseNode)
                ?: LuaUiNode(type = "text", text = child?.toString().orEmpty())
        }.orEmpty()
        val items = (values["items"] as? List<*>)?.mapNotNull { item ->
            when (item) {
                null -> null
                is Map<*, *> -> {
                    @Suppress("UNCHECKED_CAST")
                    val fields = item as Map<String, Any?>
                    val label = fields["label"]?.toString()
                    val text = fields["text"]?.toString()
                    label ?: text ?: item.toString()
                }
                else -> item.toString()
            }
        }.orEmpty()

        val rawValue = values["value"]
        val minValue = values.double("min", 0.0).toFloat()
        val numValue = when (rawValue) {
            is Number -> rawValue.toFloat()
            is String -> rawValue.toFloatOrNull() ?: minValue
            else -> minValue
        }

        return LuaUiNode(
            id = values.string("id").takeIf { it.isNotEmpty() },
            type = type,
            text = values["text"]?.toString(),
            label = values["label"]?.toString(),
            subtitle = values["subtitle"]?.toString(),
            placeholder = values["placeholder"]?.toString(),
            value = rawValue?.toString(),
            checked = values.boolean("checked", rawValue as? Boolean ?: false),
            enabled = values.boolean("enabled", true),
            filled = values.boolean("filled", values.string("style") == "primary"),
            monospace = values.boolean("monospace", type == "code"),
            tone = values.string("tone", "default").lowercase(),
            min = minValue,
            max = values.double("max", 100.0).toFloat(),
            sliderValue = numValue,
            spacing = values.int("spacing", 8).coerceIn(0, 48),
            size = values.int("size", 8).coerceIn(1, 96),
            iconName = values.string("name", values.string("icon")).takeIf { it.isNotEmpty() },
            imagePath = values.string("path", values.string("src")).takeIf { it.isNotEmpty() },
            items = items,
            selectedIndex = values.int("selectedIndex", -1),
            onClickId = values.string("onClickId").takeIf { it.isNotEmpty() },
            onChangeId = values.string("onChangeId").takeIf { it.isNotEmpty() },
            onSelectId = values.string("onSelectId").takeIf { it.isNotEmpty() },
            onSubmitId = values.string("onSubmitId").takeIf { it.isNotEmpty() },
            children = children
        )
    }

    private fun Map<String, Any?>.string(key: String, default: String = ""): String =
        this[key]?.toString() ?: default

    private fun Map<String, Any?>.boolean(key: String, default: Boolean): Boolean =
        when (val value = this[key]) {
            is Boolean -> value
            is String -> value.equals("true", ignoreCase = true)
            else -> default
        }

    private fun Map<String, Any?>.double(key: String, default: Double): Double =
        when (val value = this[key]) {
            is Number -> value.toDouble()
            is String -> value.toDoubleOrNull() ?: default
            else -> default
        }

    private fun Map<String, Any?>.int(key: String, default: Int): Int =
        when (val value = this[key]) {
            is Number -> value.toInt()
            is String -> value.toIntOrNull() ?: value.toDoubleOrNull()?.toInt() ?: default
            else -> default
        }

    private fun jsonValue(value: Any?): Any? = when (value) {
        null, JSONObject.NULL -> null
        is JSONObject -> {
            val result = LinkedHashMap<String, Any?>()
            val keys = value.keys()
            while (keys.hasNext()) {
                val key = keys.next()
                result[key] = jsonValue(value.opt(key))
            }
            result
        }
        is JSONArray -> List(value.length()) { index -> jsonValue(value.opt(index)) }
        else -> value
    }

    /**
     * 按节点 `id` 局部增量刷新声明式 UI 树（支持局部更新文本、值、开关状态、列表或子节点）。
     */
    fun patchNode(node: LuaUiNode, targetId: String, patch: JSONObject): LuaUiNode {
        if (node.id == targetId) {
            val updatedChildren = if (patch.has("children")) {
                val arr = patch.optJSONArray("children")
                if (arr != null) {
                    List(arr.length()) { i ->
                        arr.optJSONObject(i)?.let { parseNode(it) } ?: LuaUiNode(type = "text", text = arr.optString(i))
                    }
                } else node.children
            } else node.children

            val updatedItems = if (patch.has("items")) {
                val arr = patch.optJSONArray("items")
                if (arr != null) {
                    List(arr.length()) { i ->
                        when (val item = arr.opt(i)) {
                            is JSONObject -> item.optString("label", item.optString("text", item.toString()))
                            null, JSONObject.NULL -> ""
                            else -> item.toString()
                        }
                    }
                } else node.items
            } else node.items

            val hasVal = patch.has("value") && !patch.isNull("value")
            val rawVal = if (hasVal) patch.opt("value") else null
            return node.copy(
                text = if (patch.has("text")) patch.optString("text") else node.text,
                label = if (patch.has("label")) patch.optString("label") else node.label,
                subtitle = if (patch.has("subtitle")) patch.optString("subtitle") else node.subtitle,
                placeholder = if (patch.has("placeholder")) patch.optString("placeholder") else node.placeholder,
                value = if (hasVal) rawVal.toString() else node.value,
                checked = if (patch.has("checked")) patch.optBoolean("checked", node.checked) else node.checked,
                enabled = if (patch.has("enabled")) patch.optBoolean("enabled", node.enabled) else node.enabled,
                filled = if (patch.has("filled")) patch.optBoolean("filled", node.filled) else node.filled,
                tone = if (patch.has("tone")) patch.optString("tone", node.tone).lowercase() else node.tone,
                sliderValue = if (rawVal is Number) rawVal.toFloat() else node.sliderValue,
                items = updatedItems,
                selectedIndex = if (patch.has("selectedIndex")) patch.optInt("selectedIndex", node.selectedIndex) else node.selectedIndex,
                onClickId = if (patch.has("onClickId")) patch.optString("onClickId").takeIf { it.isNotEmpty() } else node.onClickId,
                onChangeId = if (patch.has("onChangeId")) patch.optString("onChangeId").takeIf { it.isNotEmpty() } else node.onChangeId,
                onSelectId = if (patch.has("onSelectId")) patch.optString("onSelectId").takeIf { it.isNotEmpty() } else node.onSelectId,
                children = updatedChildren
            )
        }
        if (node.children.isEmpty()) return node
        return node.copy(children = node.children.map { patchNode(it, targetId, patch) })
    }

    /**
     * 解析原版 GG `gg.prompt` 的 SeekBar 提示语法：`"标签名称 [min; max]"`。
     */
    fun parseSeekBarSpec(promptText: String): Triple<String, Double, Double>? {
        val m = Regex("""^(.*?)\s*\[\s*(-?\d+(?:\.\d+)?)\s*;\s*(-?\d+(?:\.\d+)?)\s*]\s*$""").find(promptText.trim())
            ?: return null
        val label = m.groupValues[1].trim()
        val minVal = m.groupValues[2].toDoubleOrNull() ?: return null
        val maxVal = m.groupValues[3].toDoubleOrNull() ?: return null
        if (maxVal <= minVal) return null
        return Triple(label.ifEmpty { promptText }, minVal, maxVal)
    }

    /**
     * 将 JSON 值转换为 Lua 兼容 JSON 字面量。
     */
    fun encodePayload(value: Any?): String = when (value) {
        null -> "null"
        is Boolean -> if (value) "true" else "false"
        is Number -> value.toString()
        is String -> JSONObject.quote(value)
        is JSONObject -> value.toString()
        is JSONArray -> value.toString()
        else -> JSONObject.quote(value.toString())
    }
}
