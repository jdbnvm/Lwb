package com.littlecodesauce.gglwb.music

import android.content.Context
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.os.Handler
import android.os.Looper
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/** 播放状态独立于 Session.Ui，仅供音乐面板、管理卡片和服务通知观察。 */
data class MusicPlaybackState(
    val currentTrackId: String? = null,
    val isPlaying: Boolean = false,
    val isPreparing: Boolean = false,
    val positionMs: Long = 0L,
    val durationMs: Long = 0L,
    val error: String? = null
)

internal object MusicQueue {
    fun adjacentIndex(ids: List<String>, currentId: String?, forward: Boolean): Int? {
        if (ids.isEmpty()) return null
        val current = ids.indexOf(currentId)
        if (current < 0) return if (forward) 0 else ids.lastIndex
        return if (forward) (current + 1) % ids.size else (current - 1 + ids.size) % ids.size
    }

    fun indexAfterRemoval(previousIndex: Int, newSize: Int): Int? =
        if (newSize <= 0) null else previousIndex.coerceAtLeast(0) % newSize
}

/** 所有 MediaPlayer 调用均切换到主线程；generation 与实例双重校验用于丢弃旧异步回调。 */
class MusicPlayerController(
    context: Context,
    private val library: MusicLibrary,
    private val scope: CoroutineScope,
    private val onError: (String) -> Unit = {}
) {
    private val appContext = context.applicationContext
    private val mainHandler = Handler(Looper.getMainLooper())
    private val _state = MutableStateFlow(MusicPlaybackState())
    val state: StateFlow<MusicPlaybackState> = _state.asStateFlow()

    private var player: MediaPlayer? = null
    private var prepared = false
    private var playWhenPrepared = false
    private var generation = 0L
    private var released = false

    private val progressTicker = object : Runnable {
        override fun run() {
            val currentPlayer = player
            if (!released && prepared && currentPlayer != null && _state.value.isPlaying) {
                runCatching {
                    _state.value = _state.value.copy(
                        positionMs = currentPlayer.currentPosition.toLong().coerceAtLeast(0L),
                        durationMs = currentPlayer.duration.toLong().coerceAtLeast(0L)
                    )
                }
            }
            if (!released) mainHandler.postDelayed(this, 250L)
        }
    }

    init {
        mainHandler.post(progressTicker)
    }

    fun play(trackId: String) = onMain {
        if (!released) playInternal(trackId, autoPlay = true)
    }

    fun togglePlayPause() = onMain {
        if (released) return@onMain
        val currentId = _state.value.currentTrackId
        val currentPlayer = player
        when {
            currentId == null -> {
                library.tracks.value.firstOrNull()?.let { playInternal(it.id, autoPlay = true) }
                    ?: reportError("请先导入 MP3 音乐")
            }
            _state.value.isPreparing -> {
                playWhenPrepared = !playWhenPrepared
                _state.value = _state.value.copy(isPlaying = playWhenPrepared, error = null)
            }
            currentPlayer == null || !prepared -> playInternal(currentId, autoPlay = true)
            else -> {
                runCatching {
                    if (currentPlayer.isPlaying) {
                        currentPlayer.pause()
                        _state.value = _state.value.copy(
                            isPlaying = false,
                            positionMs = currentPlayer.currentPosition.toLong().coerceAtLeast(0L),
                            durationMs = currentPlayer.duration.toLong().coerceAtLeast(0L),
                            error = null
                        )
                    } else {
                        currentPlayer.start()
                        _state.value = _state.value.copy(
                            isPlaying = true,
                            positionMs = currentPlayer.currentPosition.toLong().coerceAtLeast(0L),
                            durationMs = currentPlayer.duration.toLong().coerceAtLeast(0L),
                            error = null
                        )
                    }
                }.onFailure {
                    failPlayback(generation, currentPlayer, "无法切换播放状态")
                }
            }
        }
    }

    fun next() = onMain {
        if (!released) playAdjacentInternal(forward = true)
    }

    fun previous() = onMain {
        if (!released) playAdjacentInternal(forward = false)
    }

    fun stop() = onMain {
        if (!released) stopPlaybackInternal()
    }

    fun seekTo(positionMs: Long) = onMain {
        if (released || _state.value.isPreparing) return@onMain
        val currentPlayer = player
        if (currentPlayer == null || !prepared) return@onMain
        runCatching {
            val duration = currentPlayer.duration.toLong().coerceAtLeast(0L)
            if (duration <= 0L) return@runCatching
            val target = positionMs.coerceIn(0L, duration)
            currentPlayer.seekTo(target.toInt())
            _state.value = _state.value.copy(
                positionMs = target,
                durationMs = duration,
                error = null
            )
        }.onFailure { reportError("无法调整播放进度") }
    }

    fun delete(trackId: String) = onMain {
        if (released) return@onMain
        val oldIds = library.tracks.value.map(MusicTrack::id)
        val oldIndex = oldIds.indexOf(trackId).coerceAtLeast(0)
        val deletingCurrent = _state.value.currentTrackId == trackId
        val resumeAfterDelete = _state.value.isPlaying || _state.value.isPreparing
        val switchGeneration = if (deletingCurrent) {
            stopPlaybackInternal()
            generation
        } else {
            null
        }

        scope.launch(Dispatchers.IO) {
            val result = library.delete(trackId)
            withContext(Dispatchers.Main.immediate) {
                if (released) return@withContext
                result.onFailure {
                    reportError(it.message ?: "删除音乐失败")
                    return@withContext
                }

                val becameCurrentWhileDeleting = _state.value.currentTrackId == trackId
                if (!deletingCurrent && !becameCurrentWhileDeleting) return@withContext
                if (deletingCurrent && generation != switchGeneration) return@withContext

                val resumeLateCurrent = _state.value.isPlaying || _state.value.isPreparing
                if (becameCurrentWhileDeleting && !deletingCurrent) stopPlaybackInternal()
                val ids = library.tracks.value.map(MusicTrack::id)
                val nextIndex = MusicQueue.indexAfterRemoval(oldIndex, ids.size) ?: return@withContext
                val shouldResume = resumeAfterDelete || becameCurrentWhileDeleting && resumeLateCurrent
                playInternal(ids[nextIndex], autoPlay = shouldResume)
            }
        }
    }

    fun release() = onMain {
        if (released) return@onMain
        released = true
        stopPlaybackInternal()
        mainHandler.removeCallbacks(progressTicker)
    }

    private fun playAdjacentInternal(forward: Boolean) {
        val ids = library.tracks.value.map(MusicTrack::id)
        val index = MusicQueue.adjacentIndex(ids, _state.value.currentTrackId, forward)
        if (index == null) {
            reportError("请先导入 MP3 音乐")
        } else {
            playInternal(ids[index], autoPlay = true)
        }
    }

    private fun playInternal(trackId: String, autoPlay: Boolean) {
        val track = library.tracks.value.firstOrNull { it.id == trackId }
        if (track == null) {
            reportError("音乐记录不存在")
            return
        }
        val file = library.fileFor(track)
        if (!file.isFile) {
            reportError("音乐文件丢失，已校正音乐列表")
            scope.launch(Dispatchers.IO) { library.reload() }
            return
        }

        generation++
        val callbackGeneration = generation
        releasePlayer()
        playWhenPrepared = autoPlay
        _state.value = MusicPlaybackState(
            currentTrackId = trackId,
            isPlaying = autoPlay,
            isPreparing = true
        )

        val media = MediaPlayer()
        player = media
        media.setAudioAttributes(
            AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_MEDIA)
                .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                .build()
        )
        media.setOnPreparedListener { preparedPlayer ->
            if (!isCurrentCallback(callbackGeneration, preparedPlayer)) return@setOnPreparedListener
            runCatching {
                prepared = true
                val shouldPlay = playWhenPrepared
                if (shouldPlay) preparedPlayer.start()
                _state.value = MusicPlaybackState(
                    currentTrackId = trackId,
                    isPlaying = shouldPlay,
                    isPreparing = false,
                    positionMs = preparedPlayer.currentPosition.toLong().coerceAtLeast(0L),
                    durationMs = preparedPlayer.duration.toLong().coerceAtLeast(0L)
                )
            }.onFailure {
                failPlayback(callbackGeneration, preparedPlayer, "无法开始播放：${track.title}")
            }
        }
        media.setOnCompletionListener { completedPlayer ->
            if (isCurrentCallback(callbackGeneration, completedPlayer)) {
                playAdjacentInternal(forward = true)
            }
        }
        media.setOnErrorListener { errorPlayer, what, extra ->
            if (isCurrentCallback(callbackGeneration, errorPlayer)) {
                failPlayback(callbackGeneration, errorPlayer, "播放失败（$what/$extra）：${track.title}")
            }
            true
        }

        runCatching {
            media.setDataSource(appContext, android.net.Uri.fromFile(file))
            media.prepareAsync()
        }.onFailure {
            failPlayback(callbackGeneration, media, it.message ?: "无法读取音乐文件")
        }
    }

    private fun isCurrentCallback(callbackGeneration: Long, callbackPlayer: MediaPlayer): Boolean =
        !released && callbackGeneration == generation && callbackPlayer === player

    private fun failPlayback(callbackGeneration: Long, failedPlayer: MediaPlayer, message: String) {
        if (!isCurrentCallback(callbackGeneration, failedPlayer)) return
        val currentId = _state.value.currentTrackId
        generation++
        releasePlayer()
        _state.value = MusicPlaybackState(currentTrackId = currentId, error = message)
        onError(message)
    }

    private fun stopPlaybackInternal() {
        generation++
        releasePlayer()
        _state.value = MusicPlaybackState()
    }

    private fun releasePlayer() {
        prepared = false
        playWhenPrepared = false
        val old = player ?: return
        player = null
        runCatching { old.setOnPreparedListener(null) }
        runCatching { old.setOnCompletionListener(null) }
        runCatching { old.setOnErrorListener(null) }
        runCatching { old.release() }
    }

    private fun reportError(message: String) {
        _state.value = _state.value.copy(error = message)
        onError(message)
    }

    private inline fun onMain(crossinline action: () -> Unit) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            action()
        } else {
            mainHandler.post { action() }
        }
    }
}
