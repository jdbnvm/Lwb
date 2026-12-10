package com.reandroid.apkeditor.protect;

import com.reandroid.apk.ApkModule;
import com.reandroid.apk.DexFileInputSource;
import com.reandroid.app.AndroidManifest;
import com.reandroid.archive.block.CentralEntryHeader;
import com.reandroid.archive.block.DataDescriptor;
import com.reandroid.archive.block.LocalFileHeader;
import com.reandroid.archive.writer.ApkFileWriter;
import com.reandroid.archive.writer.HeaderInterceptor;
import com.reandroid.arsc.chunk.TableBlock;
import java.io.File;
import java.io.IOException;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes2.dex */
public class ProtectedFileWriter implements HeaderInterceptor {
    private final ApkModule apkModule;
    private final File file;
    private final Set<String> mProtectedFiles = new HashSet();

    @Override // com.reandroid.archive.writer.HeaderInterceptor
    public void onWriteDD(DataDescriptor dataDescriptor) {
    }

    public ProtectedFileWriter(ApkModule apkModule, File file) {
        this.apkModule = apkModule;
        this.file = file;
    }

    public void write() throws IOException {
        ApkFileWriter createApkFileWriter = this.apkModule.createApkFileWriter(this.file);
        createApkFileWriter.getInterceptorChain().setHeaderInterceptor(this);
        createApkFileWriter.write();
        createApkFileWriter.close();
    }

    @Override // com.reandroid.archive.writer.HeaderInterceptor
    public void onWriteLfh(LocalFileHeader localFileHeader) {
        String fileName = localFileHeader.getFileName();
        if (needsProtection(fileName)) {
            this.mProtectedFiles.add(fileName);
            localFileHeader.getGeneralPurposeFlag().setEncryption(true);
        }
    }

    @Override // com.reandroid.archive.writer.HeaderInterceptor
    public void onWriteCeh(CentralEntryHeader centralEntryHeader) {
        if (this.mProtectedFiles.contains(centralEntryHeader.getFileName())) {
            centralEntryHeader.getGeneralPurposeFlag().setEncryption(true);
        }
    }

    private boolean needsProtection(String str) {
        if (AndroidManifest.FILE_NAME.equals(str) || TableBlock.FILE_NAME.equals(str)) {
            return true;
        }
        if (str.startsWith("lib/") && str.endsWith(".so")) {
            return true;
        }
        return DexFileInputSource.isDexName(str);
    }
}
