package com.littlecodesauce.gglwb

import com.littlecodesauce.gglwb.engine.MemoryEngine
import com.littlecodesauce.gglwb.lua.GgLuaSearchArguments
import com.littlecodesauce.gglwb.model.ValueType
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class SearchAndLuaApiTest {

    @Test
    fun onlyRefineSearchesReuseCurrentResults() {
        val current = listOf("cached")

        assertNull(GgLuaSearchArguments.previousResults(false, current))
        assertSame(current, GgLuaSearchArguments.previousResults(true, current))
        assertNull(GgLuaSearchArguments.previousResults(true, emptyList<String>()))
    }

    @Test
    fun equalSearchNumberRefinesExistingResultsLikeGameGuardian() {
        val current = listOf("cached")

        assertSame(
            current,
            GgLuaSearchArguments.searchNumberPreviousResults(false, ValueType.SIGN_EQUAL, current)
        )
        assertNull(
            GgLuaSearchArguments.searchNumberPreviousResults(false, ValueType.SIGN_NOT_EQUAL, current)
        )
        assertNull(
            GgLuaSearchArguments.searchNumberPreviousResults(false, ValueType.SIGN_EQUAL, emptyList<String>())
        )
    }

    @Test
    fun addressSearchAppliesInclusiveRangeAndMask() {
        assertTrue(
            MemoryEngine.matchesAddressSearch(
                address = 0x12A4,
                addressPattern = 0x12A0,
                maskBits = 0xFFF0,
                sign = ValueType.SIGN_EQUAL,
                memoryFrom = 0x1000,
                memoryTo = 0x2000
            )
        )
        assertFalse(
            MemoryEngine.matchesAddressSearch(
                address = 0x212A4,
                addressPattern = 0x12A0,
                maskBits = 0xFFF0,
                sign = ValueType.SIGN_EQUAL,
                memoryFrom = 0x1000,
                memoryTo = 0x2000
            )
        )
    }

    @Test
    fun addressSearchNotEqualInvertsOnlyMaskedComparison() {
        assertFalse(
            MemoryEngine.matchesAddressSearch(
                address = 0x12A4,
                addressPattern = 0x12A0,
                maskBits = 0xFFF0,
                sign = ValueType.SIGN_NOT_EQUAL,
                memoryFrom = 0x1000,
                memoryTo = 0x2000
            )
        )
        assertTrue(
            MemoryEngine.matchesAddressSearch(
                address = 0x13A4,
                addressPattern = 0x12A0,
                maskBits = 0xFFF0,
                sign = ValueType.SIGN_NOT_EQUAL,
                memoryFrom = 0x1000,
                memoryTo = 0x2000
            )
        )
        assertFalse(
            MemoryEngine.matchesAddressSearch(
                address = 0x313A4,
                addressPattern = 0x12A0,
                maskBits = 0xFFF0,
                sign = ValueType.SIGN_NOT_EQUAL,
                memoryFrom = 0x1000,
                memoryTo = 0x2000
            )
        )
    }
}
