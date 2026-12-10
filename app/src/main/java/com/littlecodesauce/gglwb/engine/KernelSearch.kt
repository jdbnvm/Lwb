package com.littlecodesauce.gglwb.engine

import android.content.Context
import android.os.Build
import com.littlecodesauce.gglwb.data.AppLog
import com.littlecodesauce.gglwb.model.ValueType

/**
 * GGLwbMem 内核搜索桥：
 * - uid=0 守护进程通过 /dev/gglwb_mem ioctl 读取目标内存并扫描；
 * - 驱动不存在时保持可用性为 false，自动回退 Root 无驱动后端。
 */
object KernelSearch {

    data class Info(
        val version: String,
        val features: Long,
        val lockless: Boolean,
        val pageSize: Int
    )

    data class Outcome(val total: Long, val matches: List<LongArray>)

    @Volatile
    var info: Info? = null
        private set

    @Volatile
    var lastError: String = ""

    val isAvailable: Boolean
        get() = info != null

    fun probe(context: Context?): Info? {
        val arm64 = Build.SUPPORTED_ABIS.any { it.contains("arm64") || it.contains("aarch64") }
        if (!arm64) {
            info = null
            lastError = "内核搜索仅支持 ARM64 真机"
            return null
        }
        val k = RootMemDaemon.driverProbe(context)
        if (k == null) {
            info = null
            val detail = RootMemDaemon.lastStartError
            lastError = if (detail.isBlank() || detail.contains("ERR -2") ||
                detail.contains("ERR -13") || detail.contains("ERR -95")
            ) {
                "未检测到 GGLwbMem 内核驱动，保持 Root 无驱动搜索"
            } else {
                detail.take(140)
            }
            AppLog.w("KernelSearch", "GGLwbMem probe failed: $lastError")
            return null
        }
        val found = Info(k.version, k.features, k.lockless, k.pageSize)
        info = found
        lastError = ""
        AppLog.i(
            "KernelSearch",
            "GGLwbMem ready v${k.version} features=0x${java.lang.Long.toHexString(k.features)} " +
                "lockless=${k.lockless} page=${k.pageSize}"
        )
        return found
    }

    fun invalidate() {
        info = null
    }

    /** nativeDt 为 NativeMemBridge.DT_*；op: 1=EXACT 2=RANGE 4=NEQ 5=NOT_RANGE */
    fun scan(
        pid: Int,
        nativeDt: Int,
        op: Int,
        aligned: Boolean,
        value: Long,
        minValue: Long,
        maxValue: Long,
        ranges: List<Pair<Long, Long>>,
        maxMatches: Int
    ): Outcome? {
        if (info == null) return null
        val driverType = driverTypeOf(nativeDt) ?: return null
        val align = if (aligned) valueSizeOf(nativeDt) else 0
        val res = RootMemDaemon.driverScan(
            pid = pid,
            driverType = driverType,
            op = op,
            align = align,
            value = value,
            minValue = minValue,
            maxValue = maxValue,
            ranges = ranges,
            maxMatches = maxMatches
        ) ?: return null
        return Outcome(res.total, res.matches)
    }

    private fun driverTypeOf(nativeDt: Int): Int? = when (nativeDt) {
        NativeMemBridge.DT_INT8 -> 1   // I8
        NativeMemBridge.DT_INT16 -> 3  // I16
        NativeMemBridge.DT_INT32 -> 5  // I32
        NativeMemBridge.DT_INT64 -> 7  // I64
        NativeMemBridge.DT_FLOAT -> 9  // F32
        NativeMemBridge.DT_DOUBLE -> 10 // F64
        else -> null
    }

    private fun valueSizeOf(nativeDt: Int): Int = when (nativeDt) {
        NativeMemBridge.DT_INT8 -> 1
        NativeMemBridge.DT_INT16 -> 2
        NativeMemBridge.DT_INT32, NativeMemBridge.DT_FLOAT -> 4
        NativeMemBridge.DT_INT64, NativeMemBridge.DT_DOUBLE -> 8
        else -> 0
    }

    @Suppress("unused")
    private fun isScalarType(type: Int): Boolean {
        val t = type and 0x7F
        return t == ValueType.BYTE || t == ValueType.WORD || t == ValueType.DWORD ||
            t == ValueType.QWORD || t == ValueType.FLOAT || t == ValueType.DOUBLE
    }
}
