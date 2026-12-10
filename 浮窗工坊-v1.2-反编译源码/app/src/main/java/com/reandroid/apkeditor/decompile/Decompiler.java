package com.reandroid.apkeditor.decompile;

import com.reandroid.apk.AndroidFrameworks;
import com.reandroid.apk.ApkModule;
import com.reandroid.apk.ApkModuleDecoder;
import com.reandroid.apk.ApkModuleJsonDecoder;
import com.reandroid.apk.ApkModuleRawDecoder;
import com.reandroid.apk.ApkModuleXmlDecoder;
import com.reandroid.apk.FrameworkApk;
import com.reandroid.apkeditor.CommandExecutor;
import com.reandroid.apkeditor.Options;
import com.reandroid.apkeditor.Util;
import com.reandroid.apkeditor.smali.SmaliDecompiler;
import com.reandroid.archive.ArchiveFile;
import com.reandroid.archive.block.ApkSignatureBlock;
import com.reandroid.arsc.chunk.TableBlock;
import com.reandroid.arsc.coder.xml.XmlCoder;
import java.io.File;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Decompiler extends CommandExecutor<DecompileOptions> {
    public Decompiler(DecompileOptions decompileOptions) {
        super(decompileOptions, "[DECOMPILE] ");
    }

    @Override // com.reandroid.apkeditor.CommandExecutor
    public void runCommand() throws IOException {
        DecompileOptions options = getOptions();
        delete(options.outputFile);
        logMessage("Loading ...");
        ApkModule loadApkFile = ApkModule.loadApkFile(this, options.inputFile, options.getFrameworks());
        loadApkFile.setPreferredFramework(options.frameworkVersion);
        if (options.signaturesDirectory != null) {
            dumpSignatureBlock();
            return;
        }
        String isProtected = Util.isProtected(loadApkFile);
        if (isProtected != null) {
            logMessage(options.inputFile.getAbsolutePath());
            logMessage(isProtected);
            return;
        }
        if (options.resDirName != null) {
            logMessage("Renaming resources root dir: " + options.resDirName);
            loadApkFile.setResourcesRootDir(options.resDirName);
        }
        if (options.validateResDir) {
            logMessage("Validating resources dir ...");
            loadApkFile.validateResourcesDir();
        }
        logMessage("Decompiling to " + options.type + " ...");
        getApkModuleDecoder(loadApkFile).decode(options.outputFile);
        logMessage("Saved to: " + options.outputFile);
    }

    private ApkModuleDecoder getApkModuleDecoder(ApkModule apkModule) throws IOException {
        ApkModuleDecoder apkModuleDecoder;
        DecompileOptions options = getOptions();
        if (Options.TYPE_JSON.equals(options.type)) {
            apkModuleDecoder = new ApkModuleJsonDecoder(apkModule, options.splitJson);
        } else if (Options.TYPE_RAW.equals(options.type)) {
            apkModuleDecoder = new ApkModuleRawDecoder(apkModule);
        } else {
            ApkModuleXmlDecoder apkModuleXmlDecoder = new ApkModuleXmlDecoder(apkModule);
            apkModuleXmlDecoder.setKeepResPath(options.keepResPath);
            XmlCoder.getInstance().getSetting().setLogger(this);
            apkModuleDecoder = apkModuleXmlDecoder;
        }
        apkModuleDecoder.sanitizeFilePaths();
        apkModuleDecoder.setDexDecoder(getSmaliDecompiler(apkModule));
        DexProfileDecoderImpl dexProfileDecoderImpl = new DexProfileDecoderImpl(options);
        dexProfileDecoderImpl.setApkLogger(this);
        apkModuleDecoder.setDexProfileDecoder(dexProfileDecoderImpl);
        return apkModuleDecoder;
    }

    private SmaliDecompiler getSmaliDecompiler(ApkModule apkModule) throws IOException {
        if (getOptions().dex) {
            return null;
        }
        SmaliDecompiler smaliDecompiler = new SmaliDecompiler(getTableBlockForDexComment(apkModule), getOptions());
        smaliDecompiler.setApkLogger(this);
        return smaliDecompiler;
    }

    private TableBlock getTableBlockForDexComment(ApkModule apkModule) throws IOException {
        if (apkModule.listDexFiles().isEmpty()) {
            return null;
        }
        if (apkModule.hasTableBlock()) {
            return apkModule.getTableBlock();
        }
        TableBlock userFrameworkForDexComment = getUserFrameworkForDexComment();
        return userFrameworkForDexComment == null ? getInternalFrameworkForDexComment() : userFrameworkForDexComment;
    }

    private TableBlock getUserFrameworkForDexComment() throws IOException {
        TableBlock tableBlock;
        FrameworkApk bestMatch;
        DecompileOptions options = getOptions();
        File[] frameworks = options.getFrameworks();
        if (frameworks.length == 1 && options.frameworkVersion == null) {
            logMessage("Loading framework: " + frameworks[0]);
            return ApkModule.loadApkFile(frameworks[0]).getTableBlock();
        }
        if (frameworks.length != 0) {
            tableBlock = TableBlock.createEmpty();
            for (File file : frameworks) {
                logMessage("Loading framework: " + file);
                tableBlock.addFramework(ApkModule.loadApkFile(file).getTableBlock());
            }
        } else {
            tableBlock = null;
        }
        if (tableBlock == null) {
            return null;
        }
        if (options.frameworkVersion != null && (bestMatch = AndroidFrameworks.getBestMatch(options.frameworkVersion.intValue())) != null) {
            tableBlock.addFramework(bestMatch.getTableBlock());
        }
        return tableBlock;
    }

    private TableBlock getInternalFrameworkForDexComment() {
        DecompileOptions options = getOptions();
        FrameworkApk bestMatch = options.frameworkVersion != null ? AndroidFrameworks.getBestMatch(options.frameworkVersion.intValue()) : null;
        if (bestMatch == null) {
            bestMatch = AndroidFrameworks.getCurrent();
        }
        if (bestMatch == null) {
            bestMatch = AndroidFrameworks.getLatest();
        }
        if (bestMatch == null) {
            return null;
        }
        logMessage("Using internal framework: " + bestMatch.getName());
        return bestMatch.getTableBlock();
    }

    private void dumpSignatureBlock() throws IOException {
        logMessage("Dumping signature blocks ...");
        DecompileOptions options = getOptions();
        ApkSignatureBlock apkSignatureBlock = new ArchiveFile(options.inputFile).getApkSignatureBlock();
        if (apkSignatureBlock == null) {
            logMessage("Don't have signature block");
        } else {
            apkSignatureBlock.writeSplitRawToDirectory(options.signaturesDirectory);
            logMessage("Signatures dumped to: " + options.signaturesDirectory);
        }
    }
}
