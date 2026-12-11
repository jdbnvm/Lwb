package com.frpgo.app

import android.app.Activity
import android.app.job.JobInfo
import android.app.job.JobScheduler
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.PowerManager
import android.provider.Settings
import android.net.wifi.WifiManager

/**
 * 后台保活相关：忽略电池优化、通知权限、厂商自启页、唤醒锁、守护任务。
 */
object KeepAlive {
    private const val JOB_ID = 4711

    fun isIgnoringBattery(ctx: Context): Boolean = try {
        val pm = ctx.getSystemService(PowerManager::class.java)
        pm.isIgnoringBatteryOptimizations(ctx.packageName)
    } catch (e: Exception) {
        false
    }

    fun hasNotifPermission(ctx: Context): Boolean = try {
        ctx.checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS) ==
            android.content.pm.PackageManager.PERMISSION_GRANTED
    } catch (e: Exception) {
        true // 低于 Android 13 没有这个权限，视为已允许
    }

    /** 弹系统对话框：把本应用加入电池优化白名单 */
    fun requestIgnoreBattery(ctx: Context) {
        try {
            val i = Intent(
                Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                Uri.parse("package:${ctx.packageName}")
            )
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            ctx.startActivity(i)
        } catch (e: Exception) {
            try {
                ctx.startActivity(
                    Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                )
            } catch (_: Exception) {
            }
        }
    }

    /** 打开应用信息页（小米/华为/OPPO 等的「自启动」「后台运行」开关都在这里） */
    fun openAppDetails(ctx: Context) {
        try {
            ctx.startActivity(
                Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${ctx.packageName}"))
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
        } catch (_: Exception) {
        }
    }

    fun openNotifSettings(ctx: Context) {
        try {
            ctx.startActivity(
                Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                    .putExtra(Settings.EXTRA_APP_PACKAGE, ctx.packageName)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
        } catch (_: Exception) {
            openAppDetails(ctx)
        }
    }

    fun requestNotif(activity: Activity) {
        if (android.os.Build.VERSION.SDK_INT >= 33 && !hasNotifPermission(activity)) {
            activity.requestPermissions(arrayOf(android.Manifest.permission.POST_NOTIFICATIONS), 1)
        }
    }

    /** 15 分钟一次的守护任务：进程被杀后把隧道拉回来 */
    fun scheduleGuard(ctx: Context) {
        try {
            val js = ctx.getSystemService(JobScheduler::class.java) ?: return
            if (js.getPendingJob(JOB_ID) != null) return
            val job = JobInfo.Builder(JOB_ID, ComponentName(ctx, GuardJob::class.java))
                .setPeriodic(15 * 60 * 1000L)
                .setPersisted(true)
                .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY)
                .build()
            js.schedule(job)
        } catch (_: Exception) {
        }
    }
}

/** CPU / WiFi 唤醒锁：熄屏时不让系统把网络和 CPU 挂起（按引用计数，两条隧道并存也不冲突） */
object Locks {
    private var wake: PowerManager.WakeLock? = null
    private var wifi: WifiManager.WifiLock? = null
    private var refs = 0

    @Synchronized
    fun acquire(ctx: Context) {
        refs++
        if (refs > 1) return
        try {
            val pm = ctx.getSystemService(PowerManager::class.java)
            val w = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "LiangWenbo:tunnel")
                .apply { setReferenceCounted(false) }
            wake = w
            if (!w.isHeld) w.acquire(12 * 60 * 60 * 1000L)
        } catch (_: Exception) {
        }
        try {
            val wm = ctx.applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager
            val l = wm.createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "LiangWenbo:wifi")
                .apply { setReferenceCounted(false) }
            wifi = l
            if (!l.isHeld) l.acquire()
        } catch (_: Exception) {
        }
    }

    @Synchronized
    fun release() {
        refs = (refs - 1).coerceAtLeast(0)
        if (refs > 0) return
        try {
            wake?.takeIf { it.isHeld }?.release()
        } catch (_: Exception) {
        }
        try {
            wifi?.takeIf { it.isHeld }?.release()
        } catch (_: Exception) {
        }
        wake = null
        wifi = null
    }
}
