package com.littlecodesauce.gglwb.lua

internal enum class RlggDimensionUnit { PX, DP, SP }

internal data class RlggDimension(val value: Float, val unit: RlggDimensionUnit)

internal object RlggLayoutValues {
    const val MATCH_PARENT = -1
    const val WRAP_CONTENT = -2

    fun dimension(raw: Any?, defaultUnit: RlggDimensionUnit = RlggDimensionUnit.PX): RlggDimension = when (raw) {
        is Number -> RlggDimension(raw.toFloat(), RlggDimensionUnit.PX)
        is String -> {
            val text = raw.trim().lowercase()
            when (text) {
                "match_parent", "fill_parent" -> RlggDimension(MATCH_PARENT.toFloat(), RlggDimensionUnit.PX)
                "wrap_content" -> RlggDimension(WRAP_CONTENT.toFloat(), RlggDimensionUnit.PX)
                else -> {
                    val match = Regex("^([+-]?(?:\\d+(?:\\.\\d*)?|\\.\\d+))(px|dp|dip|sp)?$").find(text)
                        ?: throw IllegalArgumentException("Invalid layout dimension: $raw")
                    val value = match.groupValues[1].toFloat()
                    val unit = when (match.groupValues[2]) {
                        "dp", "dip" -> RlggDimensionUnit.DP
                        "sp" -> RlggDimensionUnit.SP
                        "px" -> RlggDimensionUnit.PX
                        else -> defaultUnit
                    }
                    RlggDimension(value, unit)
                }
            }
        }
        else -> throw IllegalArgumentException("Layout dimension must be a number or string, got: $raw")
    }

    fun size(raw: Any?): Int {
        val parsed = dimension(raw)
        require(parsed.unit == RlggDimensionUnit.PX) { "dp/sp dimensions require Android display metrics" }
        return parsed.value.toInt()
    }

    fun gravity(raw: Any?): Int = when (raw) {
        is Number -> raw.toInt()
        is String -> raw.split('|', ',').fold(0) { flags, part ->
            val value = when (part.trim().lowercase()) {
                "left" -> 3
                "right" -> 5
                "top" -> 48
                "bottom" -> 80
                "center_horizontal" -> 1
                "center_vertical" -> 16
                "center" -> 17
                "fill_horizontal" -> 7
                "fill_vertical" -> 112
                "fill" -> 119
                "start" -> 8388611
                "end" -> 8388613
                else -> part.trim().toIntOrNull()
                    ?: throw IllegalArgumentException("Unknown gravity value: $part")
            }
            flags or value
        }
        else -> throw IllegalArgumentException("Gravity must be a number or string")
    }
}
