package com.littlecodesauce.gglwb

import com.littlecodesauce.gglwb.music.MusicLibrary
import com.littlecodesauce.gglwb.music.MusicQueue
import com.littlecodesauce.gglwb.music.MusicTrack
import com.littlecodesauce.gglwb.music.filterMusicTracks
import com.littlecodesauce.gglwb.music.formatMusicTime
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Rule
import org.junit.Test
import org.junit.rules.TemporaryFolder
import java.io.ByteArrayInputStream
import java.io.File
import java.io.IOException
import java.io.InputStream

class MusicLibraryTest {
    @get:Rule
    val temporaryFolder = TemporaryFolder()

    @Test
    fun import_streamsToUniquePrivateCopiesAndRoundTripsMetadata() {
        val source = temporaryFolder.newFile("原歌曲.MP3").apply {
            writeBytes(ByteArray(128 * 1024) { (it % 251).toByte() })
        }
        val directory = File(temporaryFolder.root, "files/music")
        val library = MusicLibrary(directory)

        val first = library.importFromFile(source.absolutePath).getOrThrow()
        val second = library.importFromFile(source.absolutePath).getOrThrow()

        assertEquals("原歌曲", first.title)
        assertNotEquals(first.id, second.id)
        assertNotEquals(first.fileName, second.fileName)
        assertEquals(source.length(), library.fileFor(first).length())
        assertTrue(source.readBytes().contentEquals(library.fileFor(first).readBytes()))
        assertTrue(File(directory, "library.json").isFile)

        val restored = MusicLibrary(directory)
        assertEquals(listOf(first, second), restored.tracks.value)

        restored.delete(first.id).getOrThrow()
        assertTrue(source.isFile)
        assertFalse(library.fileFor(first).exists())
        assertEquals(listOf(second), MusicLibrary(directory).tracks.value)
    }

    @Test
    fun failedImport_cleansPartialFileAndKeepsExistingMetadata() {
        val directory = File(temporaryFolder.root, "files/music")
        val library = MusicLibrary(directory)
        val existing = library.import("existing.mp3") {
            ByteArrayInputStream(ByteArray(4096) { 7 })
        }.getOrThrow()

        val failingInput = object : InputStream() {
            private var emitted = 0
            override fun read(): Int {
                if (emitted++ >= 128) throw IOException("simulated copy failure")
                return 3
            }
        }
        val result = library.import("broken.mp3") { failingInput }

        assertTrue(result.isFailure)
        assertEquals(listOf(existing), library.tracks.value)
        assertFalse(directory.listFiles().orEmpty().any {
            it.name.startsWith(".import_") || it.extension == "part" || it.extension == "tmp"
        })
        assertEquals(listOf(existing), MusicLibrary(directory).tracks.value)
    }

    @Test
    fun reload_reconcilesMissingCopiesAndRejectsNonMp3() {
        val directory = File(temporaryFolder.root, "files/music")
        val library = MusicLibrary(directory)
        val first = library.import("first.mp3") { ByteArrayInputStream(byteArrayOf(1, 2, 3)) }.getOrThrow()
        val second = library.import("second.mp3") { ByteArrayInputStream(byteArrayOf(4, 5, 6)) }.getOrThrow()

        assertTrue(library.fileFor(first).delete())
        assertTrue(library.import("notes.txt") { ByteArrayInputStream(byteArrayOf(1)) }.isFailure)

        val reconciled = MusicLibrary(directory)
        assertEquals(listOf(second), reconciled.tracks.value)
        assertEquals(listOf(second), MusicLibrary(directory).tracks.value)
    }
}

class MusicQueueTest {
    @Test
    fun adjacentTrack_wrapsInBothDirections() {
        val ids = listOf("a", "b", "c")
        assertEquals(1, MusicQueue.adjacentIndex(ids, "a", forward = true))
        assertEquals(0, MusicQueue.adjacentIndex(ids, "c", forward = true))
        assertEquals(2, MusicQueue.adjacentIndex(ids, "a", forward = false))
        assertEquals(0, MusicQueue.adjacentIndex(ids, null, forward = true))
        assertEquals(2, MusicQueue.adjacentIndex(ids, null, forward = false))
        assertEquals(null, MusicQueue.adjacentIndex(emptyList(), null, forward = true))
    }

    @Test
    fun deletionSelection_usesNextItemThenWrapsAndStopsWhenEmpty() {
        assertEquals(1, MusicQueue.indexAfterRemoval(previousIndex = 1, newSize = 3))
        assertEquals(0, MusicQueue.indexAfterRemoval(previousIndex = 2, newSize = 2))
        assertEquals(null, MusicQueue.indexAfterRemoval(previousIndex = 0, newSize = 0))
    }
}

class MusicPresentationTest {
    private val tracks = listOf(
        MusicTrack("alpha", "Night Drive", "Alpha_UUID.mp3", 1024L, 1L),
        MusicTrack("beta", "夜航星", "Beta_UUID.mp3", 2048L, 2L),
        MusicTrack("gamma", "Midnight Rain", "Gamma_UUID.mp3", 4096L, 3L)
    )

    @Test
    fun filter_blankQueryKeepsOriginalListAndOrder() {
        assertSame(tracks, filterMusicTracks(tracks, ""))
        assertSame(tracks, filterMusicTracks(tracks, "   "))
        assertEquals(listOf("alpha", "beta", "gamma"), filterMusicTracks(tracks, ".mp3").map { it.id })
    }

    @Test
    fun filter_matchesTitleIgnoringCase() {
        assertEquals(listOf("alpha", "gamma"), filterMusicTracks(tracks, "night").map { it.id })
        assertEquals(listOf("alpha"), filterMusicTracks(tracks, "NIGHT DRIVE").map { it.id })
    }

    @Test
    fun filter_matchesChineseTitle() {
        assertEquals(listOf("beta"), filterMusicTracks(tracks, "夜航").map { it.id })
    }

    @Test
    fun filter_matchesInternalFileNameIgnoringCase() {
        assertEquals(listOf("beta"), filterMusicTracks(tracks, "beta_uuid").map { it.id })
        assertEquals(listOf("gamma"), filterMusicTracks(tracks, "GAMMA_UUID.MP3").map { it.id })
    }

    @Test
    fun filter_returnsEmptyForUnknownQuery() {
        assertTrue(filterMusicTracks(tracks, "不存在的歌曲").isEmpty())
    }

    @Test
    fun musicTime_formatsNegativeDurationsAndHourBoundaries() {
        assertEquals("0:00", formatMusicTime(-1L))
        assertEquals("0:00", formatMusicTime(0L))
        assertEquals("0:00", formatMusicTime(999L))
        assertEquals("0:01", formatMusicTime(1000L))
        assertEquals("0:59", formatMusicTime(59_999L))
        assertEquals("1:00", formatMusicTime(60_000L))
        assertEquals("59:59", formatMusicTime(3_599_999L))
        assertEquals("1:00:00", formatMusicTime(3_600_000L))
        assertEquals("1:01:01", formatMusicTime(3_661_000L))
    }
}
