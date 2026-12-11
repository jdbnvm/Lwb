package com.frpgo.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.drawable.Icon
import android.os.Build
import android.os.IBinder

/** Cloudflare 快速隧道的前台服务 */
class CfService : Service() {

    companion object {
        const val ACTION_START = "com.frpgo.app.cf.START"
        const val ACTION_STOP = "com.frpgo.app.cf.STOP"
        const val CHANNEL_ID = "frpgo_cf"
        const val NOTIF_ID = 1002

        fun start(ctx: Context) {
            ctx.startForegroundService(Intent(ctx, CfService::class.java).setAction(ACTION_START))
        }

        fun stop(ctx: Context) {
            try {
                ctx.startService(Intent(ctx, CfService::class.java).setAction(ACTION_STOP))
            } catch (_: Exception) {
                CfEngine.stop()
            }
        }
    }

    private var ticker: Thread? = null

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        val nm = getSystemService(NotificationManager::class.java)
        if (nm.getNotificationChannel(CHANNEL_ID) == null) {
            val ch = NotificationChannel(CHANNEL_ID, "快速隧道", NotificationManager.IMPORTANCE_LOW)
            ch.setShowBadge(false)
            nm.createNotificationChannel(ch)
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            CfEngine.stop()
            Store.setCfWanted(this, false)
            Locks.release()
            stopTicker()
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }

        Locks.acquire(this)
        KeepAlive.scheduleGuard(this)
        startFgs()

        if (!CfEngine.running) {
            val target = Store.cfTarget(this)
            if (target.isBlank()) {
                idleNotify("未设置地址", "打开 梁文博内网穿透 填写要暴露的本地地址")
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
                return START_NOT_STICKY
            }
            val err = CfEngine.start(this, target)
            if (err != null) {
                idleNotify("启动失败", err.take(60))
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
                return START_NOT_STICKY
            }
        }

        startTicker()
        return START_STICKY
    }

    override fun onDestroy() {
        stopTicker()
        Locks.release()
        super.onDestroy()
    }

    private fun startFgs() {
        val n = buildNotification()
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(NOTIF_ID, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC)
        } else {
            startForeground(NOTIF_ID, n)
        }
    }

    private fun statusText(): String = when (CfEngine.state) {
        CfState.ONLINE -> CfEngine.url
        CfState.STARTING -> CfEngine.message.ifEmpty { "正在向 Cloudflare 申请地址…" }
        CfState.ERROR -> "出错：${CfEngine.message.take(40)}"
        CfState.STOPPED -> "已停止"
    }

    private fun buildNotification(): Notification {
        val open = PendingIntent.getActivity(
            this, 0, Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val stop = PendingIntent.getService(
            this, 1, Intent(this, CfService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        return Notification.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.stat_notify_sync)
            .setContentTitle("梁文博内网穿透 · 快速隧道")
            .setContentText(statusText())
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(open)
            .addAction(
                Notification.Action.Builder(
                    Icon.createWithResource(this, android.R.drawable.ic_media_pause),
                    "停止",
                    stop
                ).build()
            )
            .build()
    }

    private fun idleNotify(title: String, text: String) {
        val nm = getSystemService(NotificationManager::class.java)
        nm.notify(
            NOTIF_ID + 1,
            Notification.Builder(this, CHANNEL_ID)
                .setSmallIcon(android.R.drawable.stat_notify_error)
                .setContentTitle(title)
                .setContentText(text)
                .setAutoCancel(true)
                .build()
        )
    }

    private fun startTicker() {
        if (ticker != null) return
        ticker = Thread {
            while (!Thread.currentThread().isInterrupted) {
                try {
                    Thread.sleep(2000)
                } catch (e: InterruptedException) {
                    break
                }
                if (!refresh()) {
                    stopForeground(STOP_FOREGROUND_REMOVE)
                    stopSelf()
                    break
                }
            }
        }.apply { isDaemon = true; start() }
    }

    private fun refresh(): Boolean {
        if (CfEngine.state == CfState.STOPPED) return false
        return try {
            getSystemService(NotificationManager::class.java).notify(NOTIF_ID, buildNotification())
            true
        } catch (e: Exception) {
            false
        }
    }

    private fun stopTicker() {
        ticker?.interrupt()
        ticker = null
    }
}
