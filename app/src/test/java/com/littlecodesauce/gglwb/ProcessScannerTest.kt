package com.littlecodesauce.gglwb

import com.littlecodesauce.gglwb.data.ProcessScanner
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class ProcessScannerTest {

    @Test
    fun rootPsParser_headerIsOptionalAndArgumentsAreExcluded() {
        val firstRow = "u0_a123 4321 1200 234567 com.example.game:remote --claimer"
        val secondRow = "u10_a245 5432 1 345678\tcom.example.second\t--arg"

        val withoutHeader = listOf(firstRow).mapNotNull(ProcessScanner::parseRootPsLine)
        assertEquals(1, withoutHeader.size)
        assertEquals(4321, withoutHeader[0].pid)
        assertEquals(10123, withoutHeader[0].uid)
        assertEquals(1200, withoutHeader[0].ppid)
        assertEquals(234567L, withoutHeader[0].rssKb)
        assertEquals("com.example.game:remote", withoutHeader[0].command)

        val withHeader = listOf("UID PID PPID RSS ARGS", firstRow, secondRow)
            .mapNotNull(ProcessScanner::parseRootPsLine)
        assertEquals(listOf(4321, 5432), withHeader.map { it.pid })
        assertEquals(1010245, withHeader[1].uid)
        assertEquals("com.example.second", withHeader[1].command)
        assertNull(ProcessScanner.parseRootPsLine("u0_a1 123 1 100"))
    }

    @Test
    fun androidUidParser_supportsUsersAndRejectsMalformedTokens() {
        assertEquals(10245, ProcessScanner.parseAndroidUid("10245"))
        assertEquals(0, ProcessScanner.parseAndroidUid("root"))
        assertEquals(1000, ProcessScanner.parseAndroidUid("system"))
        assertEquals(2000, ProcessScanner.parseAndroidUid("shell"))
        assertEquals(10245, ProcessScanner.parseAndroidUid("u0_a245"))
        assertEquals(1010245, ProcessScanner.parseAndroidUid("u10_a245"))
        assertEquals(99012, ProcessScanner.parseAndroidUid("u0_i12"))
        assertEquals(1001000, ProcessScanner.parseAndroidUid("u10_s1000"))

        assertEquals(-1, ProcessScanner.parseAndroidUid("uX_a1"))
        assertEquals(-1, ProcessScanner.parseAndroidUid("u-1_a1"))
        assertEquals(-1, ProcessScanner.parseAndroidUid("u0_a-1"))
        assertEquals(-1, ProcessScanner.parseAndroidUid("u0_x1"))
        assertEquals(-1, ProcessScanner.parseAndroidUid("unknown"))
    }

    @Test
    fun commRecovery_requiresUniqueGlobalPackageMatch() {
        val truncated = "com.example.gam"
        assertEquals(15, truncated.length)
        assertEquals(
            "com.example.game",
            ProcessScanner.recoverProcessNameFromComm(
                commName = truncated,
                sameUidPackages = emptyList(),
                installedPackages = listOf("com.example.game", "com.other.app"),
                selfPackageName = "com.self.app"
            )
        )
        assertEquals(
            truncated,
            ProcessScanner.recoverProcessNameFromComm(
                commName = truncated,
                sameUidPackages = emptyList(),
                installedPackages = listOf("com.example.game.one", "com.example.game.two"),
                selfPackageName = "com.self.app"
            )
        )
        assertEquals(
            "com.example.game",
            ProcessScanner.recoverProcessNameFromComm(
                commName = "example.game",
                sameUidPackages = listOf("com.example.game"),
                installedPackages = emptyList(),
                selfPackageName = "com.self.app"
            )
        )
    }

    @Test
    fun virtualHostPackages_useWholeSegmentsAndKnownCompositeNames() {
        val virtualHosts = listOf(
            "io.virtualapp",
            "com.lbe.parallel",
            "com.ludashi.dualspace",
            "com.excelliance.multiaccounts",
            "com.applisto.appcloner",
            "com.dkplugin.guest",
            "com.gbox.android",
            "com.oasisfeng.island",
            "net.typeblog.shelter",
            "top.niunaijun.blackboxa32"
        )
        virtualHosts.forEach {
            assertTrue(it, ProcessScanner.isVirtualHostPackage(it))
        }
        assertTrue(ProcessScanner.isVirtualHostPackage("IO.VIRTUALAPP"))

        val ordinaryApps = listOf(
            "com.example.metadata",
            "com.example.islandgame",
            "com.example.sheltered",
            "com.example.gboxx",
            "com.example.parallelism",
            "com.example.clonezone",
            "com.example.dualism"
        )
        ordinaryApps.forEach {
            assertFalse(it, ProcessScanner.isVirtualHostPackage(it))
        }
    }

    @Test
    fun systemClassification_doesNotHideVirtualGuestByPackagePrefix() {
        assertTrue(
            ProcessScanner.shouldClassifyAsSystem(
                ownerOrUidIsSystem = false,
                isVirtual = false,
                resolvedPkg = "com.android.settings",
                basePkg = "com.android.settings"
            )
        )
        assertFalse(
            ProcessScanner.shouldClassifyAsSystem(
                ownerOrUidIsSystem = false,
                isVirtual = true,
                resolvedPkg = "com.android.settings",
                basePkg = "com.android.settings"
            )
        )
        assertTrue(
            ProcessScanner.shouldClassifyAsSystem(
                ownerOrUidIsSystem = true,
                isVirtual = true,
                resolvedPkg = "com.example.app",
                basePkg = "com.example.app"
            )
        )
        assertFalse(
            ProcessScanner.shouldClassifyAsSystem(
                ownerOrUidIsSystem = false,
                isVirtual = false,
                resolvedPkg = "com.example.app",
                basePkg = "com.example.app"
            )
        )
    }

    @Test
    fun mapsApkParser_usesLastExtensionAndRemovesDeletedSuffix() {
        assertEquals(
            "/data/app/com.example.game/base.apk",
            ProcessScanner.parseApkPathFromMapsLine(
                "7f100000-7f200000 r--p 00000000 fd:00 1234 /data/app/com.example.game/base.apk"
            )
        )
        assertEquals(
            "/data/user/0/host/virtual/com.example.apk/base.apk",
            ProcessScanner.parseApkPathFromMapsLine(
                "7f100000-7f200000 r--p 00000000 fd:00 1234 /data/user/0/host/virtual/com.example.apk/base.apk (deleted)"
            )
        )
        assertEquals(
            "/data/app/My Game/Example.APK",
            ProcessScanner.parseApkPathFromMapsLine(
                "7f100000-7f200000 r--p 00000000 fd:00 1234 /data/app/My Game/Example.APK"
            )
        )
        assertNull(ProcessScanner.parseApkPathFromMapsLine("7f100000-7f200000 r--p 00000000 fd:00 1234 /data/app/base.odex"))
        assertNull(ProcessScanner.parseApkPathFromMapsLine("anonymous base.apk"))
    }
}
