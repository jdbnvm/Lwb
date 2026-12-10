package com.reandroid.apkeditor.decompile;

import com.reandroid.apk.APKLogger;
import com.reandroid.apk.ApkModule;
import com.reandroid.apk.DexProfileDecoder;
import com.reandroid.dex.dexopt.ProfileDirectory;
import com.reandroid.dex.dexopt.ProfileFile;
import java.io.File;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DexProfileDecoderImpl implements DexProfileDecoder {
    private APKLogger apkLogger;
    private final DecompileOptions options;

    public DexProfileDecoderImpl(DecompileOptions decompileOptions) {
        this.options = decompileOptions;
    }

    @Override // com.reandroid.apk.DexProfileDecoder
    public void decodeDexProfile(ApkModule apkModule, File file) throws IOException {
        if (isEnabled(apkModule)) {
            logMessage("Decoding assets/dexopt ...");
            ProfileDirectory profileDirectory = new ProfileDirectory();
            profileDirectory.readApk(apkModule.getZipEntryMap());
            logMessage("Scanning dex files for profile ...");
            profileDirectory.linkApk(apkModule.getZipEntryMap());
            profileDirectory.decodeToJsonDir(new File(file, ProfileFile.DECODE_DIR_NAME));
        }
    }

    private boolean isEnabled(ApkModule apkModule) {
        if (this.options.dexProfile) {
            return (apkModule.getInputSource(ProfileFile.PATH_PROF) == null && apkModule.getInputSource(ProfileFile.PATH_PROFM) == null) ? false : true;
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
