package com.frpgo.app

import android.app.job.JobParameters
import android.app.job.JobService

/** 守护任务：系统按 15 分钟周期唤醒，发现隧道没在跑就重新拉起 */
class GuardJob : JobService() {
    override fun onStartJob(params: JobParameters?): Boolean {
        try {
            if (Store.frpWanted(this) && FrpEngine.state != EngState.RUNNING) {
                FrpService.start(this)
            }
            if (Store.cfWanted(this) && !CfEngine.running) {
                CfService.start(this)
            }
        } catch (_: Exception) {
            // Android 12+ 后台启动前台服务可能被拒，忽略即可
        }
        jobFinished(params, false)
        return false
    }

    override fun onStopJob(params: JobParameters?): Boolean = true
}
