package com.reandroid.apkeditor.compile;

import com.reandroid.apk.APKLogger;
import com.reandroid.apk.DexProfileEncoder;
import com.reandroid.dex.dexopt.ProfileDirectory;
import com.reandroid.dex.dexopt.ProfileFile;
import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DexProfileEncoderImpl implements DexProfileEncoder {
    private APKLogger apkLogger;
    private final BuildOptions options;

    public DexProfileEncoderImpl(BuildOptions buildOptions) {
        this.options = buildOptions;
    }

    @Override // com.reandroid.apk.DexProfileEncoder
    public void encodeDexProfile(File file) throws IOException {
        File file2 = new File(file, ProfileFile.DECODE_DIR_NAME);
        if (isEnabled(file2)) {
            logMessage("Encoding assets/dexopt ...");
            ProfileDirectory profileDirectory = new ProfileDirectory();
            profileDirectory.encodeJsonDir(file2);
            File file3 = new File(file, ".cache");
            if (!file3.isDirectory()) {
                file3 = new File(file, "dex");
            }
            profileDirectory.syncDexDirectory(file3);
            profileDirectory.updateDexDirectory(file3);
            profileDirectory.refresh();
            File dexOptDir = toDexOptDir(file);
            logMessage("Writing: " + FileUtil.shortPath(dexOptDir, 3));
            profileDirectory.writeTo(dexOptDir);
            profileDirectory.close();
        }
    }

    private File toDexOptDir(File file) {
        return new File(new File(new File(file, "root"), "assets"), "dexopt");
    }

    private boolean isEnabled(File file) {
        if (this.options.dexProfile) {
            return file.isDirectory();
        }
        return false;
    }

    public void setApkLogger(APKLogger aPKLogger) {
        this.apkLogger = aPKLogger;
    }

    private void logMessage(String str) {
        APKLogger aPKLogger = this.apkLogger;
        if (aPKLogger != null) {
            aPKLogger.logMessage(str);
        }
    }
}
