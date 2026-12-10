package com.littlecodesauce.gglwb.ui.splash

import androidx.activity.compose.BackHandler
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.FastOutSlowInEasing
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlin.math.sin
import kotlin.random.Random

/**
 * 一张公益海报的全部内容与视觉参数。
 * 30 张海报全部由代码绘制，因此每一张都自带粒子、数字滚动与文字渐显动画，
 * 不依赖外部图片资源，也不会因缺图/缩放出现锯齿或黑边。
 */
private data class CharityPoster(
    val id: Int,
    val emblem: String,
    val category: String,
    val title: String,
    val subtitle: String,
    val stat: Long,
    val statSuffix: String,
    val statLabel: String,
    val slogan: String,
    val accent: Color,
    val deep: Color
)

private val CHARITY_POSTERS = listOf(
    CharityPoster(
        1, "爱", "关爱留守儿童", "让思念不再遥远",
        "把陪伴装进屏幕，让爱跨过山与河",
        6870000L, "人", "农村留守儿童（约）",
        "一通视频，胜过千言万语", Color(0xFFFF8A8A), Color(0xFF2A1218)
    ),
    CharityPoster(
        2, "暖", "守护空巢老人", "让晚年有人相伴",
        "一顿热饭、一句问候，都是稳稳的幸福",
        118000000L, "人", "65 岁以上独居老人（约）",
        "常回家看看，是最好的礼物", Color(0xFFFFBE7A), Color(0xFF2B1B10)
    ),
    CharityPoster(
        3, "学", "乡村教育助学", "让每个孩子都被看见",
        "一间明亮的教室，能点亮整座山",
        1600000L, "人", "扎根乡村的教师（约）",
        "一支粉笔，照亮山野", Color(0xFFFFD65C), Color(0xFF262008)
    ),
    CharityPoster(
        4, "血", "无偿献血", "让生命再次沸腾",
        "伸出手臂的那一刻，你成了别人的光",
        30000000L, "人次", "每年无偿献血（约）",
        "你的一次伸手，是别人的一生", Color(0xFFFF6E8B), Color(0xFF2A0F16)
    ),
    CharityPoster(
        5, "绿", "环境保护", "让蓝天成为日常",
        "少开一天车，多留一片蓝",
        2060L, "年", "碳中和愿景目标",
        "低碳一小步，地球一大步", Color(0xFF86E8A1), Color(0xFF0E2418)
    ),
    CharityPoster(
        6, "野", "野生动物保护", "让野性自由生长",
        "栖息地安宁，才有万物的繁盛",
        1864L, "只", "野生大熊猫种群（约）",
        "拒绝野味，守护共同家园", Color(0xFFB2E86A), Color(0xFF16230D)
    ),
    CharityPoster(
        7, "宠", "流浪动物救助", "让流浪也有归途",
        "一个纸箱、一碗清水，都能熬过寒夜",
        40000000L, "只", "全球流浪动物（约）",
        "领养代替购买，绝育终止流浪", Color(0xFFFFAF6B), Color(0xFF2A1A0F)
    ),
    CharityPoster(
        8, "海", "海洋保护", "让蔚蓝不再褪色",
        "海浪带走脚印，却带不走塑料",
        8000000L, "吨", "每年流入海洋的塑料（约）",
        "少一只塑料袋，多一片清澈海", Color(0xFF5CCBF7), Color(0xFF082330)
    ),
    CharityPoster(
        9, "树", "植树造林", "让荒漠长出绿洲",
        "把根扎进沙土，把荫留给后来人",
        78000000L, "公顷", "中国人工林保存面积（约）",
        "种下一棵树，收获一片荫", Color(0xFFA6D96A), Color(0xFF14230C)
    ),
    CharityPoster(
        10, "骑", "低碳出行", "让城市自由呼吸",
        "短途骑行，把尾气换成风声",
        10000L, "步", "每天多走的低碳一小步",
        "能走不骑，能骑不坐", Color(0xFF8BE8F2), Color(0xFF0A2226)
    ),
    CharityPoster(
        11, "水", "节水行动", "让每一滴水都被珍惜",
        "关紧一个龙头，留住一片绿洲",
        700000000L, "人", "全球面临缺水的人口（约）",
        "随手关水，从我做起", Color(0xFF5AD8E8), Color(0xFF07222A)
    ),
    CharityPoster(
        12, "塑", "减塑行动", "让地球少一点负担",
        "自带杯袋，是最酷的生活态度",
        460000000L, "吨", "全球每年塑料产量（约）",
        "拒绝一次性，重复使用更时髦", Color(0xFFBEE07A), Color(0xFF18240C)
    ),
    CharityPoster(
        13, "俭", "光盘行动", "让每粒粮食都被尊重",
        "按需点餐，剩菜打包，都不丢人",
        35000000L, "吨", "每年餐饮环节浪费（约）",
        "光盘，是最美的餐桌礼仪", Color(0xFFFFD98A), Color(0xFF2A1E0A)
    ),
    CharityPoster(
        14, "读", "全民阅读", "让书香飘进万家",
        "翻开一本书，就打开了一个世界",
        600000L, "个", "全国农家书屋（约）",
        "每天阅读半小时，人生多一种可能", Color(0xFFD9A6F2), Color(0xFF22102A)
    ),
    CharityPoster(
        15, "艺", "非遗传承", "让老手艺活在今天",
        "指尖上的千年，需要年轻的接力",
        1557L, "项", "国家级非遗代表性项目",
        "守艺，也守心", Color(0xFFF79AB8), Color(0xFF2A0E1A)
    ),
    CharityPoster(
        16, "防", "防诈骗宣传", "让骗子无处遁形",
        "不轻信、不转账、不透露验证码",
        3000000L, "次", "每年反诈劝阻（约）",
        "守住钱袋子，护好幸福家", Color(0xFF9AD0FA), Color(0xFF0C1B2E)
    ),
    CharityPoster(
        17, "心", "心理健康关怀", "让情绪被温柔接住",
        "允许自己难过，也记得及时求助",
        95000000L, "人", "全球受抑郁困扰（约）",
        "求助不是软弱，是勇敢", Color(0xFFC3AEF2), Color(0xFF1B1330)
    ),
    CharityPoster(
        18, "救", "急救普及", "让施救者就在身边",
        "四分钟，决定一条生命的去留",
        4L, "分钟", "心搏骤停黄金救援时间",
        "学会心肺复苏，抢回一条生命", Color(0xFFFF9A78), Color(0xFF2A140C)
    ),
    CharityPoster(
        19, "行", "无障碍出行", "让每一步都畅通",
        "一条坡道、一部电梯，都是城市的温度",
        85000000L, "人", "中国残障人士（约）",
        "一条坡道，就是一份尊重", Color(0xFF96D98E), Color(0xFF0E2414)
    ),
    CharityPoster(
        20, "听", "听障关爱", "让无声世界被听见",
        "手语不是隔阂，是另一种母语",
        27000000L, "人", "中国听障人群（约）",
        "手语，是另一种歌唱", Color(0xFF63CFC2), Color(0xFF082723)
    ),
    CharityPoster(
        21, "光", "视障阅读", "让黑暗里也有光",
        "一本盲文书，就是扇向世界的窗",
        17000000L, "人", "中国视障人士（约）",
        "读给你听，也读给自己听", Color(0xFFFFF08A), Color(0xFF26220A)
    ),
    CharityPoster(
        22, "星", "自闭症理解", "让星星的孩子不孤单",
        "他们不是不听话，只是在用自己的方式说话",
        2000000L, "人", "中国孤独症儿童（约）",
        "理解，是最好的陪伴", Color(0xFF7CC2FA), Color(0xFF0A1D30)
    ),
    CharityPoster(
        23, "罕", "罕见病关爱", "让罕见被看见",
        "万分之一的概率，百分之百的人生",
        20000000L, "人", "中国罕见病患者（约）",
        "每一个生命都值得全力以赴", Color(0xFFF77AA6), Color(0xFF2A0F1C)
    ),
    CharityPoster(
        24, "康", "抗癌互助", "让希望生生不息",
        "早筛早诊，把时间握在手里",
        4500000L, "例", "中国每年新增癌症（约）",
        "早筛早诊，赢在起点", Color(0xFFFFB79E), Color(0xFF2A160F)
    ),
    CharityPoster(
        25, "志", "社区志愿服务", "让邻里守望相助",
        "微光汇聚，就是城市的星河",
        230000000L, "人", "中国注册志愿者（约）",
        "微光成炬，向善而行", Color(0xFFFFD65C), Color(0xFF2A2208)
    ),
    CharityPoster(
        26, "援", "应急救援", "让危险多一份守护",
        "学会逃生技能，关键时刻能救命",
        72L, "小时", "灾害救援黄金时间",
        "有备无患，临危不乱", Color(0xFFFF8260), Color(0xFF2A110A)
    ),
    CharityPoster(
        27, "教", "山区支教", "让山风捎去书声",
        "到最需要的地方，做最温暖的事",
        100000L, "人", "长期扎根乡村的支教者（约）",
        "用一年时间，做一生难忘的事", Color(0xFFBEE07A), Color(0xFF15240B)
    ),
    CharityPoster(
        28, "农", "助农增收", "让丰收不再犯愁",
        "买一份农产品，暖一个家",
        40000000L, "户", "从中受益的农户（约）",
        "以购代捐，让好收成有好销路", Color(0xFFFFC878), Color(0xFF2A1C08)
    ),
    CharityPoster(
        29, "安", "儿童安全教育", "让童年远离伤害",
        "教会孩子说不，也教会他们求助",
        5000000L, "人次", "每年儿童安全课堂（约）",
        "多一次提醒，少一次意外", Color(0xFF6FD3F7), Color(0xFF08222E)
    ),
    CharityPoster(
        30, "网", "网络文明", "让清朗充盈指尖",
        "不传谣、不网暴、不沉溺",
        1100000000L, "人", "中国网民规模（约）",
        "文明上网，从每一次转发开始", Color(0xFF8FD9D0), Color(0xFF072421)
    )
)

private const val POSTER_DURATION_MS = 7000

private data class PosterParticle(
    val x: Float,
    val y: Float,
    val radius: Float,
    val speed: Float,
    val alpha: Float,
    val seed: Float
)

private fun formatStat(value: Long): String {
    val text = value.toString()
    val sb = StringBuilder()
    for ((index, ch) in text.withIndex()) {
        if (index > 0 && (text.length - index) % 3 == 0) sb.append(',')
        sb.append(ch)
    }
    return sb.toString()
}

/**
 * 新版公益海报开屏：30 张海报随机展示，每张都包含
 * - 粒子漂浮与光晕呼吸
 * - 公益数字从 0 滚动到目标值
 * - 分类 / 标题 / 数字 / 标语分层渐显
 * 7 秒后自动进入主页，右上角可跳过。
 */
@Composable
fun CharityPosterSplash(onFinished: () -> Unit) {
    val poster = remember { CHARITY_POSTERS.random(Random(System.currentTimeMillis())) }
    val particles = remember(poster.id) {
        val random = Random(poster.id * 7919)
        List(46) {
            PosterParticle(
                x = random.nextFloat(),
                y = random.nextFloat(),
                radius = 0.7f + random.nextFloat() * 2.2f,
                speed = 0.25f + random.nextFloat() * 0.75f,
                alpha = 0.18f + random.nextFloat() * 0.55f,
                seed = random.nextFloat() * 6.283f
            )
        }
    }
    var finished by remember { mutableStateOf(false) }

    val categoryReveal = remember { Animatable(0f) }
    val titleReveal = remember { Animatable(0f) }
    val statReveal = remember { Animatable(0f) }
    val sloganReveal = remember { Animatable(0f) }
    val statProgress = remember { Animatable(0f) }
    val shine = remember { Animatable(0f) }
    val density = LocalDensity.current

    val ambient = rememberInfiniteTransition(label = "charityAmbient")
    val floatPhase by ambient.animateFloat(
        initialValue = 0f,
        targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(14000, easing = LinearEasing)),
        label = "particleFloat"
    )
    val glowPulse by ambient.animateFloat(
        initialValue = 0.55f,
        targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(2200, easing = FastOutSlowInEasing), RepeatMode.Reverse),
        label = "glowPulse"
    )
    val ringPhase by ambient.animateFloat(
        initialValue = 0f,
        targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(5200, easing = LinearEasing)),
        label = "ringPhase"
    )

    fun finish() {
        if (!finished) {
            finished = true
            onFinished()
        }
    }

    LaunchedEffect(poster.id) {
        categoryReveal.animateTo(1f, tween(520, delayMillis = 80, easing = FastOutSlowInEasing))
        titleReveal.animateTo(1f, tween(760, delayMillis = 160, easing = FastOutSlowInEasing))
        statReveal.animateTo(1f, tween(620, delayMillis = 220, easing = FastOutSlowInEasing))
        sloganReveal.animateTo(1f, tween(620, delayMillis = 260, easing = FastOutSlowInEasing))
    }
    LaunchedEffect(poster.id) {
        shine.animateTo(1f, tween(2600, delayMillis = 900, easing = FastOutSlowInEasing))
    }
    LaunchedEffect(poster.id) {
        kotlinx.coroutines.delay(1050)
        statProgress.animateTo(1f, tween(1900, easing = FastOutSlowInEasing))
    }
    LaunchedEffect(Unit) {
        kotlinx.coroutines.delay(POSTER_DURATION_MS.toLong())
        finish()
    }
    BackHandler(enabled = true) { finish() }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(
                Brush.verticalGradient(
                    listOf(
                        poster.deep,
                        poster.deep.copy(alpha = 0.94f),
                        Color(0xFF07070A)
                    )
                )
            )
    ) {
        // 动态背景：光晕、扩散圆环、漂浮粒子
        Canvas(Modifier.fillMaxSize()) {
            val accent = poster.accent
            val center = Offset(size.width * 0.72f, size.height * 0.30f)
            drawCircle(
                brush = Brush.radialGradient(
                    colors = listOf(
                        accent.copy(alpha = 0.30f * glowPulse),
                        accent.copy(alpha = 0.10f * glowPulse),
                        Color.Transparent
                    ),
                    center = center,
                    radius = size.minDimension * 0.72f
                ),
                radius = size.minDimension * 0.72f,
                center = center
            )
            drawCircle(
                brush = Brush.radialGradient(
                    colors = listOf(accent.copy(alpha = 0.18f), Color.Transparent),
                    center = Offset(size.width * 0.12f, size.height * 0.78f),
                    radius = size.minDimension * 0.55f
                ),
                radius = size.minDimension * 0.55f,
                center = Offset(size.width * 0.12f, size.height * 0.78f)
            )

            for (ring in 0..2) {
                val progress = (ringPhase + ring * 0.33f) % 1f
                val radius = size.minDimension * (0.18f + progress * 0.62f)
                drawCircle(
                    color = accent.copy(alpha = 0.16f * (1f - progress)),
                    radius = radius,
                    center = Offset(size.width * 0.5f, size.height * 0.42f),
                    style = androidx.compose.ui.graphics.drawscope.Stroke(width = 1.2f)
                )
            }

            for (particle in particles) {
                val t = (particle.y + floatPhase * particle.speed) % 1f
                val sway = sin((floatPhase * 6.283f * 2f + particle.seed)) * size.width * 0.018f
                val x = particle.x * size.width + sway
                val y = size.height * (1.04f - t)
                drawCircle(
                    color = accent.copy(alpha = particle.alpha * (0.35f + 0.65f * t)),
                    radius = particle.radius * density.density,
                    center = Offset(x, y)
                )
            }

            // 斜向柔光
            val sweepX = size.width * (-0.4f + shine.value * 1.8f)
            drawRect(
                brush = Brush.linearGradient(
                    colors = listOf(Color.Transparent, accent.copy(alpha = 0.14f), Color.Transparent),
                    start = Offset(sweepX - size.width * 0.18f, 0f),
                    end = Offset(sweepX + size.width * 0.18f, size.height)
                )
            )
        }

        Column(
            modifier = Modifier
                .fillMaxSize()
                .statusBarsPadding()
                .padding(horizontal = 28.dp)
        ) {
            Spacer(Modifier.height(14.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Box(
                    modifier = Modifier
                        .graphicsLayer {
                            alpha = categoryReveal.value
                            translationY = (1f - categoryReveal.value) * 10f * density.density
                        }
                        .background(poster.accent.copy(alpha = 0.16f), RoundedCornerShape(50))
                        .border(1.dp, poster.accent.copy(alpha = 0.42f), RoundedCornerShape(50))
                        .padding(horizontal = 13.dp, vertical = 6.dp)
                ) {
                    Text(
                        text = "公益海报 · ${poster.category}",
                        color = poster.accent,
                        fontSize = 12.sp,
                        fontWeight = FontWeight.SemiBold
                    )
                }
                Spacer(Modifier.weight(1f))
                Row(
                    modifier = Modifier
                        .background(Color.Black.copy(alpha = 0.42f), RoundedCornerShape(50))
                        .border(1.dp, Color.White.copy(alpha = 0.18f), RoundedCornerShape(50))
                        .clickable { finish() }
                        .padding(horizontal = 14.dp, vertical = 6.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("跳过", color = Color.White, fontSize = 12.sp, fontWeight = FontWeight.Medium)
                }
            }

            Spacer(Modifier.weight(0.32f))

            Box(
                modifier = Modifier
                    .size(86.dp)
                    .graphicsLayer {
                        alpha = titleReveal.value
                        scaleX = 0.82f + titleReveal.value * 0.18f
                        scaleY = 0.82f + titleReveal.value * 0.18f
                    }
                    .background(poster.accent.copy(alpha = 0.12f), CircleShape)
                    .border(1.dp, poster.accent.copy(alpha = 0.38f), CircleShape),
                contentAlignment = Alignment.Center
            ) {
                Text(
                    text = poster.emblem,
                    color = poster.accent,
                    fontSize = 38.sp,
                    fontWeight = FontWeight.Bold
                )
                Canvas(Modifier.fillMaxSize()) {
                    drawCircle(
                        color = poster.accent.copy(alpha = 0.20f * glowPulse),
                        radius = size.minDimension * 0.56f,
                        style = androidx.compose.ui.graphics.drawscope.Stroke(width = 1.4f)
                    )
                }
            }

            Spacer(Modifier.height(24.dp))

            Text(
                text = poster.title,
                color = Color.White,
                fontSize = 40.sp,
                lineHeight = 50.sp,
                fontWeight = FontWeight.Bold,
                modifier = Modifier.graphicsLayer {
                    alpha = titleReveal.value
                    translationY = (1f - titleReveal.value) * 26f * density.density
                }
            )
            Spacer(Modifier.height(12.dp))
            Text(
                text = poster.subtitle,
                color = Color.White.copy(alpha = 0.70f),
                fontSize = 15.sp,
                lineHeight = 23.sp,
                modifier = Modifier.graphicsLayer {
                    alpha = titleReveal.value
                    translationY = (1f - titleReveal.value) * 18f * density.density
                }
            )

            Spacer(Modifier.weight(0.45f))

            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .graphicsLayer {
                        alpha = statReveal.value
                        translationY = (1f - statReveal.value) * 20f * density.density
                    }
                    .background(Color.White.copy(alpha = 0.055f), RoundedCornerShape(26.dp))
                    .border(1.dp, Color.White.copy(alpha = 0.10f), RoundedCornerShape(26.dp))
                    .padding(horizontal = 22.dp, vertical = 20.dp)
            ) {
                Row(verticalAlignment = Alignment.Bottom) {
                    Text(
                        text = formatStat((poster.stat * statProgress.value).toLong()),
                        color = poster.accent,
                        fontSize = 40.sp,
                        lineHeight = 44.sp,
                        fontWeight = FontWeight.Bold
                    )
                    Spacer(Modifier.width(6.dp))
                    Text(
                        text = poster.statSuffix,
                        color = poster.accent.copy(alpha = 0.82f),
                        fontSize = 16.sp,
                        fontWeight = FontWeight.SemiBold,
                        modifier = Modifier.padding(bottom = 6.dp)
                    )
                }
                Spacer(Modifier.height(6.dp))
                Text(
                    text = poster.statLabel,
                    color = Color.White.copy(alpha = 0.58f),
                    fontSize = 12.sp
                )
                Spacer(Modifier.height(16.dp))
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(4.dp)
                        .background(Color.White.copy(alpha = 0.10f), RoundedCornerShape(50))
                ) {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth(statProgress.value.coerceIn(0.02f, 1f))
                            .height(4.dp)
                            .background(poster.accent, RoundedCornerShape(50))
                    )
                }
            }

            Spacer(Modifier.height(20.dp))
            Text(
                text = poster.slogan,
                color = Color.White.copy(alpha = 0.86f),
                fontSize = 17.sp,
                lineHeight = 25.sp,
                fontWeight = FontWeight.Medium,
                modifier = Modifier.graphicsLayer {
                    alpha = sloganReveal.value
                    translationY = (1f - sloganReveal.value) * 16f * density.density
                }
            )

            Spacer(Modifier.weight(0.28f))

            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .graphicsLayer { alpha = sloganReveal.value },
                horizontalArrangement = Arrangement.Center,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = "公益宣传 · 让科技有温度",
                    color = Color.White.copy(alpha = 0.38f),
                    fontSize = 10.sp,
                    letterSpacing = 2.sp,
                    textAlign = TextAlign.Center
                )
            }
            Spacer(Modifier.height(22.dp))
        }
    }
}
