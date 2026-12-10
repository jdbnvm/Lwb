package com.inject;

import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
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
        File[] listFiles;
        String str;
        ArrayList arrayList = new ArrayList();
        try {
            listFiles = new File("/proc/self/fd").listFiles();
        } catch (Throwable th) {
            Log.i("BOInject", "fds: " + th);
        }
        if (listFiles == null) {
            return arrayList;
        }
        for (File file : listFiles) {
            try {
                str = file.getCanonicalPath();
            } catch (Throwable th2) {
                str = "?";
            }
            arrayList.add(new Item(str, new File(str).length(), "fd " + file.getName()));
        }
        Collections.sort(arrayList, new Comparator<Item>() { // from class: com.inject.FileScanner.1
            @Override // java.util.Comparator
            public int compare(Item item, Item item2) {
                return item.note.compareTo(item2.note);
            }
        });
        return arrayList;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:31:0x008a
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1179)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    static java.util.List<com.inject.FileScanner.Item> mappedFiles() {
        /*
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            java.util.LinkedHashSet r1 = new java.util.LinkedHashSet
            r1.<init>()
            r2 = 0
            java.io.BufferedReader r3 = new java.io.BufferedReader     // Catch: java.lang.Throwable -> L6b
            java.io.FileReader r4 = new java.io.FileReader     // Catch: java.lang.Throwable -> L6b
            java.lang.String r5 = "/proc/self/maps"
            r4.<init>(r5)     // Catch: java.lang.Throwable -> L6b
            r5 = 8192(0x2000, float:1.148E-41)
            r3.<init>(r4, r5)     // Catch: java.lang.Throwable -> L6b
            r4 = 0
        L1c:
            java.lang.String r2 = r3.readLine()     // Catch: java.lang.Throwable -> L68
            if (r2 == 0) goto L63
            java.lang.String r2 = r2.trim()     // Catch: java.lang.Throwable -> L68
            java.lang.String r6 = "\\s+"
            r7 = 6
            java.lang.String[] r2 = r2.split(r6, r7)     // Catch: java.lang.Throwable -> L68
            int r6 = r2.length     // Catch: java.lang.Throwable -> L68
            if (r6 >= r7) goto L31
            goto L1c
        L31:
            r6 = 5
            r6 = r2[r6]     // Catch: java.lang.Throwable -> L68
            java.lang.String r7 = "/"
            boolean r7 = r6.startsWith(r7)     // Catch: java.lang.Throwable -> L68
            if (r7 != 0) goto L3d
            goto L1c
        L3d:
            boolean r7 = r1.add(r6)     // Catch: java.lang.Throwable -> L68
            if (r7 != 0) goto L44
            goto L1c
        L44:
            r7 = 1
            long r4 = r4 + r7
            r7 = 400(0x190, double:1.976E-321)
            int r9 = (r4 > r7 ? 1 : (r4 == r7 ? 0 : -1))
            if (r9 <= 0) goto L4e
            goto L63
        L4e:
            java.io.File r7 = new java.io.File     // Catch: java.lang.Throwable -> L68
            r7.<init>(r6)     // Catch: java.lang.Throwable -> L68
            com.inject.FileScanner$Item r8 = new com.inject.FileScanner$Item     // Catch: java.lang.Throwable -> L68
            long r9 = r7.length()     // Catch: java.lang.Throwable -> L68
            r7 = 1
            r2 = r2[r7]     // Catch: java.lang.Throwable -> L68
            r8.<init>(r6, r9, r2)     // Catch: java.lang.Throwable -> L68
            r0.add(r8)     // Catch: java.lang.Throwable -> L68
            goto L1c
        L63:
            r3.close()     // Catch: java.lang.Throwable -> L8a
            goto L89
        L68:
            r1 = move-exception
            r2 = r3
            goto L6c
        L6b:
            r1 = move-exception
        L6c:
            java.lang.String r3 = "BOInject"
            java.lang.StringBuilder r4 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L95
            r4.<init>()     // Catch: java.lang.Throwable -> L95
            java.lang.String r5 = "maps: "
            java.lang.StringBuilder r4 = r4.append(r5)     // Catch: java.lang.Throwable -> L95
            java.lang.StringBuilder r1 = r4.append(r1)     // Catch: java.lang.Throwable -> L95
            java.lang.String r1 = r1.toString()     // Catch: java.lang.Throwable -> L95
            android.util.Log.i(r3, r1)     // Catch: java.lang.Throwable -> L95
            if (r2 == 0) goto L8c
            r2.close()     // Catch: java.lang.Throwable -> L8a
        L89:
            goto L8c
        L8a:
            r1 = move-exception
            goto L89
        L8c:
            com.inject.FileScanner$2 r1 = new com.inject.FileScanner$2
            r1.<init>()
            java.util.Collections.sort(r0, r1)
            return r0
        L95:
            r0 = move-exception
            if (r2 == 0) goto L9d
            r2.close()     // Catch: java.lang.Throwable -> L9c
            goto L9d
        L9c:
            r1 = move-exception
        L9d:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.inject.FileScanner.mappedFiles():java.util.List");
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
            File[] listFiles = file.listFiles();
            if (listFiles == null) {
                return 0L;
            }
            long j = 0;
            for (File file2 : listFiles) {
                j += sizeOf(file2);
            }
            return j;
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
            int min = (int) Math.min(8192L, file.length());
            byte[] bArr = new byte[min];
            FileInputStream fileInputStream = new FileInputStream(file);
            int i = 0;
            while (i < min) {
                try {
                    int read = fileInputStream.read(bArr, i, min - i);
                    if (read <= 0) {
                        break;
                    }
                    i += read;
                } catch (Throwable th) {
                    fileInputStream.close();
                    throw th;
                }
            }
            fileInputStream.close();
            StringBuilder sb = new StringBuilder();
            for (int i2 = 0; i2 < min; i2++) {
                int i3 = bArr[i2] & UByte.MAX_VALUE;
                if (i3 < 32 && i3 != 10 && i3 != 13 && i3 != 9) {
                    return "<二进制文件: " + human(file.length()) + ">";
                }
                sb.append((char) i3);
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
        File[] listFiles;
        ArrayList arrayList = new ArrayList();
        try {
            listFiles = file.listFiles();
        } catch (Throwable th) {
            Log.i("BOInject", "listDir: " + th);
        }
        if (listFiles == null) {
            return arrayList;
        }
        for (File file2 : listFiles) {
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
