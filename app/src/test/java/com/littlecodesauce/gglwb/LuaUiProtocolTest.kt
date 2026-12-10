package com.littlecodesauce.gglwb

import com.littlecodesauce.gglwb.lua.LuaFunctionPanelFilter
import com.littlecodesauce.gglwb.lua.LuaUiProtocol
import com.littlecodesauce.gglwb.lua.LuaUiSessionRouter
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class LuaUiProtocolTest {

    @Test
    fun floatingModeParsesAndDefaultStaysModal() {
        val defaultPanel = LuaUiProtocol.parsePanel(
            mapOf("root" to mapOf("type" to "text", "text" to "default"))
        )!!
        val floatingPanel = LuaUiProtocol.parsePanel(
            mapOf(
                "title" to "Floating",
                "mode" to "floating",
                "ballText" to "Lua",
                "root" to mapOf("type" to "text", "text" to "floating")
            )
        )!!

        assertEquals("modal", defaultPanel.mode)
        assertEquals("Lua", defaultPanel.ballText)
        assertEquals("floating", floatingPanel.mode)
        assertEquals("Lua", floatingPanel.ballText)
        assertEquals("Floating", floatingPanel.title)
    }

    @Test
    fun radioGroupAndTabsParseSelectionCallbacksAndPages() {
        val panel = LuaUiProtocol.parsePanel(
            mapOf(
                "root" to mapOf(
                    "type" to "column",
                    "children" to listOf(
                        mapOf(
                            "type" to "radioGroup",
                            "items" to listOf("A", "B"),
                            "selectedIndex" to 2,
                            "onSelectId" to "radioCallback"
                        ),
                        mapOf(
                            "type" to "tabs",
                            "items" to listOf("Control", "Settings"),
                            "selectedIndex" to 1,
                            "onSelectId" to "tabCallback",
                            "children" to listOf(
                                mapOf("type" to "text", "text" to "control page"),
                                mapOf("type" to "text", "text" to "settings page")
                            )
                        )
                    )
                )
            )
        )!!

        val radio = panel.root.children[0]
        assertEquals("radiogroup", radio.type)
        assertEquals(listOf("A", "B"), radio.items)
        assertEquals(2, radio.selectedIndex)
        assertEquals("radioCallback", radio.onSelectId)

        val tabs = panel.root.children[1]
        assertEquals("tabs", tabs.type)
        assertEquals(1, tabs.selectedIndex)
        assertEquals("tabCallback", tabs.onSelectId)
        assertEquals("control page", tabs.children[0].text)
        assertEquals("settings page", tabs.children[1].text)
    }

    @Test
    fun sessionRoutingUsesOnlyRequestedSession() {
        val sessions = mapOf(11L to "session A", 22L to "session B")

        assertEquals("session A", LuaUiSessionRouter.find(11L, sessions))
        assertEquals("session B", LuaUiSessionRouter.find(22L, sessions))
        assertNull(LuaUiSessionRouter.find(33L, sessions))
    }

    @Test
    fun functionPanelParsesEntriesWithoutDeclarativeRoot() {
        val panel = LuaUiProtocol.parsePanel(
            mapOf(
                "kind" to "functionPanel",
                "mode" to "floating",
                "scriptPath" to "/sdcard/test.lua",
                "scriptLaunchCallbackId" to "launch",
                "functions" to listOf(
                    mapOf(
                        "id" to "trace",
                        "name" to "断点跟踪",
                        "category" to "调试",
                        "description" to "显示命中事件",
                        "checked" to true,
                        "onChangeId" to "cb_trace"
                    )
                )
            )
        )!!

        assertEquals("functionpanel", panel.kind)
        assertEquals(1, panel.functions.size)
        assertEquals("断点跟踪", panel.functions[0].name)
        assertEquals(true, panel.functions[0].checked)
        assertEquals("launch", panel.scriptLaunchCallbackId)
    }

    @Test
    fun functionSearchMatchesDescriptionAndCategory() {
        val panel = LuaUiProtocol.parsePanel(
            mapOf(
                "kind" to "functionPanel",
                "functions" to listOf(
                    mapOf("id" to "a", "name" to "Alpha", "category" to "调试", "description" to "寄存器", "onChangeId" to "a_cb"),
                    mapOf("id" to "b", "name" to "Beta", "category" to "脚本", "description" to "日志", "onChangeId" to "b_cb")
                )
            )
        )!!

        assertEquals(listOf("a"), LuaFunctionPanelFilter.filter(panel.functions, "寄存").map { it.id })
        assertEquals(listOf("b"), LuaFunctionPanelFilter.filter(panel.functions, "", "脚本").map { it.id })
        assertEquals(2, LuaFunctionPanelFilter.filter(panel.functions, "").size)
    }
}
