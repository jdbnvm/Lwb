package com.inject;

import android.content.Context;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import kotlin.UByte;

/* loaded from: assets/payload.dex */
final class FileScanner {

    static class Item {
        final String note;
        final String path;
        final long size;

        Item(String str, long j, String str2) {
            this.path = str;
            this.size = j;
            this.note = str2;
        }
    }

    private FileScanner() {
    }

    static List<Item> openFiles() {
        File[] fileArrListFiles;
        String canonicalPath;
        ArrayList arrayList = new ArrayList();
        try {
            fileArrListFiles = new File("/proc/self/fd").listFiles();
        } catch (Throwable th) {
            Log.i("BOInject", "fds: " + th);
        }
        if (fileArrListFiles == null) {
            return arrayList;
        }
        for (File file : fileArrListFiles) {
            try {
                canonicalPath = file.getCanonicalPath();
            } catch (Throwable th2) {
                canonicalPath = "?";
            }
            arrayList.add(new Item(canonicalPath, new File(canonicalPath).length(), "fd " + file.getName()));
        }
        Collections.sort(arrayList, new Comparator<Item>() { // from class: com.inject.FileScanner.1
            @Override // java.util.Comparator
            public int compare(Item item, Item item2) {
                return item.note.compareTo(item2.note);
            }
        });
        return arrayList;
    }

    static List<Item> mappedFiles() {
        ArrayList<Item> items = new ArrayList<>();
        LinkedHashSet<String> seen = new LinkedHashSet<>();
        BufferedReader reader = null;
        try {
            reader = new BufferedReader(new FileReader("/proc/self/maps"), 8192);
            long count = 0;
            while (true) {
                String line = reader.readLine();
                if (line == null) {
                    break;
                }
                String[] parts = line.trim().split("\\s+", 6);
                if (parts.length < 6) {
                    continue;
                }
                String path = parts[5];
                if (!path.startsWith("/") || !seen.add(path)) {
                    continue;
                }
                count++;
                if (count > 400) {
                    break;
                }
                items.add(new Item(path, new File(path).length(), parts[1]));
            }
        } catch (Throwable th) {
            Log.i("BOInject", "maps: " + th);
        } finally {
            if (reader != null) {
                try {
                    reader.close();
                } catch (Throwable ignored) {
                }
            }
        }
        Collections.sort(items, new Comparator<Item>() { // from class: com.inject.FileScanner.2
            @Override // java.util.Comparator
            public int compare(Item item, Item item2) {
                return item.path.compareTo(item2.path);
            }
        });
        return items;
    }

    static List<Item> appDirs(Context context) {
        ArrayList arrayList = new ArrayList();
        File[] fileArr = {context.getFilesDir(), context.getCacheDir(), context.getNoBackupFilesDir(), context.getExternalFilesDir(null), context.getExternalCacheDir()};
        for (int i = 0; i < 5; i++) {
            File file = fileArr[i];
            if (file != null) {
                arrayList.add(new Item(file.getAbsolutePath(), sizeOf(file), "目录"));
            }
        }
        String[] strArr = {"databases", "shared_prefs"};
        for (int i2 = 0; i2 < 2; i2++) {
            File file2 = new File(context.getDataDir(), strArr[i2]);
            if (file2.exists()) {
                arrayList.add(new Item(file2.getAbsolutePath(), sizeOf(file2), "目录"));
            }
        }
        return arrayList;
    }

    static long sizeOf(File file) {
        if (file == null) {
            return 0L;
        }
        try {
            if (!file.isDirectory()) {
                return file.length();
            }
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                return 0L;
            }
            long jSizeOf = 0;
            for (File file2 : fileArrListFiles) {
                jSizeOf += sizeOf(file2);
            }
            return jSizeOf;
        } catch (Throwable th) {
            return 0L;
        }
    }

    static String preview(File file) {
        if (file == null) {
            return null;
        }
        try {
            if (!file.exists() || !file.isFile()) {
                return null;
            }
            if (file.length() > 8388608) {
                return "<文件较大: " + human(file.length()) + ">";
            }
            int iMin = (int) Math.min(8192L, file.length());
            byte[] bArr = new byte[iMin];
            FileInputStream fileInputStream = new FileInputStream(file);
            int i = 0;
            while (i < iMin) {
                try {
                    int i2 = fileInputStream.read(bArr, i, iMin - i);
                    if (i2 <= 0) {
                        break;
                    }
                    i += i2;
                } catch (Throwable th) {
                    fileInputStream.close();
                    throw th;
                }
            }
            fileInputStream.close();
            StringBuilder sb = new StringBuilder();
            for (int i3 = 0; i3 < iMin; i3++) {
                int i4 = bArr[i3] & UByte.MAX_VALUE;
                if (i4 < 32 && i4 != 10 && i4 != 13 && i4 != 9) {
                    return "<二进制文件: " + human(file.length()) + ">";
                }
                sb.append((char) i4);
            }
            return sb.toString();
        } catch (Throwable th2) {
            return "<读取失败: " + th2 + ">";
        }
    }

    static String human(long j) {
        return j < 1024 ? j + " B" : j < 1048576 ? String.format(Locale.US, "%.1f KB", Double.valueOf(j / 1024.0d)) : String.format(Locale.US, "%.1f MB", Double.valueOf(j / 1048576.0d));
    }

    static List<Item> listDir(File file) {
        File[] fileArrListFiles;
        ArrayList arrayList = new ArrayList();
        try {
            fileArrListFiles = file.listFiles();
        } catch (Throwable th) {
            Log.i("BOInject", "listDir: " + th);
        }
        if (fileArrListFiles == null) {
            return arrayList;
        }
        for (File file2 : fileArrListFiles) {
            arrayList.add(new Item(file2.getAbsolutePath(), sizeOf(file2), file2.isDirectory() ? "目录" : "文件"));
        }
        Collections.sort(arrayList, new Comparator<Item>() { // from class: com.inject.FileScanner.3
            @Override // java.util.Comparator
            public int compare(Item item, Item item2) {
                return item.path.compareTo(item2.path);
            }
        });
        return arrayList;
    }
}
