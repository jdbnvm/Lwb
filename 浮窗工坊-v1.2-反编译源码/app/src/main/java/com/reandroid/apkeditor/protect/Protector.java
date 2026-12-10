package com.reandroid.apkeditor.protect;

import com.reandroid.apk.ApkModule;
import com.reandroid.apkeditor.CommandExecutor;
import com.reandroid.apkeditor.Util;
import java.io.File;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Protector extends CommandExecutor<ProtectorOptions> {
    private ApkModule mApkModule;

    public Protector(ProtectorOptions protectorOptions) {
        super(protectorOptions, "[PROTECT] ");
    }

    public ApkModule getApkModule() {
        return this.mApkModule;
    }

    public void setApkModule(ApkModule apkModule) {
        this.mApkModule = apkModule;
    }

    @Override // com.reandroid.apkeditor.CommandExecutor
    public ProtectorOptions getOptions() {
        return (ProtectorOptions) super.getOptions();
    }

    @Override // com.reandroid.apkeditor.CommandExecutor
    public void runCommand() throws IOException {
        ProtectorOptions options = getOptions();
        delete(options.outputFile);
        ApkModule loadApkFile = ApkModule.loadApkFile(this, options.inputFile, new File[0]);
        loadApkFile.setLoadDefaultFramework(false);
        String isProtected = Util.isProtected(loadApkFile);
        if (isProtected != null) {
            logMessage(options.inputFile.getAbsolutePath());
            logMessage(isProtected);
            return;
        }
        setApkModule(loadApkFile);
        new ManifestConfuser(this).confuse();
        new DirectoryConfuser(this).confuse();
        new FileNameConfuser(this).confuse();
        new TableConfuser(this).confuse();
        new DexConfuser(this).confuse();
        loadApkFile.getTableBlock().refresh();
        logMessage("Writing apk ...");
        if (options.confuse_zip) {
            logMessage("Confusing zip structure ...");
            new ProtectedFileWriter(loadApkFile, options.outputFile).write();
        } else {
            loadApkFile.writeApk(options.outputFile);
        }
        loadApkFile.close();
        logMessage("Saved to: " + options.outputFile);
    }
}
