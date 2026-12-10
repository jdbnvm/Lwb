package com.littlecodesauce.gglwb

import com.littlecodesauce.gglwb.lua.LuaScriptSessionRetention
import org.junit.Assert.assertEquals
import org.junit.Test

class LuaScriptSessionRetentionTest {

    private data class Entry(val running: Boolean, val endedAtMs: Long? = null)

    private fun trim(sessions: LinkedHashMap<Long, Entry>, capacity: Int) {
        LuaScriptSessionRetention.trimCompleted(
            sessions = sessions,
            maxRetained = capacity,
            isRunning = { it.running },
            completedAt = { it.endedAtMs }
        )
    }

    @Test
    fun belowCapacityDoesNotClearCompletedSessions() {
        val sessions = linkedMapOf(
            1L to Entry(running = false),
            2L to Entry(running = false),
            3L to Entry(running = true)
        )

        trim(sessions, capacity = 12)

        assertEquals(listOf(1L, 2L, 3L), sessions.keys.toList())
    }

    @Test
    fun overCapacityEvictsOnlyOldestCompletedSessions() {
        val sessions = linkedMapOf(
            1L to Entry(running = false),
            2L to Entry(running = true),
            3L to Entry(running = false),
            4L to Entry(running = true)
        )

        trim(sessions, capacity = 3)
        assertEquals(listOf(2L, 3L, 4L), sessions.keys.toList())

        trim(sessions, capacity = 2)
        assertEquals(listOf(2L, 4L), sessions.keys.toList())
    }

    @Test
    fun evictionUsesCompletionTimeInsteadOfLaunchOrder() {
        val sessions = linkedMapOf(
            1L to Entry(running = false, endedAtMs = 300L),
            2L to Entry(running = false, endedAtMs = 100L),
            3L to Entry(running = true)
        )

        trim(sessions, capacity = 2)

        assertEquals(listOf(1L, 3L), sessions.keys.toList())
    }

    @Test
    fun runningSessionsAreNeverEvictedToSatisfyCapacity() {
        val sessions = linkedMapOf(
            1L to Entry(running = true),
            2L to Entry(running = true),
            3L to Entry(running = true)
        )

        trim(sessions, capacity = 1)

        assertEquals(listOf(1L, 2L, 3L), sessions.keys.toList())
    }
}
