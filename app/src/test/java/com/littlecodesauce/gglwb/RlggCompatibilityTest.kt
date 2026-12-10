package com.littlecodesauce.gglwb

import com.littlecodesauce.gglwb.lua.RlggDimensionUnit
import com.littlecodesauce.gglwb.lua.RlggLayoutValues
import com.littlecodesauce.gglwb.lua.RlggLuaCallback
import com.littlecodesauce.gglwb.lua.RlggReflection
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class RlggCompatibilityTest {
    class ReflectionFixtures {
        fun floats(values: FloatArray): Float = values.sum()
        fun boxedChar(value: Character): Char = value.charValue()
    }

    private val callbackFactory: (RlggLuaCallback, Class<*>) -> Any = { _, interfaceType ->
        if (interfaceType == Runnable::class.java) Runnable { } else Any()
    }

    @Test
    fun overloadSelectionPrefersIntForOrdinaryLuaInteger() {
        val method = RlggReflection.method(
            StringBuilder::class.java,
            "append",
            static = false,
            args = listOf(7L)
        )

        assertEquals(java.lang.Integer.TYPE, method.parameterTypes.single())
        val converted = RlggReflection.arguments(method, listOf(7L), callbackFactory)
        assertEquals(7, converted.single())
    }

    @Test
    fun luaArrayBecomesPrimitiveFloatArray() {
        val method = RlggReflection.method(
            ReflectionFixtures::class.java,
            "floats",
            static = false,
            args = listOf(listOf(0.0, 1.0))
        )

        val converted = RlggReflection.arguments(method, listOf(listOf(0.0, 1.0)), callbackFactory)
        val values = converted.single() as FloatArray
        assertArrayEquals(floatArrayOf(0f, 1f), values, 0f)
        assertEquals(1f, ReflectionFixtures().floats(values), 0f)
    }

    @Test
    fun tableCanSupplyObjectVarargs() {
        val method = RlggReflection.method(
            String::class.java,
            "format",
            static = true,
            args = listOf("%s", listOf("RLGG"))
        )

        val converted = RlggReflection.arguments(method, listOf("%s", listOf("RLGG")), callbackFactory)
        val formatted = method.invoke(null, *converted) as String
        assertEquals("RLGG", formatted)
    }

    @Test
    fun luaIntegerConvertsToBoxedCharacter() {
        val method = RlggReflection.method(
            ReflectionFixtures::class.java,
            "boxedChar",
            static = false,
            args = listOf(65L)
        )

        val converted = RlggReflection.arguments(method, listOf(65L), callbackFactory)
        assertEquals('A', converted.single())
        assertEquals('A', method.invoke(ReflectionFixtures(), *converted))
    }

    @Test
    fun luaCallbackConvertsToRequestedInterface() {
        val callback = RlggLuaCallback("cb_1")
        val runnable = RlggReflection.argument(callback, Runnable::class.java, callbackFactory)

        assertTrue(runnable is Runnable)
    }

    @Test
    fun layoutDimensionsAndGravityUseAndroidConventions() {
        assertEquals(RlggLayoutValues.MATCH_PARENT, RlggLayoutValues.size("match_parent"))
        assertEquals(RlggLayoutValues.WRAP_CONTENT, RlggLayoutValues.size("wrap_content"))
        assertEquals(24, RlggLayoutValues.size("24px"))

        val dp = RlggLayoutValues.dimension("12dp")
        assertEquals(12f, dp.value, 0f)
        assertEquals(RlggDimensionUnit.DP, dp.unit)
        val sp = RlggLayoutValues.dimension("13sp")
        assertEquals(RlggDimensionUnit.SP, sp.unit)
        assertEquals(17, RlggLayoutValues.gravity("center"))
        assertEquals(51, RlggLayoutValues.gravity("top|left"))
    }
}
