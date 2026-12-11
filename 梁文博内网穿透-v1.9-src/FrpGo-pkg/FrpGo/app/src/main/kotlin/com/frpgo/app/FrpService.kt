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
import android.os.SystemClock

/**
 * 前台服务：让 frpc 内核在 App 退到后台后继续运行。
 */
class FrpService : Service() {

    companion object {
        const val ACTION_START = "com.frpgo.app.action.START"
        const val ACTION_STOP = "com.frpgo.app.action.STOP"
        const val CHANNEL_ID = "frpgo_tunnel"
        const val NOTIF_ID = 1001

        fun start(ctx: Context) {
            val i = Intent(ctx, FrpService::class.java).setAction(ACTION_START)
            ctx.startForegroundService(i)
        }

        fun stop(ctx: Context) {
            val i = Intent(ctx, FrpService::class.java).setAction(ACTION_STOP)
            try {
                ctx.startService(i)
            } catch (_: Exception) {
                // 服务已不在，直接停内核
                FrpEngine.stop()
            }
        }
    }

    private var ticker: Thread? = null
    private var restartAttempts = 0
    private var nextRestartAt = 0L

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        val nm = getSystemService(NotificationManager::class.java)
        if (nm.getNotificationChannel(CHANNEL_ID) == null) {
            val ch = NotificationChannel(CHANNEL_ID, "隧道状态", NotificationManager.IMPORTANCE_LOW)
            ch.setShowBadge(false)
            nm.createNotificationChannel(ch)
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            FrpEngine.stop()
            Store.setFrpWanted(this, false)
            Locks.release()
            stopTicker()
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }

        Locks.acquire(this)
        KeepAlive.scheduleGuard(this)
        // 先把通知挂上去，避免 startForegroundService 5 秒超时
        startFgs(NOTIF_ID, buildNotification(), FGS_TYPE)

        if (FrpEngine.isRunning()) {
            startTicker()
            return START_STICKY
        }

        val custom = Store.customMode(this)
        val server = Store.server(this)
        if (!custom && server.addr.isBlank()) {
            showIdleNotification("未配置服务器", "打开 梁文博内网穿透 填写服务器地址")
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }

        val err = FrpEngine.start(this, server, Store.proxies(this), custom, Store.customToml(this))
        if (err != null) {
            showIdleNotification("启动失败", err.take(60))
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }

        startTicker()
        return START_STICKY
    }

    override fun onDestroy() {
        stopTicker()
        Locks.release()
        super.onDestroy()
    }

    private val FGS_TYPE: Int =
        if (Build.VERSION.SDK_INT >= 29) ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC else 0

    private fun startFgs(id: Int, n: Notification, type: Int) {
        if (Build.VERSION.SDK_INT >= 29 && type != 0) {
            startForeground(id, n, type)
        } else {
            startForeground(id, n)
        }
    }

    private fun statusText(): String = when (FrpEngine.state) {
        EngState.RUNNING ->
            if (FrpEngine.starting) "正在连接服务器…"
            else "运行中 · 已连 ${FrpEngine.connected} 条隧道"
        EngState.ERROR -> if (nextRestartAt > 0) {
            "连接中断 · ${((nextRestartAt - SystemClock.elapsedRealtime()).coerceAtLeast(0) / 1000) + 1} 秒后自动重连"
        } else {
            "出错：${FrpEngine.lastError.take(40).ifEmpty { "内核异常退出" }}"
        }
        EngState.STOPPED -> "已停止"
    }

    private fun buildNotification(): Notification {
        val open = PendingIntent.getActivity(
            this, 0, Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val stop = PendingIntent.getService(
            this, 1, Intent(this, FrpService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        val action = Notification.Action.Builder(
            Icon.createWithResource(this, android.R.drawable.ic_media_pause),
            "停止",
            stop
        ).build()
        return Notification.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.stat_notify_sync)
            .setContentTitle("梁文博内网穿透 · ${FrpEngine.label.ifEmpty { "未启动" }}")
            .setContentText(statusText())
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(open)
            .addAction(action)
            .build()
    }

    private fun showIdleNotification(title: String, text: String) {
        val nm = getSystemService(NotificationManager::class.java)
        val n = Notification.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.stat_notify_error)
            .setContentTitle(title)
            .setContentText(text)
            .setAutoCancel(true)
            .build()
        nm.notify(NOTIF_ID + 1, n)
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
                val alive = refresh()
                if (!alive) {
                    stopForeground(STOP_FOREGROUND_REMOVE)
                    stopSelf()
                    break
                }
            }
        }.apply { isDaemon = true; start() }
    }

    /** 刷新通知；内核已停止时返回 false */
    private fun refresh(): Boolean {
        if (FrpEngine.state == EngState.STOPPED && !FrpEngine.starting) return false
        restartIfNeeded()
        return try {
            getSystemService(NotificationManager::class.java).notify(NOTIF_ID, buildNotification())
            true
        } catch (e: Exception) {
            false
        }
    }

    private fun restartIfNeeded() {
        if (FrpEngine.state == EngState.RUNNING &&
            System.currentTimeMillis() - FrpEngine.startedAt > 60_000
        ) {
            restartAttempts = 0
            nextRestartAt = 0
        }
        if (FrpEngine.state != EngState.ERROR || !Store.frpWanted(this)) {
            nextRestartAt = 0
            return
        }
        val now = SystemClock.elapsedRealtime()
        if (nextRestartAt == 0L) {
            val delay = minOf(3_000L * (1L shl minOf(restartAttempts, 4)), 60_000L)
            restartAttempts++
            nextRestartAt = now + delay
            return
        }
        if (now < nextRestartAt) return
        nextRestartAt = 0
        val custom = Store.customMode(this)
        FrpEngine.start(
            this,
            Store.server(this),
            Store.proxies(this),
            custom,
            Store.customToml(this),
            keepLogs = true,
        )
    }

    private fun stopTicker() {
        ticker?.interrupt()
        ticker = null
    }
}
