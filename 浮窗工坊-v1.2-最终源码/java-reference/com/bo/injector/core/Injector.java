package com.bo.injector.core;

import com.reandroid.apk.ApkModule;
import com.reandroid.archive.ByteInputSource;
import com.reandroid.archive.InputSource;
import com.reandroid.archive.writer.ApkFileWriter;
import com.reandroid.archive.writer.ZipAligner;
import com.reandroid.arsc.chunk.xml.AndroidManifestBlock;
import com.reandroid.arsc.chunk.xml.ResXmlAttribute;
import com.reandroid.arsc.chunk.xml.ResXmlElement;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* loaded from: classes2.dex */
public final class Injector {
    private static final int ATTR_AUTHORITIES = 16842776;
    private static final int ATTR_EXPORTED = 16842768;
    private static final int ATTR_NAME = 16842755;
    public static final String CFG_ASSET = "assets/bo_inject.json";
    public static final String MEM_LIB = "lib/arm64-v8a/libbomem.so";
    public static final String MEM_LIB32 = "lib/armeabi-v7a/libbomem.so";
    public static final String PERM_OVERLAY = "android.permission.SYSTEM_ALERT_WINDOW";
    public static final String PROVIDER_CLASS = "com.inject.OverlayInit";
    private static final String[] PACKER_LIBS = {"libjiagu", "libshell", "libDexHelper", "libmobisec", "libSecShell", "libnesec", "libbaiduprotect", "libkwscmm", "libmetasec", "pairipcore", "libexec.so", "libsecexe"};
    public static volatile String lastHookInfo = "";

    private Injector() {
    }

    public static final class Info {
        public String abi;
        public int dexCount;
        public int entryCount;
        public boolean hasOverlay;
        public String label;
        public int minSdk = 21;
        public String packer;
        public String pkg;
        public long size;
        public Integer versionCode;
        public String versionName;

        public String toLines() {
            StringBuilder sb = new StringBuilder();
            String str = this.pkg;
            if (str == null) {
                str = "?";
            }
            StringBuilder sbAppend = sb.append(str).append("  ·  v");
            String str2 = this.versionName;
            sbAppend.append(str2 != null ? str2 : "?");
            sb.append("\nminSdk ").append(this.minSdk).append("  ·  ").append(this.dexCount).append(" 个 dex\n悬浮窗权限：");
            sb.append(this.hasOverlay ? "已声明（跳过）" : "未声明（将添加）");
            if (this.packer != null) {
                sb.append("\n疑似加固：").append(this.packer).append("（注入后可能闪退）");
            }
            return sb.toString();
        }
    }

    public static Info analyze(File file) throws IOException {
        ApkModule apkModuleLoadApkFile = ApkModule.loadApkFile(file);
        try {
            AndroidManifestBlock androidManifest = apkModuleLoadApkFile.getAndroidManifest();
            if (androidManifest == null) {
                throw new IOException("清单解析失败（可能被加固/损坏）");
            }
            Info info = new Info();
            info.pkg = androidManifest.getPackageName();
            info.label = androidManifest.getApplicationLabelString();
            info.versionName = androidManifest.getVersionName();
            info.versionCode = androidManifest.getVersionCode();
            Integer minSdkVersion = androidManifest.getMinSdkVersion();
            info.minSdk = minSdkVersion == null ? 21 : minSdkVersion.intValue();
            info.dexCount = countDex(apkModuleLoadApkFile);
            info.hasOverlay = androidManifest.getUsesPermission(PERM_OVERLAY) != null;
            info.size = file.length();
            List<InputSource> listListInputSources = apkModuleLoadApkFile.listInputSources();
            info.entryCount = listListInputSources.size();
            info.packer = detectPacker(androidManifest, listListInputSources);
            info.abi = describeAbi(listListInputSources);
            return info;
        } finally {
            try {
                apkModuleLoadApkFile.close();
            } catch (Throwable unused) {
            }
        }
    }

    public static void inject(File file, File file2, String str, byte[] bArr, byte[] bArr2, byte[] bArr3) throws IOException {
        inject(file, file2, str, bArr, bArr2, bArr3, null, null);
    }

    public static void inject(File file, File file2, String str, byte[] bArr, byte[] bArr2, byte[] bArr3, Map<String, byte[]> map) throws IOException {
        inject(file, file2, str, bArr, bArr2, bArr3, null, map);
    }

    public static void inject(File file, File file2, String str, byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4, Map<String, byte[]> map) throws IOException {
        inject(file, file2, str, bArr, bArr2, bArr3, bArr4, map, false);
    }

    public static void inject(File file, File file2, String str, byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4, Map<String, byte[]> map, boolean z) throws IOException {
        ApkModule apkModuleLoadApkFile = ApkModule.loadApkFile(file);
        boolean z2 = false;
        try {
            apkModuleLoadApkFile.setLoadDefaultFramework(false);
            AndroidManifestBlock androidManifest = apkModuleLoadApkFile.getAndroidManifest();
            if (androidManifest == null) {
                throw new IOException("清单解析失败");
            }
            if (androidManifest.getUsesPermission(PERM_OVERLAY) == null) {
                androidManifest.addUsesPermission(PERM_OVERLAY);
            }
            ResXmlElement applicationElement = androidManifest.getApplicationElement();
            if (applicationElement == null) {
                throw new IOException("找不到 <application>");
            }
            if (findProvider(applicationElement) == null) {
                ResXmlElement resXmlElementNewElement = applicationElement.newElement("provider");
                resXmlElementNewElement.getOrCreateAndroidAttribute("name", 16842755).setValueAsString(PROVIDER_CLASS);
                resXmlElementNewElement.getOrCreateAndroidAttribute("authorities", 16842776).setValueAsString(str);
                resXmlElementNewElement.getOrCreateAndroidAttribute("exported", 16842768).setValueAsBoolean(false);
            }
            androidManifest.refreshFull();
            apkModuleLoadApkFile.add(new ByteInputSource(bArr, nextDexName(apkModuleLoadApkFile)));
            apkModuleLoadApkFile.add(new ByteInputSource(bArr2, CFG_ASSET));
            boolean z3 = apkModuleLoadApkFile.containsFile("lib/armeabi-v7a/") || hasAnyLib(apkModuleLoadApkFile, "lib/armeabi-v7a/");
            boolean zHasAnyLib = hasAnyLib(apkModuleLoadApkFile, "lib/arm64-v8a/");
            if (hasAnyLib(apkModuleLoadApkFile, "lib/x86/") && !zHasAnyLib && !z3) {
                z2 = true;
            }
            if (z3) {
                addSo(apkModuleLoadApkFile, MEM_LIB32, bArr4);
            }
            if ((zHasAnyLib || (!z3 && !z2)) && !has32OnlyLibs(apkModuleLoadApkFile)) {
                addSo(apkModuleLoadApkFile, MEM_LIB, bArr3);
            }
            if (map != null) {
                for (Map.Entry<String, byte[]> entry : map.entrySet()) {
                    if (entry.getKey() != null && entry.getValue() != null && entry.getValue().length != 0 && !apkModuleLoadApkFile.containsFile(entry.getKey())) {
                        apkModuleLoadApkFile.add(new ByteInputSource(entry.getValue(), entry.getKey()));
                    }
                }
            }
            if (z) {
                patchDex(apkModuleLoadApkFile, file2);
            } else {
                lastHookInfo = "网络监听：未开启";
            }
            ApkFileWriter apkFileWriterCreateApkFileWriter = apkModuleLoadApkFile.createApkFileWriter(file2);
            ZipAligner zipAligner = new ZipAligner();
            zipAligner.setDefaultAlignment(4);
            zipAligner.setFileAlignment(ZipAligner.PREDICATE_NATIVE_LIBS, 16384);
            apkFileWriterCreateApkFileWriter.setZipAligner(zipAligner);
            apkFileWriterCreateApkFileWriter.write();
            apkFileWriterCreateApkFileWriter.close();
        } finally {
            try {
                apkModuleLoadApkFile.close();
            } catch (Throwable unused) {
            }
        }
    }

    public static String newAuthority(String str) {
        return str + ".boovl." + Long.toHexString(System.nanoTime()).toUpperCase().substring(Math.max(0, r0.length() - 8));
    }

    private static ResXmlElement findProvider(ResXmlElement resXmlElement) {
        for (ResXmlElement resXmlElement2 : resXmlElement.listElements("provider")) {
            Iterator<ResXmlAttribute> attributes = resXmlElement2.getAttributes();
            while (attributes.hasNext()) {
                ResXmlAttribute next = attributes.next();
                if (next.getName() != null && next.getName().equals("name") && PROVIDER_CLASS.equals(next.getValueAsString())) {
                    return resXmlElement2;
                }
            }
        }
        return null;
    }

    private static String describeAbi(List<InputSource> list) {
        Iterator<InputSource> it = list.iterator();
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        while (it.hasNext()) {
            String name = it.next().getName();
            if (name != null && name.startsWith("lib/")) {
                if (name.startsWith("lib/armeabi-v7a/")) {
                    z3 = true;
                } else if (name.startsWith("lib/arm64-v8a/")) {
                    z = true;
                } else if (name.startsWith("lib/x86/")) {
                    z4 = true;
                } else if (name.startsWith("lib/x86_64/")) {
                    z2 = true;
                }
            }
        }
        if (z || z2) {
            return "64 位";
        }
        if (z3 || z4) {
            return "32 位";
        }
        return "纯 Java（64 位）";
    }

    private static void patchDex(ApkModule apkModule, File file) {
        String str;
        StringBuilder sb = new StringBuilder();
        File parentFile = file.getParentFile();
        Iterator it = new ArrayList(apkModule.listInputSources()).iterator();
        int i = 0;
        int i2 = 0;
        while (it.hasNext()) {
            InputSource inputSource = (InputSource) it.next();
            String name = inputSource.getName();
            if (name != null && name.endsWith(".dex") && name.startsWith("classes")) {
                i2++;
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    inputSource.write(byteArrayOutputStream);
                    byte[] bArrPatch = DexHook.patch(byteArrayOutputStream.toByteArray(), parentFile);
                    if (bArrPatch == null) {
                        sb.append(name).append(":skip(").append(DexHook.debugInfo).append(");");
                    } else {
                        sb.append(name).append(":ok;");
                        apkModule.removeInputSource(name);
                        apkModule.add(new ByteInputSource(bArrPatch, name));
                        i++;
                    }
                } catch (Throwable th) {
                    sb.append(name).append(":err(").append(th).append(");");
                }
            }
        }
        StringBuilder sb2 = new StringBuilder();
        if (i > 0) {
            str = "网络监听：已挂钩 " + i + " 个 dex";
        } else {
            str = "网络监听：未挂钩（" + i2 + " dex）";
        }
        lastHookInfo = sb2.append(str).append("｜").append((Object) sb).toString();
    }

    private static boolean hasAnyLib(ApkModule apkModule, String str) {
        Iterator<InputSource> it = apkModule.listInputSources().iterator();
        while (it.hasNext()) {
            String name = it.next().getName();
            if (name != null && name.startsWith(str)) {
                return true;
            }
        }
        return false;
    }

    private static void addSo(ApkModule apkModule, String str, byte[] bArr) {
        if (bArr == null || bArr.length == 0 || apkModule.containsFile(str)) {
            return;
        }
        ByteInputSource byteInputSource = new ByteInputSource(bArr, str);
        byteInputSource.setUncompressed(true);
        apkModule.add(byteInputSource);
        apkModule.getUncompressedFiles().addPath(str);
    }

    private static boolean has32OnlyLibs(ApkModule apkModule) {
        Iterator<InputSource> it = apkModule.listInputSources().iterator();
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        while (it.hasNext()) {
            String name = it.next().getName();
            if (name != null && name.startsWith("lib/")) {
                if (name.startsWith("lib/armeabi-v7a/")) {
                    z = true;
                } else if (name.startsWith("lib/arm64-v8a/")) {
                    z3 = true;
                } else if (name.startsWith("lib/x86/")) {
                    z2 = true;
                } else if (name.startsWith("lib/x86_64/")) {
                    z4 = true;
                }
            }
        }
        return ((!z && !z2) || z3 || z4) ? false : true;
    }

    private static String detectPacker(AndroidManifestBlock androidManifestBlock, List<InputSource> list) {
        String applicationClassName = androidManifestBlock.getApplicationClassName();
        if (applicationClassName != null) {
            String lowerCase = applicationClassName.toLowerCase();
            if (lowerCase.contains("stubapp") || lowerCase.contains("jiagu") || lowerCase.contains("shell") || lowerCase.contains("mobisec") || lowerCase.contains("pairip")) {
                return applicationClassName;
            }
        }
        ArrayList arrayList = new ArrayList();
        Iterator<InputSource> it = list.iterator();
        while (true) {
            int i = 0;
            if (!it.hasNext()) {
                break;
            }
            String name = it.next().getName();
            if (name != null && name.startsWith("lib/")) {
                String[] strArr = PACKER_LIBS;
                int length = strArr.length;
                while (true) {
                    if (i >= length) {
                        break;
                    }
                    if (name.contains(strArr[i])) {
                        arrayList.add(name);
                        break;
                    }
                    i++;
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return (String) arrayList.get(0);
    }

    private static int countDex(ApkModule apkModule) {
        int i = 1;
        while (true) {
            int i2 = i + 1;
            if (!apkModule.containsFile("classes" + i2 + ".dex")) {
                break;
            }
            i = i2;
        }
        return apkModule.containsFile("classes.dex") ? i : i - 1;
    }

    private static String nextDexName(ApkModule apkModule) {
        int i = 2;
        while (apkModule.containsFile("classes" + i + ".dex")) {
            i++;
        }
        return "classes" + i + ".dex";
    }
}
