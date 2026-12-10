package com.littlecodesauce.gglwb.music

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.expandVertically
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.shrinkVertically
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Clear
import androidx.compose.material.icons.rounded.DeleteOutline
import androidx.compose.material.icons.rounded.ExpandMore
import androidx.compose.material.icons.rounded.MusicNote
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material.icons.rounded.SkipNext
import androidx.compose.material.icons.rounded.SkipPrevious
import androidx.compose.material.icons.rounded.Stop
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.ui.components.GgIconActionButton
import com.littlecodesauce.gglwb.ui.components.GgInputBox
import com.littlecodesauce.gglwb.ui.components.GgTextField
import com.littlecodesauce.gglwb.ui.components.clickableWithTooltip
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.ggGlassSurface
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.service.MusicPlayerService
import androidx.compose.ui.platform.LocalContext
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgControlHeight
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose
import java.util.Locale

@Composable
fun MusicLaunchCard(
    modifier: Modifier = Modifier
) {
    val context = LocalContext.current
    val running = MusicPlayerService.running.collectAsState().value
    Row(
        modifier = modifier
            .fillMaxWidth()
            .ggGlassSurface(
                shape = GgShapes.Xl,
                baseColor = Rose.CardHigh.copy(alpha = 0.42f),
                borderColor = Rose.Divider,
                borderWidth = GgBorder.Thin,
                respectBgOpacity = false
            )
            .padding(horizontal = GgSpacing.Lg, vertical = GgSpacing.MdPlus),
        verticalAlignment = Alignment.CenterVertically
    ) {
        MusicArtwork(size = 44.dp, playing = running)
        Spacer(Modifier.width(GgSpacing.MdPlus))
        Column(Modifier.weight(1f)) {
            Text(
                tr("音乐播放器"),
                color = Rose.Text,
                fontSize = fsp(14.5f),
                fontWeight = FontWeight.SemiBold
            )
            Text(
                tr(if (running) "播放中 · 点按圆形按钮停止" else "点按圆形按钮启动悬浮播放"),
                color = Rose.TextSecond,
                fontSize = fsp(11.5f)
            )
        }
        Box(
            modifier = Modifier
                .size(48.dp)
                .ggGlassSurface(
                    shape = CircleShape,
                    baseColor = if (running) Rose.CardHigh else Rose.Primary,
                    borderColor = if (running) Rose.Primary.copy(alpha = 0.45f) else Rose.Primary.copy(alpha = 0.72f),
                    borderWidth = GgBorder.Default,
                    respectBgOpacity = false
                )
                .clickableWithTooltip(
                    tooltip = tr(if (running) "停止音乐播放器" else "启动音乐播放器"),
                    onClick = {
                        if (running) MusicPlayerService.stop(context)
                        else MusicPlayerService.open(context)
                    }
                ),
            contentAlignment = Alignment.Center
        ) {
            Icon(
                imageVector = if (running) Icons.Rounded.Stop else Icons.Rounded.PlayArrow,
                contentDescription = tr(if (running) "停止音乐播放器" else "启动音乐播放器"),
                tint = if (running) Rose.Primary else Rose.OnPrimary,
                modifier = Modifier.size(25.dp)
            )
        }
    }
}

@Composable
fun MusicFloatingPanel(
    controller: MusicPlayerController,
    library: MusicLibrary,
    onCollapse: () -> Unit,
    onStop: () -> Unit,
    modifier: Modifier = Modifier
) {
    val playback by controller.state.collectAsState()
    val tracks by library.tracks.collectAsState()
    val current = tracks.firstOrNull { it.id == playback.currentTrackId }
    var playlistExpanded by remember { mutableStateOf(false) }
    var seekPreview by remember { mutableStateOf<Float?>(null) }
    val duration = playback.durationMs.coerceAtLeast(0L)
    val displayedPosition = seekPreview?.let { (it * duration).toLong() } ?: playback.positionMs
    val progress = if (duration > 0L) {
        (displayedPosition.toFloat() / duration.toFloat()).coerceIn(0f, 1f)
    } else {
        0f
    }

    Column(
        modifier = modifier
            .fillMaxWidth()
            .ggGlassSurface(
                shape = GgShapes.Xxl,
                baseColor = Rose.Surface.copy(alpha = 0.82f),
                borderColor = Rose.Primary.copy(alpha = 0.24f),
                borderWidth = GgBorder.Thin,
                respectBgOpacity = false
            )
    ) {
        Box(
            Modifier
                .fillMaxWidth()
                .height(1.dp)
                .background(
                    Brush.horizontalGradient(
                        listOf(Color.Transparent, Rose.Primary.copy(alpha = 0.72f), Color.Transparent)
                    )
                )
        )
        Column(Modifier.padding(GgSpacing.Lg)) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically
            ) {
                MusicArtwork(size = 44.dp, playing = playback.isPlaying)
                Spacer(Modifier.width(GgSpacing.MdPlus))
                Column(Modifier.weight(1f)) {
                    Text(
                        tr("音乐播放器"),
                        color = Rose.Text,
                        fontSize = fsp(17f),
                        fontWeight = FontWeight.SemiBold
                    )
                    Text(
                        tr("拖动顶部移动 · 收起后继续播放"),
                        color = Rose.TextDim,
                        fontSize = fsp(10.5f)
                    )
                }
                GgIconActionButton(
                    icon = Icons.Rounded.ExpandMore,
                    contentDescription = "收起音乐面板",
                    onClick = onCollapse
                )
            }

            Spacer(Modifier.height(GgSpacing.Lg))
            Text(
                text = current?.title ?: tr("尚未选择歌曲"),
                color = if (current != null) Rose.Text else Rose.TextSecond,
                fontSize = fsp(15f),
                fontWeight = FontWeight.SemiBold,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
            Text(
                text = when {
                    playback.isPreparing -> tr("正在准备…")
                    playback.isPlaying -> tr("正在播放")
                    current != null -> tr("已暂停")
                    else -> tr("展开播放列表，选择一首 MP3")
                },
                color = if (playback.isPlaying) Rose.Primary else Rose.TextDim,
                fontSize = fsp(11f)
            )
            playback.error?.let {
                Spacer(Modifier.height(GgSpacing.Xs))
                Text(it, color = Rose.Red, fontSize = fsp(11f), maxLines = 2, overflow = TextOverflow.Ellipsis)
            }

            Spacer(Modifier.height(GgSpacing.Sm))
            Slider(
                value = progress,
                onValueChange = { if (duration > 0L) seekPreview = it },
                onValueChangeFinished = {
                    seekPreview?.let { fraction ->
                        controller.seekTo((fraction * duration).toLong())
                    }
                    seekPreview = null
                },
                enabled = duration > 0L && !playback.isPreparing,
                modifier = Modifier.fillMaxWidth(),
                colors = SliderDefaults.colors(
                    thumbColor = Rose.Primary,
                    activeTrackColor = Rose.Primary,
                    inactiveTrackColor = Rose.CardHigh,
                    disabledThumbColor = Rose.TextDim,
                    disabledActiveTrackColor = Rose.Primary.copy(alpha = 0.35f),
                    disabledInactiveTrackColor = Rose.CardHigh.copy(alpha = 0.60f)
                )
            )
            Row(Modifier.fillMaxWidth()) {
                Text(formatMusicTime(displayedPosition), color = Rose.TextDim, fontSize = fsp(10.5f))
                Spacer(Modifier.weight(1f))
                Text(formatMusicTime(duration), color = Rose.TextDim, fontSize = fsp(10.5f))
            }

            Spacer(Modifier.height(GgSpacing.Sm))
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.Center,
                verticalAlignment = Alignment.CenterVertically
            ) {
                GgIconActionButton(
                    icon = Icons.Rounded.SkipPrevious,
                    contentDescription = "上一首",
                    enabled = tracks.isNotEmpty(),
                    boxSize = 40.dp,
                    onClick = controller::previous
                )
                Spacer(Modifier.width(GgSpacing.Lg))
                Box(
                    modifier = Modifier
                        .size(50.dp)
                        .background(Rose.Primary.copy(alpha = 0.90f), CircleShape)
                        .clickableWithTooltip(enabled = tracks.isNotEmpty()) {
                            controller.togglePlayPause()
                        },
                    contentAlignment = Alignment.Center
                ) {
                    if (playback.isPreparing && playback.isPlaying) {
                        CircularProgressIndicator(
                            color = Rose.OnPrimary,
                            strokeWidth = 2.dp,
                            modifier = Modifier.size(23.dp)
                        )
                    } else {
                        Icon(
                            imageVector = if (playback.isPlaying) Icons.Rounded.Pause else Icons.Rounded.PlayArrow,
                            contentDescription = if (playback.isPlaying) "暂停" else "播放",
                            tint = Rose.OnPrimary,
                            modifier = Modifier.size(29.dp)
                        )
                    }
                }
                Spacer(Modifier.width(GgSpacing.Lg))
                GgIconActionButton(
                    icon = Icons.Rounded.SkipNext,
                    contentDescription = "下一首",
                    enabled = tracks.isNotEmpty(),
                    boxSize = 40.dp,
                    onClick = controller::next
                )
                Spacer(Modifier.width(GgSpacing.Md))
                GgIconActionButton(
                    icon = Icons.Rounded.Stop,
                    contentDescription = "停止并关闭",
                    tint = Rose.Red,
                    boxSize = 36.dp,
                    onClick = onStop
                )
            }

            Spacer(Modifier.height(GgSpacing.MdPlus))
            MusicPlaylist(
                tracks = tracks,
                currentTrackId = playback.currentTrackId,
                expanded = playlistExpanded,
                onExpandedChange = { playlistExpanded = it },
                onPlay = controller::play,
                onDelete = controller::delete
            )
        }
    }
}

@Composable
fun MusicPlaylist(
    tracks: List<MusicTrack>,
    currentTrackId: String?,
    expanded: Boolean,
    onExpandedChange: (Boolean) -> Unit,
    onPlay: (String) -> Unit,
    onDelete: (String) -> Unit,
    modifier: Modifier = Modifier
) {
    var query by remember { mutableStateOf(TextFieldValue("")) }
    val filteredTracks = filterMusicTracks(tracks, query.text)
    val arrowRotation by animateFloatAsState(if (expanded) 180f else 0f, label = "musicListArrow")

    Column(modifier.fillMaxWidth()) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .ggGlassSurface(
                    shape = GgShapes.Md,
                    baseColor = Rose.CardHigh.copy(alpha = 0.36f),
                    borderColor = Rose.Divider,
                    borderWidth = GgBorder.Thin,
                    respectBgOpacity = false
                )
                .clickableWithTooltip { onExpandedChange(!expanded) }
                .padding(horizontal = GgSpacing.MdPlus, vertical = GgSpacing.Sm),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Text(
                tr("播放列表 · ${tracks.size} 首"),
                color = Rose.TextSecond,
                fontSize = fsp(12f),
                fontWeight = FontWeight.Medium,
                modifier = Modifier.weight(1f)
            )
            Icon(
                imageVector = Icons.Rounded.ExpandMore,
                contentDescription = if (expanded) "收起播放列表" else "展开播放列表",
                tint = Rose.TextSecond,
                modifier = Modifier.size(20.dp).rotate(arrowRotation)
            )
        }

        AnimatedVisibility(
            visible = expanded,
            enter = fadeIn() + expandVertically(),
            exit = fadeOut() + shrinkVertically()
        ) {
            Column {
                Spacer(Modifier.height(GgSpacing.Sm))
                GgInputBox(
                    height = GgControlHeight.Input,
                    backgroundColor = Rose.CardHigh.copy(alpha = 0.32f),
                    borderColor = Rose.Divider,
                    prefix = {
                        Icon(
                            imageVector = Icons.Rounded.Search,
                            contentDescription = null,
                            tint = Rose.TextDim,
                            modifier = Modifier.size(18.dp)
                        )
                        Spacer(Modifier.width(GgSpacing.Sm))
                    },
                    trailing = {
                        if (query.text.isNotEmpty()) {
                            GgIconActionButton(
                                icon = Icons.Rounded.Clear,
                                contentDescription = "清除搜索",
                                onClick = { query = TextFieldValue("") }
                            )
                        }
                    }
                ) {
                    GgTextField(
                        value = query,
                        onValueChange = { query = it },
                        placeholder = "搜索歌名或文件名",
                        suppressSystemKeyboard = false,
                        modifier = Modifier.weight(1f)
                    )
                }
                Spacer(Modifier.height(GgSpacing.Sm))
                when {
                    tracks.isEmpty() -> Text(
                        tr("请先在音乐管理中导入 MP3"),
                        color = Rose.TextDim,
                        fontSize = fsp(12f),
                        modifier = Modifier.padding(vertical = GgSpacing.Lg)
                    )
                    filteredTracks.isEmpty() -> Text(
                        tr("没有匹配的音乐"),
                        color = Rose.TextSecond,
                        fontSize = fsp(12f),
                        modifier = Modifier.padding(vertical = GgSpacing.Lg)
                    )
                    else -> {
                        Text(
                            tr("显示 ${filteredTracks.size} / ${tracks.size} 首"),
                            color = Rose.TextDim,
                            fontSize = fsp(10.5f),
                            modifier = Modifier.padding(bottom = GgSpacing.Xs)
                        )
                        LazyColumn(
                            modifier = Modifier.fillMaxWidth().heightIn(max = 220.dp),
                            verticalArrangement = Arrangement.spacedBy(GgSpacing.Sm),
                            contentPadding = PaddingValues(bottom = 2.dp)
                        ) {
                            items(filteredTracks, key = MusicTrack::id) { track ->
                                MusicTrackRow(
                                    track = track,
                                    selected = track.id == currentTrackId,
                                    onClick = { onPlay(track.id) },
                                    onDelete = { onDelete(track.id) }
                                )
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun MusicArtwork(size: Dp, playing: Boolean) {
    Box(
        modifier = Modifier
            .size(size)
            .ggGlassSurface(
                shape = CircleShape,
                baseColor = Rose.Primary.copy(alpha = if (playing) 0.30f else 0.16f),
                borderColor = Rose.Primary.copy(alpha = 0.42f),
                borderWidth = GgBorder.Thin,
                respectBgOpacity = false
            ),
        contentAlignment = Alignment.Center
    ) {
        Icon(
            imageVector = Icons.Rounded.MusicNote,
            contentDescription = null,
            tint = Rose.Primary,
            modifier = Modifier.size(size * 0.52f)
        )
    }
}

@Composable
internal fun MusicTrackRow(
    track: MusicTrack,
    selected: Boolean,
    onClick: () -> Unit,
    onDelete: () -> Unit
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .ggGlassSurface(
                shape = GgShapes.Md,
                baseColor = if (selected) Rose.Primary.copy(alpha = 0.18f) else Rose.CardHigh.copy(alpha = 0.34f),
                borderColor = if (selected) Rose.Primary.copy(alpha = 0.48f) else Rose.Divider,
                borderWidth = GgBorder.Thin,
                respectBgOpacity = false
            )
            .clickableWithTooltip(onClick = onClick)
            .padding(start = GgSpacing.MdPlus, top = GgSpacing.Sm, bottom = GgSpacing.Sm, end = GgSpacing.Xs),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Icon(
            imageVector = if (selected) Icons.Rounded.PlayArrow else Icons.Rounded.MusicNote,
            contentDescription = null,
            tint = if (selected) Rose.Primary else Rose.TextDim,
            modifier = Modifier.size(18.dp)
        )
        Spacer(Modifier.width(GgSpacing.MdPlus))
        Column(Modifier.weight(1f)) {
            Text(
                track.title,
                color = if (selected) Rose.Primary else Rose.Text,
                fontSize = fsp(13f),
                fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Normal,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis
            )
            Text(
                "MP3 · ${formatMusicSize(track.sizeBytes)}",
                color = Rose.TextDim,
                fontSize = fsp(10.5f)
            )
        }
        GgIconActionButton(
            icon = Icons.Rounded.DeleteOutline,
            contentDescription = "删除 ${track.title}",
            tint = Rose.Red,
            onClick = onDelete
        )
    }
}

internal fun formatMusicTime(positionMs: Long): String {
    val totalSeconds = positionMs.coerceAtLeast(0L) / 1000L
    val hours = totalSeconds / 3600L
    val minutes = (totalSeconds % 3600L) / 60L
    val seconds = totalSeconds % 60L
    return if (hours > 0L) {
        String.format(Locale.US, "%d:%02d:%02d", hours, minutes, seconds)
    } else {
        String.format(Locale.US, "%d:%02d", totalSeconds / 60L, seconds)
    }
}

internal fun formatMusicSize(sizeBytes: Long): String = when {
    sizeBytes >= 1024L * 1024L -> String.format(Locale.US, "%.1f MB", sizeBytes / 1024f / 1024f)
    sizeBytes > 0L -> String.format(Locale.US, "%.0f KB", sizeBytes / 1024f)
    else -> "0 KB"
}
