package com.littlecodesauce.gglwb.music

import android.content.Context
import android.net.Uri
import android.provider.OpenableColumns
import com.littlecodesauce.gglwb.R
import com.littlecodesauce.gglwb.data.SimpleJson
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import java.io.File
import java.io.FileOutputStream
import java.io.IOException
import java.io.InputStream
import java.util.Locale
import java.util.UUID

data class MusicTrack(
    val id: String,
    val title: String,
    val fileName: String,
    val sizeBytes: Long,
    val importedAt: Long
)

internal fun filterMusicTracks(tracks: List<MusicTrack>, query: String): List<MusicTrack> {
    val needle = query.trim().lowercase(Locale.ROOT)
    if (needle.isEmpty()) return tracks
    return tracks.filter { track ->
        track.title.lowercase(Locale.ROOT).contains(needle) ||
            track.fileName.lowercase(Locale.ROOT).contains(needle)
    }
}

/** 应用私有 MP3 副本及其元数据；所有导入均流式复制，不持有 SAF 源文件句柄。 */
class MusicLibrary internal constructor(
    private val directory: File
) {
    private val metadataFile = File(directory, METADATA_FILE)
    private val metadataBackup = File(directory, "$METADATA_FILE.bak")
    private val _tracks = MutableStateFlow<List<MusicTrack>>(emptyList())
    val tracks: StateFlow<List<MusicTrack>> = _tracks.asStateFlow()

    init {
        reload()
    }

    @Synchronized
    fun reload(): List<MusicTrack> {
        val decoded = decodeMetadata(readMetadata())
        val reconciled = decoded.mapNotNull { track ->
            if (!isSafeTrack(track)) return@mapNotNull null
            val file = File(directory, track.fileName)
            if (!file.isFile) null else track.copy(sizeBytes = file.length())
        }.distinctBy { it.id }
        _tracks.value = reconciled
        if (reconciled != decoded) {
            runCatching { persist(reconciled) }
        }
        return reconciled
    }

    fun fileFor(track: MusicTrack): File {
        require(isSafeTrack(track)) { "非法音乐内部文件名" }
        return File(directory, track.fileName)
    }

    fun importFromUri(context: Context, uri: Uri): Result<MusicTrack> {
        val displayName = resolveDisplayName(context, uri)
        val mimeType = runCatching { context.contentResolver.getType(uri) }.getOrNull()
        val importName = when {
            displayName.endsWith(".mp3", ignoreCase = true) -> displayName
            displayName.substringAfterLast('.', "").isEmpty() &&
                (mimeType == "audio/mpeg" || mimeType == "audio/mp3") -> "$displayName.mp3"
            else -> displayName
        }
        return import(importName) {
            context.contentResolver.openInputStream(uri)
                ?: throw IOException("无法读取所选 MP3 文件")
        }
    }

    fun importFromFile(sourcePath: String): Result<MusicTrack> {
        val source = File(sourcePath)
        if (!source.isFile || !source.canRead()) {
            return Result.failure(IOException("找不到或无法读取 MP3 文件"))
        }
        return import(source.name) { source.inputStream() }
    }

    @Synchronized
    internal fun import(displayName: String, openInput: () -> InputStream): Result<MusicTrack> {
        val cleanName = displayName.trim().substringAfterLast('/').substringAfterLast('\\')
        if (!cleanName.endsWith(".mp3", ignoreCase = true)) {
            return Result.failure(IllegalArgumentException("仅支持导入 .mp3 音乐文件"))
        }
        val title = titleFromFileName(cleanName)
        var temporary: File? = null
        var destination: File? = null
        return runCatching {
            if (!directory.exists() && !directory.mkdirs()) {
                throw IOException("无法创建私有音乐目录")
            }
            if (!directory.isDirectory) throw IOException("私有音乐目录不可用")

            var target: File
            do {
                target = File(directory, "${UUID.randomUUID()}.mp3")
            } while (target.exists())
            destination = target
            val temp = File(directory, ".import_${UUID.randomUUID()}.part")
            temporary = temp

            openInput().use { input ->
                FileOutputStream(temp).use { output ->
                    val buffer = ByteArray(COPY_BUFFER_SIZE)
                    while (true) {
                        val count = input.read(buffer)
                        if (count < 0) break
                        if (count == 0) continue
                        output.write(buffer, 0, count)
                    }
                    output.flush()
                    output.fd.sync()
                }
            }
            if (temp.length() <= 0L) throw IOException("所选 MP3 文件为空")
            if (!temp.renameTo(target)) throw IOException("无法保存 MP3 私有副本")

            val track = MusicTrack(
                id = target.nameWithoutExtension,
                title = title,
                fileName = target.name,
                sizeBytes = target.length(),
                importedAt = System.currentTimeMillis()
            )
            val updated = _tracks.value + track
            try {
                persist(updated)
            } catch (error: Throwable) {
                target.delete()
                throw error
            }
            _tracks.value = updated
            track
        }.onFailure {
            temporary?.delete()
            destination?.takeIf { file -> file.name !in _tracks.value.map(MusicTrack::fileName) }?.delete()
        }
    }

    @Synchronized
    private fun installBuiltinLucky(context: Context) {
        val marker = File(directory, BUILTIN_LUCKY_MARKER)
        if (marker.exists()) return
        val destination = File(directory, "$BUILTIN_LUCKY_ID.mp3")
        if (_tracks.value.any { it.id == BUILTIN_LUCKY_ID } && destination.isFile) {
            marker.createNewFile()
            return
        }

        var temporary: File? = null
        var installed = false
        runCatching {
            if (!directory.exists() && !directory.mkdirs()) {
                throw IOException("无法创建私有音乐目录")
            }
            if (!directory.isDirectory) throw IOException("私有音乐目录不可用")
            val temp = File(directory, ".${BUILTIN_LUCKY_ID}_install.part")
            temporary = temp
            context.resources.openRawResource(R.raw.lucky).use { input ->
                FileOutputStream(temp).use { output ->
                    val buffer = ByteArray(COPY_BUFFER_SIZE)
                    while (true) {
                        val count = input.read(buffer)
                        if (count < 0) break
                        if (count == 0) continue
                        output.write(buffer, 0, count)
                    }
                    output.flush()
                    output.fd.sync()
                }
            }
            if (temp.length() <= 0L) throw IOException("内置 MP3 文件为空")
            if (destination.exists() && !destination.delete()) {
                throw IOException("无法清理旧内置 MP3 副本")
            }
            if (!temp.renameTo(destination)) throw IOException("无法保存内置 MP3 私有副本")
            val track = MusicTrack(
                id = BUILTIN_LUCKY_ID,
                title = "lucky",
                fileName = destination.name,
                sizeBytes = destination.length(),
                importedAt = System.currentTimeMillis()
            )
            val updated = _tracks.value.filterNot { it.id == track.id } + track
            persist(updated)
            installed = true
            _tracks.value = updated
            if (!marker.createNewFile() && !marker.exists()) {
                throw IOException("无法写入内置音乐安装标记")
            }
        }.onFailure {
            temporary?.delete()
            if (!installed) destination.delete()
        }
    }

    /** 删除指定内部副本；track.id 不对应任何 SAF URI，因此不会触碰导入源文件。 */
    @Synchronized
    fun delete(trackId: String): Result<Unit> {
        val track = _tracks.value.firstOrNull { it.id == trackId }
            ?: return Result.failure(IllegalArgumentException("音乐记录不存在"))
        return runCatching {
            val file = fileFor(track)
            if (file.exists() && !file.delete()) throw IOException("无法删除 MP3 私有副本")
            val updated = _tracks.value.filterNot { it.id == trackId }
            try {
                persist(updated)
            } finally {
                // 文件已删除时，即使元数据写入失败，内存状态也不能继续保留失效记录。
                _tracks.value = updated
            }
        }
    }

    private fun resolveDisplayName(context: Context, uri: Uri): String {
        runCatching {
            context.contentResolver.query(
                uri,
                arrayOf(OpenableColumns.DISPLAY_NAME),
                null,
                null,
                null
            )?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val index = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    val name = if (index >= 0) cursor.getString(index) else null
                    if (!name.isNullOrBlank()) return name
                }
            }
        }
        return uri.lastPathSegment?.substringAfterLast('/')?.takeIf { it.isNotBlank() }
            ?: "music.mp3"
    }

    private fun persist(entries: List<MusicTrack>) {
        if (!directory.exists() && !directory.mkdirs()) throw IOException("无法创建私有音乐目录")
        val temp = File(directory, "$METADATA_FILE.tmp")
        try {
            FileOutputStream(temp).use { output ->
                output.write(encodeMetadata(entries).toByteArray(Charsets.UTF_8))
                output.flush()
                output.fd.sync()
            }
            if (metadataBackup.exists() && !metadataBackup.delete()) {
                throw IOException("无法清理旧音乐元数据备份")
            }
            val hadMetadata = metadataFile.exists()
            if (hadMetadata && !metadataFile.renameTo(metadataBackup)) {
                throw IOException("无法备份旧音乐元数据")
            }
            if (!temp.renameTo(metadataFile)) {
                if (hadMetadata) metadataBackup.renameTo(metadataFile)
                throw IOException("无法写入音乐元数据")
            }
            if (hadMetadata) metadataBackup.delete()
        } finally {
            temp.delete()
        }
    }

    private fun readMetadata(): String? {
        val source = if (metadataFile.isFile) metadataFile else metadataBackup
        if (!source.isFile) return null
        return runCatching { source.readText(Charsets.UTF_8) }.getOrNull()
    }

    private fun encodeMetadata(entries: List<MusicTrack>): String = SimpleJson.stringify(
        entries.map { track ->
            linkedMapOf<String, Any?>(
                "id" to track.id,
                "title" to track.title,
                "file" to track.fileName,
                "size" to track.sizeBytes,
                "importedAt" to track.importedAt
            )
        }
    )

    private fun decodeMetadata(json: String?): List<MusicTrack> {
        if (json.isNullOrBlank()) return emptyList()
        val array = runCatching { SimpleJson.parse(json) as? List<*> }.getOrNull() ?: return emptyList()
        return array.mapNotNull { value ->
            val item = value as? Map<*, *> ?: return@mapNotNull null
            val id = (item["id"] as? String)?.trim().orEmpty()
            val fileName = (item["file"] as? String)?.trim().orEmpty()
            val title = (item["title"] as? String)?.trim().orEmpty()
            if (id.isEmpty() || fileName.isEmpty()) return@mapNotNull null
            MusicTrack(
                id = id,
                title = title.ifEmpty { titleFromFileName(fileName) },
                fileName = fileName,
                sizeBytes = (item["size"] as? Number)?.toLong() ?: 0L,
                importedAt = (item["importedAt"] as? Number)?.toLong() ?: 0L
            )
        }
    }

    private fun isSafeTrack(track: MusicTrack): Boolean =
        track.id.matches(INTERNAL_ID_REGEX) && track.fileName == "${track.id}.mp3"

    companion object {
        private const val METADATA_FILE = "library.json"
        private const val BUILTIN_LUCKY_ID = "builtin_lucky"
        private const val BUILTIN_LUCKY_MARKER = ".builtin_lucky_installed"
        private const val COPY_BUFFER_SIZE = 32 * 1024
        private val INTERNAL_ID_REGEX = Regex("[A-Za-z0-9_-]+")

        @Volatile
        private var instance: MusicLibrary? = null

        /** 卡片与服务共享同一实例，首次访问时才读取并校正私有目录。 */
        @JvmStatic
        fun get(context: Context): MusicLibrary {
            instance?.let { return it }
            return synchronized(this) {
                instance ?: MusicLibrary(File(context.applicationContext.filesDir, "music")).also {
                    it.installBuiltinLucky(context.applicationContext)
                    instance = it
                }
            }
        }

        internal fun titleFromFileName(fileName: String): String {
            val clean = fileName.trim()
            val stem = if (clean.endsWith(".mp3", ignoreCase = true)) {
                clean.substring(0, clean.length - 4)
            } else {
                clean
            }
            return stem.trim().ifEmpty { "未命名音乐" }
        }
    }
}
