package com.frpgo.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.provider.Settings

/** 开机 / 应用更新后，把之前开着的隧道自动拉起来 */
class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context?, intent: Intent?) {
        val ctx = context ?: return
        val action = intent?.action ?: return
        if (action != Intent.ACTION_BOOT_COMPLETED &&
            action != "android.intent.action.QUICKBOOT_POWERON" &&
            action != Intent.ACTION_MY_PACKAGE_REPLACED
        ) {
            return
        }
        try {
            if (Store.frpWanted(ctx)) FrpService.start(ctx)
            if (Store.cfWanted(ctx)) CfService.start(ctx)
            if (Store.overlayOn(ctx) && Settings.canDrawOverlays(ctx)) OverlayService.start(ctx)
            KeepAlive.scheduleGuard(ctx)
        } catch (_: Exception) {
        }
    }
}
