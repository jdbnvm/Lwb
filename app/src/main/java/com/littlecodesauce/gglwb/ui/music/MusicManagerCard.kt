package com.littlecodesauce.gglwb.ui.music

import android.net.Uri
import androidx.activity.compose.LocalActivityResultRegistryOwner
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.MusicNote
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.core.FileBrowserTarget
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.core.Sheet
import com.littlecodesauce.gglwb.music.MusicLaunchCard
import com.littlecodesauce.gglwb.music.MusicLibrary
import com.littlecodesauce.gglwb.music.MusicPlaylist
import com.littlecodesauce.gglwb.music.MusicTrack
import com.littlecodesauce.gglwb.service.MusicPlayerService
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgControlHeight
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

@Composable
fun MusicManagerCard(
    modifier: Modifier = Modifier,
    returnSheet: Sheet = Sheet.APPEARANCE
) {
    val context = LocalContext.current
    val appContext = context.applicationContext
    val library = remember(appContext) { MusicLibrary.get(appContext) }
    val tracks by library.tracks.collectAsState()
    val scope = rememberCoroutineScope()
    val hasActivityResultOwner = LocalActivityResultRegistryOwner.current != null
    var importing by remember { mutableStateOf(false) }
    var playlistExpanded by remember { mutableStateOf(true) }

    fun showImportResult(result: Result<MusicTrack>) {
        importing = false
        result.onSuccess {
            Session.toast("已导入音乐：${it.title}")
        }.onFailure {
            Session.toast(it.message ?: "导入音乐失败")
        }
    }

    fun importUri(uri: Uri) {
        if (importing) return
        importing = true
        scope.launch {
            val result = withContext(Dispatchers.IO) { library.importFromUri(appContext, uri) }
            showImportResult(result)
        }
    }

    Column(
        modifier
            .fillMaxWidth()
            .background(Rose.CardHigh, GgShapes.Md)
            .padding(horizontal = 14.dp, vertical = GgSpacing.MdPlus),
        verticalArrangement = Arrangement.spacedBy(GgSpacing.Sm)
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Icon(
                imageVector = Icons.Rounded.MusicNote,
                contentDescription = null,
                tint = Rose.Primary,
                modifier = Modifier.size(21.dp)
            )
            Spacer(Modifier.width(GgSpacing.MdPlus))
            Column(Modifier.weight(1f)) {
                Text(tr("音乐管理"), color = Rose.Text, fontSize = fsp(14f), fontWeight = FontWeight.Medium)
                Text(
                    tr("导入 MP3 私有副本 · 删除不影响源文件"),
                    color = Rose.TextDim,
                    fontSize = fsp(10.8f)
                )
            }
            Text(
                tr("${tracks.size} 首"),
                color = Rose.TextSecond,
                fontSize = fsp(11.5f)
            )
        }

        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(GgSpacing.Md)
        ) {
            if (hasActivityResultOwner) {
                SafMusicImportButton(
                    enabled = !importing,
                    importing = importing,
                    modifier = Modifier.weight(1f),
                    onUri = ::importUri
                )
            } else {
                RoseButton(
                    label = "导入 MP3",
                    filled = true,
                    enabled = !importing,
                    modifier = Modifier.weight(1f).height(GgControlHeight.Compact)
                ) {
                    Session.openFileBrowser(
                        initialPath = "/sdcard/Download",
                        selectDirectory = false,
                        returnSheet = returnSheet,
                        target = FileBrowserTarget.MUSIC
                    )
                }
            }
        }

        if (importing) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(GgSpacing.Md)
            ) {
                CircularProgressIndicator(color = Rose.Primary, strokeWidth = 2.dp, modifier = Modifier.size(16.dp))
                Text(tr("正在复制到应用私有目录…"), color = Rose.TextSecond, fontSize = fsp(11f))
            }
        }

        MusicLaunchCard()
        MusicPlaylist(
            tracks = tracks,
            currentTrackId = null,
            expanded = playlistExpanded,
            onExpandedChange = { playlistExpanded = it },
            onPlay = { MusicPlayerService.play(appContext, it) },
            onDelete = { MusicPlayerService.delete(appContext, it) }
        )
    }
}

@Composable
private fun SafMusicImportButton(
    enabled: Boolean,
    importing: Boolean,
    modifier: Modifier,
    onUri: (Uri) -> Unit
) {
    val launcher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) onUri(uri)
    }
    RoseButton(
        label = if (importing) "正在导入…" else "导入 MP3",
        filled = true,
        enabled = enabled,
        modifier = modifier.height(GgControlHeight.Compact)
    ) {
        launcher.launch(arrayOf("audio/mpeg", "audio/mp3", "application/octet-stream", "*/*"))
    }
}
