package com.reandroid.apkeditor.smali;

import com.reandroid.apk.APKLogger;
import com.reandroid.apk.ApkModuleEncoder;
import com.reandroid.apk.DexEncoder;
import com.reandroid.apkeditor.Options;
import com.reandroid.apkeditor.compile.BuildOptions;
import com.reandroid.archive.FileInputSource;
import com.reandroid.archive.InputSource;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.dex.model.DexFile;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.p014io.FileUtil;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.p017jf.dexlib2.extra.DexMarker;
import org.p017jf.smali.Smali;
import org.p017jf.smali.SmaliOptions;

/* loaded from: classes2.dex */
public class SmaliCompiler implements DexEncoder {
    private APKLogger apkLogger;
    private final BuildOptions buildOptions;
    private Integer minSdkVersion;

    public static int apiToDexVersion(int i) {
        if (i <= 23) {
            return 35;
        }
        switch (i) {
            case 24:
            case 25:
                return 37;
            case 26:
            case 27:
                return 38;
            case 28:
            default:
                return 39;
            case 29:
            case 30:
            case 31:
            case 32:
            case 33:
            case 34:
                return 40;
            case 35:
                return 41;
        }
    }

    public SmaliCompiler(BuildOptions buildOptions) {
        this.buildOptions = buildOptions;
    }

    @Override // com.reandroid.apk.DexEncoder
    public List<InputSource> buildDexFiles(ApkModuleEncoder apkModuleEncoder, File file) throws IOException {
        File file2 = new File(file, "smali");
        if (!file2.isDirectory()) {
            return null;
        }
        AndroidManifestBlock androidManifest = apkModuleEncoder.getApkModule().getAndroidManifest();
        if (androidManifest != null) {
            this.minSdkVersion = androidManifest.getMinSdkVersion();
        }
        if (this.minSdkVersion == null) {
            this.minSdkVersion = 24;
        }
        ArrayList arrayList = new ArrayList();
        List<File> listClassesDirectories = listClassesDirectories(file2);
        int size = listClassesDirectories.size();
        Iterator<File> it = listClassesDirectories.iterator();
        int i = 0;
        while (it.hasNext()) {
            i++;
            arrayList.add(build("(" + StringsUtil.formatNumber(i, size) + "/" + size + ") ", it.next()));
        }
        return arrayList;
    }

    private InputSource build(String str, File file) throws IOException {
        File dexCache = toDexCache(file);
        if (isModified(file, dexCache)) {
            return build(str, file, dexCache);
        }
        logMessage(str + "Cached: " + dexCache.getName());
        return new FileInputSource(dexCache, dexCache.getName());
    }

    private InputSource build(String str, File file, File file2) throws IOException {
        if (Options.DEX_LIB_INTERNAL.equals(this.buildOptions.dexLib)) {
            return buildWithInternalLib(str, file, file2);
        }
        return buildWithJesusFreke(str, file, file2);
    }

    private InputSource buildWithJesusFreke(String str, File file, File file2) throws IOException {
        logMessage(str + "Smali<JF>: " + file2.getName());
        SmaliOptions smaliOptions = new SmaliOptions();
        FileUtil.ensureParentDirectory(file2);
        smaliOptions.outputDexFile = file2.getAbsolutePath();
        File file3 = new File(file, DexMarker.FILE_NAME);
        if (file3.isFile()) {
            smaliOptions.markersListFile = file3.getAbsolutePath();
        }
        if (smaliOptions.jobs <= 0) {
            smaliOptions.jobs = 1;
        }
        Integer num = this.minSdkVersion;
        if (num != null) {
            smaliOptions.apiLevel = num.intValue();
        }
        if (!Smali.assemble(smaliOptions, file.getAbsolutePath())) {
            throw new IOException("Failed to build smali, check the logs");
        }
        return new FileInputSource(file2, file2.getName());
    }

    private InputSource buildWithInternalLib(String str, File file, File file2) throws IOException {
        logMessage(str + "Smali<INTERNAL>: " + file2.getName());
        DexFile createDefault = DexFile.createDefault();
        createDefault.setSimpleName(file2.getName());
        Integer num = this.minSdkVersion;
        createDefault.setVersion(apiToDexVersion(num != null ? num.intValue() : 0));
        createDefault.parseSmaliDirectory(file);
        createDefault.refreshFull();
        createDefault.write(file2);
        createDefault.close();
        return new FileInputSource(file2, file2.getName());
    }

    private boolean isModified(File file, File file2) {
        if (this.buildOptions.noCache || !file2.isFile()) {
            return true;
        }
        return isModified(file, file2.lastModified());
    }

    private boolean isModified(File file, long j) {
        File[] listFiles;
        if (file.lastModified() > j) {
            return true;
        }
        if (!file.isDirectory() || (listFiles = file.listFiles()) == null) {
            return false;
        }
        for (File file2 : listFiles) {
            if (isModified(file2, j)) {
                return true;
            }
        }
        return false;
    }

    private File toDexCache(File file) {
        return new File(new File(file.getParentFile().getParentFile(), ".cache"), SmaliUtil.getDexFileName(SmaliUtil.getDexNumber(file.getName())));
    }

    private List<File> listClassesDirectories(File file) {
        File[] listFiles;
        ArrayList arrayList = new ArrayList();
        if (!file.isDirectory() || (listFiles = file.listFiles()) == null) {
            return arrayList;
        }
        for (File file2 : listFiles) {
            if (!SmaliUtil.isClassesDir(file2)) {
                logMessage("WARN: Ignore: " + file2);
            } else {
                arrayList.add(file2);
            }
        }
        SmaliUtil.sortDexFiles(arrayList);
        return arrayList;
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
