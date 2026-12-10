package com.reandroid.apkeditor.refactor;

import com.reandroid.apk.APKLogger;
import com.reandroid.apk.ApkModule;
import com.reandroid.apk.ResFile;
import com.reandroid.arsc.chunk.PackageBlock;
import com.reandroid.identifiers.PackageIdentifier;
import com.reandroid.identifiers.TableIdentifier;
import com.reandroid.identifiers.TypeIdentifier;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class AutoRefactor {
    private APKLogger apkLogger;
    private final ApkModule mApkModule;

    public AutoRefactor(ApkModule apkModule) {
        this.mApkModule = apkModule;
        this.apkLogger = apkModule.getApkLogger();
    }

    public void refactor() throws IOException {
        refactorResourceNames();
        refactorFilePaths();
    }

    public int refactorFilePaths() {
        logMessage("Validating file paths ...");
        int i = 0;
        for (ResFile resFile : this.mApkModule.listResFiles()) {
            String buildPath = resFile.buildPath(PackageBlock.RES_DIRECTORY_NAME);
            if (!buildPath.equals(resFile.getFilePath())) {
                resFile.setFilePath(buildPath);
                i++;
            }
        }
        return i;
    }

    private void refactorResourceNames() {
        logMessage("Validating resource names ...");
        TableIdentifier tableIdentifier = new TableIdentifier();
        tableIdentifier.load(this.mApkModule.getTableBlock());
        String validateSpecNames = tableIdentifier.validateSpecNames();
        if (validateSpecNames == null) {
            logMessage("All resource names are valid");
            return;
        }
        Iterator<PackageIdentifier> it = tableIdentifier.getPackages().iterator();
        while (it.hasNext()) {
            Iterator<TypeIdentifier> it2 = it.next().list().iterator();
            while (it2.hasNext()) {
                new EntryRefactor(it2.next()).refactorAll();
            }
        }
        logMessage(validateSpecNames);
    }

    public void setApkLogger(APKLogger aPKLogger) {
        this.apkLogger = aPKLogger;
    }

    void logMessage(String str) {
        APKLogger aPKLogger = this.apkLogger;
        if (aPKLogger != null) {
            aPKLogger.logMessage(str);
        }
    }

    void logError(String str, Throwable th) {
        APKLogger aPKLogger = this.apkLogger;
        if (aPKLogger != null) {
            if (str == null && th == null) {
                return;
            }
            aPKLogger.logError(str, th);
        }
    }

    void logVerbose(String str) {
        APKLogger aPKLogger = this.apkLogger;
        if (aPKLogger != null) {
            aPKLogger.logVerbose(str);
        }
    }
}
