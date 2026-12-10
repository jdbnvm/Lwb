package com.reandroid.apkeditor.refactor;

import com.reandroid.apk.ApkModule;
import com.reandroid.apkeditor.CommandExecutor;
import com.reandroid.apkeditor.Util;
import com.reandroid.arsc.chunk.TableBlock;
import java.io.File;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Refactor extends CommandExecutor<RefactorOptions> {
    public Refactor(RefactorOptions refactorOptions) {
        super(refactorOptions, "[REFACTOR] ");
    }

    @Override // com.reandroid.apkeditor.CommandExecutor
    public void runCommand() throws IOException {
        RefactorOptions options = getOptions();
        delete(options.outputFile);
        logMessage("Loading apk: " + options.inputFile);
        ApkModule loadApkFile = ApkModule.loadApkFile(this, options.inputFile, new File[0]);
        if (!loadApkFile.hasTableBlock()) {
            throw new IOException("Don't have " + TableBlock.FILE_NAME);
        }
        String isProtected = Util.isProtected(loadApkFile);
        if (isProtected != null) {
            logMessage(options.inputFile.getAbsolutePath());
            logMessage(isProtected);
            return;
        }
        if (options.fixTypeNames) {
            TypeNameRefactor typeNameRefactor = new TypeNameRefactor(loadApkFile);
            typeNameRefactor.setApkLogger(this);
            typeNameRefactor.refactor();
        }
        if (options.publicXml != null) {
            logMessage("Renaming from: " + options.publicXml);
            new PublicXmlRefactor(loadApkFile, options.publicXml).refactor();
        } else {
            logMessage("Auto refactoring ...");
            new AutoRefactor(loadApkFile).refactor();
            logMessage("Auto renamed entries");
            new StringValueNameGenerator(loadApkFile.getTableBlock()).refactor();
        }
        if (options.cleanMeta) {
            logMessage("Clearing META-INF ...");
            clearMeta(loadApkFile);
        }
        String refreshTable = loadApkFile.refreshTable();
        if (refreshTable != null) {
            logMessage(refreshTable);
        }
        logMessage("Writing apk ...");
        loadApkFile.writeApk(options.outputFile);
        logMessage("Saved to: " + options.outputFile);
    }
}
