package com.littlecodesauce.gglwb.ui.home

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.scaleIn
import androidx.compose.animation.scaleOut
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.collectAsState
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.littlecodesauce.gglwb.R
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.ui.theme.Rose
import kotlinx.coroutines.delay
import kotlin.random.Random

/**
 * GGLwb 宠物：在给定 modifier 区域内走动，
 * 20 句随机台词 + 点击触发 + 伤感模式（仅附加+曾搜到过+结果变空时说"你好"）。
 */
@Composable
fun GGLwbPet(
    modifier: Modifier = Modifier,
    horizontalPadding: androidx.compose.ui.unit.Dp = 16.dp
) {
    val ui by Session.ui.collectAsState()

    val lines = remember {
        arrayOf(
            "嗨，需要帮你做点什么吗？",
            "内存搜索、内存编辑都可以找我～",
            "悄悄告诉你，GGLwb 支持批量写入哦",
            "批量写入速度很快的，试试看吧",
            "悬浮球、灵动岛、主题切换都在设置里",
            "记得先附加到目标进程再开始搜索哦",
            "联合搜索超好用，可以组合好几种条件",
            "Lua 脚本功能很强，可以写自己的插件",
            "gg.setValues 可以一次性写多个值",
            "gg.getResults 可以按需拉取结果",
            "想改图标、换主题都在外观设置里",
            "青柠环形控制台，常用操作一点即达",
            "音乐播放、内存编辑都能从圆形按钮开始",
            "搜索结果太多？试试细化搜索条件",
            "保存的地址可以一键恢复，不怕丢",
            "长按悬浮球可以调节位置和速度条",
            "试试新的青柠主题和圆形控制台",
            "单击悬浮球，立即展开修改器面板",
            "音乐播放控制也都是圆形按钮",
            "玩得开心～但不要乱用哦"
        )
    }

    // 伤感模式：必须附加 + 曾经搜到过 + 现在结果变空
    var hasSearchedBefore by remember { mutableStateOf(false) }
    LaunchedEffect(ui.results.isNotEmpty()) {
        if (ui.results.isNotEmpty()) hasSearchedBefore = true
    }
    val comfortingMode = ui.attachedOk && hasSearchedBefore && ui.results.isEmpty()

    // 动画
    val walk = rememberInfiniteTransition(label = "petWalk")
    val wander = rememberInfiniteTransition(label = "petWander")
    val breathe = rememberInfiniteTransition(label = "petBreathe")

    val walkT by walk.animateFloat(
        initialValue = -1f, targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(6200, easing = LinearEasing), RepeatMode.Reverse),
        label = "walk"
    )
    val wanderT by wander.animateFloat(
        initialValue = -1f, targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(9400, easing = LinearEasing), RepeatMode.Reverse),
        label = "wander"
    )
    val bob by breathe.animateFloat(
        initialValue = 0.96f, targetValue = 1.08f,
        animationSpec = infiniteRepeatable(tween(1400, easing = LinearEasing), RepeatMode.Reverse),
        label = "bob"
    )

    var bubbleText by remember { mutableStateOf<String?>(null) }
    var bubbleVisible by remember { mutableStateOf(false) }

    fun saySomething() {
        bubbleText = if (comfortingMode) "你好" else lines[Random.nextInt(lines.size)]
        bubbleVisible = true
    }

    LaunchedEffect(Unit) {
        delay(3500)
        while (true) {
            saySomething()
            delay(Random.nextLong(7000, 13000))
            bubbleVisible = false
            delay(400)
        }
    }

    val face: Float by animateFloatAsState(
        targetValue = if (walkT < 0f) -1f else 1f,
        animationSpec = tween(180),
        label = "petFace"
    )

    BoxWithConstraints(
        modifier = modifier.padding(horizontal = horizontalPadding)
    ) {
        val areaW = maxWidth.value  // px
        val areaH = maxHeight.value // px

        // 缩小走动范围：水平 32% + 纵向只在底部 22% 区域游荡
        val halfRangeX = areaW * 0.32f
        val halfRangeY = areaH * 0.08f

        // 基础位置：屏幕底部 82% 处起步（避开设置卡片内容区）
        val baseY = areaH * 0.82f

        // 气泡（动画状态仅在 offset lambda 内读取，避免每帧重组）
        Box(
            modifier = Modifier.offset {
                val px = (walkT * halfRangeX).toInt()
                val py = (baseY + wanderT * halfRangeY).toInt()
                IntOffset(px, py - 68)
            }
        ) {
            AnimatedVisibility(
                visible = bubbleVisible && bubbleText != null,
                enter = fadeIn(tween(160)) + scaleIn(initialScale = 0.78f, animationSpec = tween(180)),
                exit = fadeOut(tween(20)) + scaleOut(targetScale = 0.82f, animationSpec = tween(180))
            ) {
                Row(
                    modifier = Modifier
                        .clip(RoundedCornerShape(12.dp))
                        .background(Rose.CardHigh, RoundedCornerShape(12.dp))
                        .border(1.dp, Rose.Primary.copy(alpha = 0.40f), RoundedCornerShape(12.dp))
                        .padding(horizontal = 10.dp, vertical = 6.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(4.dp)
                ) {
                    Text(text = if (comfortingMode) "💬" else "🐾", fontSize = 12.sp)
                    Text(
                        text = bubbleText.orEmpty(),
                        color = Rose.Text,
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Medium,
                        maxLines = 2
                    )
                }
            }
        }

        // 宠物（动画状态仅在 graphicsLayer lambda 内读取，仅重绘不重组）
        Image(
            painter = painterResource(id = R.drawable.pet_new),
            contentDescription = "GGLwb Pet",
            modifier = Modifier
                .size(width = 42.dp, height = 50.dp)
                .graphicsLayer {
                    translationX = walkT * halfRangeX
                    translationY = baseY + wanderT * halfRangeY
                    scaleX = bob * face.coerceIn(-1f, 1f)
                    scaleY = bob
                }
                .clickable(
                    interactionSource = remember { MutableInteractionSource() },
                    indication = null
                ) { saySomething() }
        )
    }
}
