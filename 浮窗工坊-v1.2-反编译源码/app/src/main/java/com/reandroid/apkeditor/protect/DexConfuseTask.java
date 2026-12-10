package com.reandroid.apkeditor.protect;

import com.reandroid.apk.APKLogger;
import com.reandroid.dex.model.DexClass;
import com.reandroid.dex.model.DexMethod;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class DexConfuseTask implements APKLogger {
    private String logTag;
    private APKLogger logger;
    private long mTotalCount;

    public abstract boolean apply(DexMethod dexMethod);

    public abstract int confuseLevel();

    public DexConfuseTask(String str) {
        this.logTag = str;
    }

    public DexConfuseTask() {
        this.logTag = getClass().getSimpleName() + ": ";
    }

    public boolean isEnabled(int i) {
        return i >= confuseLevel();
    }

    public boolean apply(DexClass dexClass) {
        dexClass.edit();
        Iterator<DexMethod> declaredMethods = dexClass.declaredMethods();
        boolean z = false;
        while (declaredMethods.hasNext()) {
            if (apply(declaredMethods.next())) {
                addCount();
                z = true;
            }
        }
        return z;
    }

    public long getTotalCount() {
        return this.mTotalCount;
    }

    public void setTotalCount(long j) {
        this.mTotalCount = j;
    }

    public void addCount() {
        setTotalCount(getTotalCount() + 1);
    }

    public void logSummary() {
        logMessage("total = " + getTotalCount());
    }

    public void setLogTag(String str) {
        this.logTag = str;
    }

    public DexConfuseTask setLogger(APKLogger aPKLogger) {
        this.logger = aPKLogger;
        return this;
    }

    @Override // com.reandroid.apk.APKLogger
    public void logMessage(String str) {
        APKLogger aPKLogger = this.logger;
        if (aPKLogger != null) {
            aPKLogger.logMessage(this.logTag + str);
        }
    }

    @Override // com.reandroid.apk.APKLogger
    public void logError(String str, Throwable th) {
        APKLogger aPKLogger = this.logger;
        if (aPKLogger != null) {
            aPKLogger.logError(this.logTag + str, th);
        }
    }

    @Override // com.reandroid.apk.APKLogger
    public void logVerbose(String str) {
        APKLogger aPKLogger = this.logger;
        if (aPKLogger != null) {
            aPKLogger.logVerbose(str);
        }
    }
}
