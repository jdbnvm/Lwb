package com.littlecodesauce.gglwb.lua

import androidx.activity.compose.BackHandler
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Clear
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgDivider
import com.littlecodesauce.gglwb.ui.components.GgIconActionButton
import com.littlecodesauce.gglwb.ui.components.GgInputBox
import com.littlecodesauce.gglwb.ui.components.GgSwitch
import com.littlecodesauce.gglwb.ui.components.GgTextField
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.ggGlassSurface
import com.littlecodesauce.gglwb.ui.components.monoStyle
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgControlHeight
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import kotlinx.coroutines.delay
import java.util.Locale

internal object LuaFunctionPanelFilter {
    const val ALL_CATEGORIES = "全部"

    fun filter(
        functions: List<LuaFunctionItem>,
        query: String,
        category: String = ALL_CATEGORIES
    ): List<LuaFunctionItem> {
        val needle = query.trim().lowercase(Locale.ROOT)
        return functions.filter { item ->
            (category == ALL_CATEGORIES || item.category == category) &&
                (needle.isEmpty() || listOf(item.name, item.description, item.category).any {
                    it.lowercase(Locale.ROOT).contains(needle)
                })
        }
    }
}

@Composable
fun LuaFunctionPanelContent(panel: LuaUiPanelState, sessionId: Long) {
    var query by remember(sessionId) { mutableStateOf(TextFieldValue("")) }
    var selectedCategory by remember(sessionId) { mutableStateOf(LuaFunctionPanelFilter.ALL_CATEGORIES) }
    var scriptPath by remember(sessionId, panel.scriptPath) {
        mutableStateOf(TextFieldValue(panel.scriptPath))
    }
    val categories = remember(panel.functions) {
        listOf(LuaFunctionPanelFilter.ALL_CATEGORIES) + panel.functions.map { it.category }.distinct()
    }
    val visibleFunctions = LuaFunctionPanelFilter.filter(panel.functions, query.text, selectedCategory)
    var searchExpanded by remember(sessionId) { mutableStateOf(false) }
    val keyboardController = LocalSoftwareKeyboardController.current
    val focusManager = LocalFocusManager.current
    val view = LocalView.current
    var imeWasVisible by remember(sessionId) { mutableStateOf(false) }

    LaunchedEffect(searchExpanded) {
        if (!searchExpanded) {
            imeWasVisible = false
            return@LaunchedEffect
        }
        while (searchExpanded) {
            val imeVisible = ViewCompat.getRootWindowInsets(view)
                ?.isVisible(WindowInsetsCompat.Type.ime()) == true
            when {
                imeVisible -> imeWasVisible = true
                imeWasVisible -> {
                    imeWasVisible = false
                    searchExpanded = false
                    focusManager.clearFocus()
                }
            }
            delay(90L)
        }
    }

    fun collapseSearch() {
        searchExpanded = false
        keyboardController?.hide()
        focusManager.clearFocus()
    }

    BackHandler(enabled = searchExpanded) { collapseSearch() }

    Column(
        modifier = Modifier
            .fillMaxWidth()
            .heightIn(max = 460.dp)
            .verticalScroll(rememberScrollState()),
        verticalArrangement = Arrangement.spacedBy(GgSpacing.Sm)
    ) {
        BoxWithConstraints(
            modifier = Modifier.fillMaxWidth().height(GgControlHeight.Input)
        ) {
            val searchWidth by animateDpAsState(
                targetValue = if (searchExpanded) maxWidth else GgControlHeight.Input,
                animationSpec = tween(280),
                label = "luaSearchWidth"
            )
            val searchProgress by animateFloatAsState(
                targetValue = if (searchExpanded) 1f else 0f,
                animationSpec = tween(240),
                label = "luaSearchProgress"
            )
            Text(
                text = "Lua 功能",
                color = Rose.Text,
                fontSize = fsp(14f),
                fontWeight = FontWeight.SemiBold,
                modifier = Modifier
                    .align(Alignment.CenterStart)
                    .graphicsLayer {
                        alpha = 1f - searchProgress
                        translationX = -18f * searchProgress
                    }
            )
            Box(
                modifier = Modifier
                    .align(Alignment.CenterEnd)
                    .width(searchWidth)
                    .height(GgControlHeight.Input)
                    .ggGlassSurface(
                        shape = GgShapes.Pill,
                        baseColor = Rose.CardHigh.copy(alpha = 0.72f),
                        borderColor = if (searchExpanded) Rose.Primary.copy(alpha = 0.42f) else Rose.Divider,
                        borderWidth = GgBorder.Thin
                    )
                    .clickable(enabled = !searchExpanded) { searchExpanded = true }
            ) {
                androidx.compose.animation.AnimatedVisibility(
                    visible = !searchExpanded,
                    enter = fadeIn(tween(140, 80)),
                    exit = fadeOut(tween(80)),
                    modifier = Modifier.align(Alignment.Center)
                ) {
                    Icon(
                        imageVector = Icons.Rounded.Search,
                        contentDescription = "展开功能搜索",
                        tint = Rose.TextSecond,
                        modifier = Modifier.size(20.dp)
                    )
                }
                androidx.compose.animation.AnimatedVisibility(
                    visible = searchExpanded,
                    enter = fadeIn(tween(160, 100)),
                    exit = fadeOut(tween(90)),
                    modifier = Modifier.fillMaxSize()
                ) {
                    Row(
                        modifier = Modifier.fillMaxSize().padding(horizontal = 12.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.Search,
                            contentDescription = null,
                            tint = Rose.TextDim,
                            modifier = Modifier.size(18.dp)
                        )
                        Spacer(Modifier.width(GgSpacing.Sm))
                        GgTextField(
                            value = query,
                            onValueChange = { query = it },
                            placeholder = "搜索功能、分类或说明",
                            suppressSystemKeyboard = false,
                            initialFocus = true,
                            modifier = Modifier.weight(1f)
                        )
                        if (query.text.isNotEmpty()) {
                            GgIconActionButton(
                                icon = Icons.Rounded.Clear,
                                contentDescription = "清除搜索",
                                boxSize = 26.dp,
                                onClick = { query = TextFieldValue("") }
                            )
                        }
                        GgIconActionButton(
                            icon = Icons.Rounded.Close,
                            contentDescription = "收起搜索",
                            boxSize = 26.dp,
                            onClick = { collapseSearch() }
                        )
                    }
                }
            }
        }

        if (categories.size > 1) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(GgSpacing.Xs)
            ) {
                categories.forEach { category ->
                    val selected = category == selectedCategory
                    GgBadge(
                        text = category,
                        translate = false,
                        textColor = if (selected) Rose.Primary else Rose.TextSecond,
                        backgroundColor = if (selected) Rose.ChipSelected else Rose.CardHigh,
                        borderColor = if (selected) Rose.Primary.copy(alpha = 0.55f) else Rose.Divider,
                        onClick = { selectedCategory = category }
                    )
                }
            }
        }

        Text(
            text = "${visibleFunctions.size}/${panel.functions.size} 项功能",
            color = Rose.TextDim,
            fontSize = fsp(11f)
        )

        if (visibleFunctions.isEmpty()) {
            Text(
                text = if (panel.functions.isEmpty()) "请先用 gg.addFunction 注册功能" else "没有匹配的功能",
                color = Rose.TextSecond,
                fontSize = fsp(12.5f),
                modifier = Modifier.padding(vertical = GgSpacing.Md)
            )
        } else {
            visibleFunctions.forEach { item ->
                FunctionSwitchRow(
                    item = item,
                    onToggle = { next ->
                        LuaScriptEngine.updateFunctionChecked(sessionId, item.id, next)
                        LuaScriptEngine.dispatchUiCallback(sessionId, item.onChangeId, next)
                    }
                )
            }
        }

        panel.scriptLaunchCallbackId?.let { callbackId ->
            GgDivider(startInset = 0.dp, endInset = 0.dp)
            Text(
                text = "启动其他 Lua 脚本",
                color = Rose.Text,
                fontSize = fsp(13f),
                fontWeight = FontWeight.SemiBold
            )
            GgInputBox(height = GgControlHeight.Input) {
                GgTextField(
                    value = scriptPath,
                    onValueChange = { scriptPath = it },
                    placeholder = "/sdcard/Download/script.lua",
                    textStyle = monoStyle(12, Rose.Text),
                    suppressSystemKeyboard = false,
                    modifier = Modifier.weight(1f)
                )
            }
            RoseButton(
                label = "启动独立会话",
                filled = true,
                enabled = scriptPath.text.isNotBlank(),
                modifier = Modifier.fillMaxWidth()
            ) {
                LuaScriptEngine.dispatchUiCallback(sessionId, callbackId, scriptPath.text.trim())
            }
            Row(verticalAlignment = Alignment.CenterVertically) {
                Icon(
                    imageVector = Icons.Rounded.PlayArrow,
                    contentDescription = null,
                    tint = Rose.TextDim,
                    modifier = Modifier.size(14.dp)
                )
                Spacer(Modifier.width(GgSpacing.Xs))
                Text(
                    text = "新脚本拥有独立日志和悬浮窗，关闭本面板不会停止它",
                    color = Rose.TextDim,
                    fontSize = fsp(10.5f),
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )
            }
        }
    }
}

@Composable
private fun FunctionSwitchRow(item: LuaFunctionItem, onToggle: (Boolean) -> Unit) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .ggGlassSurface(
                shape = GgShapes.Md,
                baseColor = if (item.checked) Rose.ChipSelected else Rose.CardHigh,
                borderColor = if (item.checked) Rose.Primary.copy(alpha = 0.50f) else Rose.Divider,
                borderWidth = GgBorder.Thin
            )
            .clickable(enabled = item.enabled) { onToggle(!item.checked) }
            .padding(horizontal = 12.dp, vertical = 10.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Column(Modifier.weight(1f)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    text = item.name,
                    color = if (item.enabled) Rose.Text else Rose.TextDim,
                    fontSize = fsp(13.5f),
                    fontWeight = FontWeight.Medium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.weight(1f, fill = false)
                )
                Spacer(Modifier.width(GgSpacing.Sm))
                GgBadge(
                    text = item.category,
                    translate = false,
                    fontSize = 10f,
                    textColor = Rose.TextSecond,
                    backgroundColor = Rose.Card
                )
            }
            if (item.description.isNotBlank()) {
                Spacer(Modifier.height(2.dp))
                Text(
                    text = item.description,
                    color = Rose.TextSecond,
                    fontSize = fsp(11f),
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )
            }
        }
        Spacer(Modifier.width(GgSpacing.Sm))
        GgSwitch(
            checked = item.checked,
            enabled = item.enabled,
            onCheckedChange = onToggle
        )
    }
}
