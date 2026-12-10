package com.reandroid.apkeditor;

import com.reandroid.apk.ApkModule;
import java.io.File;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class Util {
    public static final String EDIT_TYPE_PROTECTED = "PROTECTED";

    public static File ensureUniqueFile(File file) {
        String str;
        File file2;
        int lastIndexOf;
        if (!file.exists()) {
            return file;
        }
        File parentFile = file.getParentFile();
        String name = file.getName();
        if (file.isFile() && (lastIndexOf = name.lastIndexOf(46)) > 0) {
            str = name.substring(lastIndexOf);
            name = name.substring(0, lastIndexOf);
        } else {
            str = "";
        }
        for (int i = 1; i < 1000 && file.exists(); i++) {
            String str2 = name + "_" + i + str;
            if (parentFile == null) {
                file2 = new File(str2);
            } else {
                file2 = new File(parentFile, str2);
            }
            file = file2;
        }
        return file;
    }

    public static void deleteDir(File file) {
        if (file.exists()) {
            if (file.isFile()) {
                file.delete();
                return;
            }
            if (file.isDirectory()) {
                File[] listFiles = file.listFiles();
                if (listFiles == null) {
                    deleteEmptyDirectories(file);
                    return;
                }
                for (File file2 : listFiles) {
                    deleteDir(file2);
                }
                deleteEmptyDirectories(file);
            }
        }
    }

    public static void deleteEmptyDirectories(File file) {
        if (file == null || !file.isDirectory()) {
            return;
        }
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length == 0) {
            file.delete();
            return;
        }
        for (File file2 : listFiles) {
            if (file2.isFile() && file2.length() != 0) {
                return;
            }
        }
        for (File file3 : listFiles) {
            if (file3.isDirectory()) {
                deleteEmptyDirectories(file3);
            }
        }
        File[] listFiles2 = file.listFiles();
        if (listFiles2 == null || listFiles2.length == 0) {
            file.delete();
        }
    }

    public static String isProtected(ApkModule apkModule) {
        if (apkModule.getZipEntryMap().iteratorWithPath(new Predicate() { // from class: com.reandroid.apkeditor.Util$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Util.lambda$isProtected$0((String) obj);
            }
        }).hasNext()) {
            return EDIT_TYPE_PROTECTED;
        }
        return null;
    }

    static /* synthetic */ boolean lambda$isProtected$0(String str) {
        return str.startsWith("classes.dex/") || str.startsWith("AndroidManifest.xml/");
    }
}
