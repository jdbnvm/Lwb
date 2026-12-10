package com.littlecodesauce.gglwb.ui.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.unit.dp

/**
 * 全局统一 UI Design Tokens（圆角、形状、间距、边框、图标尺寸、控件高度与字号阶梯）。
 * 以核心主界面与悬浮面板的既有视觉规范为唯一基准，消除各页面散落的魔法数值。
 */
object GgRadius {
    val Xxs = 4.dp
    val Xs = 6.dp
    val Sm = 8.dp
    val Md = 10.dp
    val Lg = 12.dp
    val Xl = 16.dp
    val Dialog = 18.dp
    val Xxl = 20.dp
    val Hero = 22.dp
    val Pill = 999.dp
}

object GgShapes {
    val Xxs = RoundedCornerShape(4.dp)
    val Xs = RoundedCornerShape(6.dp)
    val Sm = RoundedCornerShape(topStart = 10.dp, topEnd = 5.dp, bottomEnd = 10.dp, bottomStart = 5.dp)
    val Md = RoundedCornerShape(topStart = 14.dp, topEnd = 7.dp, bottomEnd = 14.dp, bottomStart = 7.dp)
    val Lg = RoundedCornerShape(topStart = 18.dp, topEnd = 9.dp, bottomEnd = 18.dp, bottomStart = 9.dp)
    val Xl = RoundedCornerShape(topStart = 24.dp, topEnd = 12.dp, bottomEnd = 24.dp, bottomStart = 12.dp)
    val Dialog = RoundedCornerShape(topStart = 30.dp, topEnd = 16.dp, bottomEnd = 30.dp, bottomStart = 16.dp)
    val Xxl = RoundedCornerShape(topStart = 32.dp, topEnd = 16.dp, bottomEnd = 32.dp, bottomStart = 16.dp)
    val Hero = RoundedCornerShape(topStart = 40.dp, topEnd = 20.dp, bottomEnd = 40.dp, bottomStart = 20.dp)
    val Pill = RoundedCornerShape(GgRadius.Pill)
}

object GgSpacing {
    val Xxs = 2.dp
    val Xs = 4.dp
    val Sm = 6.dp
    val Md = 8.dp
    val MdPlus = 10.dp
    val Lg = 12.dp
    val Xl = 16.dp
    val Xxl = 20.dp
}

object GgBorder {
    val Hairline = 0.6.dp
    val Thin = 0.8.dp
    val Default = 1.dp
    val Emphasis = 1.2.dp
    val Selected = 1.5.dp
}

object GgIconSize {
    val Xs = 14.dp
    val Sm = 16.dp
    val Md = 18.dp
    val Lg = 20.dp
    val Xl = 22.dp
    val Hero = 28.dp
    val Empty = 46.dp
}

object GgControlHeight {
    val Compact = 34.dp
    val Chip = 38.dp
    val Button = 40.dp
    val ButtonLg = 42.dp
    val Input = 44.dp
    val Row = 46.dp
    val RowTall = 48.dp
}
