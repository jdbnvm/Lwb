package com.reandroid.apkeditor.smali;

import java.io.File;
import java.util.Comparator;
import java.util.List;

/* loaded from: classes2.dex */
public class SmaliUtil {
    static final String CACHE_DIR = ".cache";

    static void sortDexFiles(List<File> list) {
        list.sort(new Comparator<File>() { // from class: com.reandroid.apkeditor.smali.SmaliUtil.1
            @Override // java.util.Comparator
            public int compare(File file, File file2) {
                int dexNumber = SmaliUtil.getDexNumber(file.getName());
                int dexNumber2 = SmaliUtil.getDexNumber(file2.getName());
                if (dexNumber == dexNumber2) {
                    return 0;
                }
                return (dexNumber < 0 || dexNumber < dexNumber2) ? -1 : 1;
            }
        });
    }

    static String getDexFileName(int i) {
        if (i == 0) {
            return "classes.dex";
        }
        return "classes" + i + ".dex";
    }

    static boolean isClassesDir(File file) {
        return file.isDirectory() && getDexNumber(file.getName()) >= 0;
    }

    static int getDexNumber(String str) {
        if (str.equals("classes") || str.equals("classes.dex")) {
            return 0;
        }
        if (!str.startsWith("classes")) {
            return -1;
        }
        String substring = str.substring("classes".length());
        if (substring.endsWith(".dex")) {
            substring = substring.substring(0, substring.length() - ".dex".length());
        }
        try {
            return Integer.parseInt(substring);
        } catch (NumberFormatException unused) {
            return -1;
        }
    }
}
