package com.inject;

import android.util.Log;
import java.io.BufferedReader;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* loaded from: assets/payload.dex */
final class Mem {
    private static final boolean LOADED;
    private static final String TAG = "BOInject";

    static native int nativeRead(long j, byte[] bArr, int i, int i2);

    static native int nativeWrite(long j, byte[] bArr, int i, int i2);

    static {
        boolean z;
        try {
            System.loadLibrary("bomem");
            z = true;
        } catch (Throwable th) {
            Log.e(TAG, "load bomem failed", th);
            z = false;
        }
        LOADED = z;
    }

    private Mem() {
    }

    static boolean available() {
        return LOADED;
    }

    static List<long[]> ranges() {
        int indexOf;
        int i;
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = null;
        try {
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new FileReader("/proc/self/maps"), 8192);
                long j = 0;
                while (true) {
                    try {
                        String readLine = bufferedReader2.readLine();
                        if (readLine == null) {
                            break;
                        }
                        String[] split = readLine.trim().split("\\s+", 6);
                        if (split.length >= 5) {
                            String str = split[1];
                            if (str.length() >= 2 && str.charAt(0) == 'r' && str.charAt(1) == 'w') {
                                String str2 = split.length >= 6 ? split[5] : "";
                                if (!str2.startsWith("[stack") && !str2.startsWith("[vvar") && !str2.startsWith("[vsyscall") && !str2.startsWith("[vectors") && !str2.startsWith("/dev/") && !str2.startsWith("/system/") && !str2.startsWith("/apex/") && !str2.startsWith("/memfd") && !str2.startsWith("/vendor/") && (indexOf = split[0].indexOf(45)) > 0) {
                                    long parseLong = Long.parseLong(split[0].substring(0, indexOf), 16);
                                    long parseLong2 = Long.parseLong(split[0].substring(indexOf + 1), 16);
                                    long j2 = parseLong2 - parseLong;
                                    if (j2 > 4096 && j2 <= 1073741824) {
                                        long j3 = j2 + j;
                                        if (j3 <= 1073741824) {
                                            if (str2.isEmpty() || str2.startsWith("[anon:dalvik") || str2.equals("[heap]")) {
                                                i = 0;
                                            } else if (str2.startsWith("[anon")) {
                                                i = 1;
                                            } else {
                                                i = 2;
                                            }
                                            arrayList.add(new long[]{parseLong, parseLong2, i});
                                            j = j3;
                                        }
                                    }
                                }
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        bufferedReader = bufferedReader2;
                        try {
                            Log.e(TAG, "read maps failed", th);
                            if (bufferedReader != null) {
                                bufferedReader.close();
                            }
                            Collections.sort(arrayList, new Comparator<long[]>() { // from class: com.inject.Mem.1
                                @Override // java.util.Comparator
                                public int compare(long[] jArr, long[] jArr2) {
                                    if (jArr[2] != jArr2[2]) {
                                        return jArr[2] < jArr2[2] ? -1 : 1;
                                    }
                                    if (jArr[0] < jArr2[0]) {
                                        return -1;
                                    }
                                    return jArr[0] == jArr2[0] ? 0 : 1;
                                }
                            });
                            return arrayList;
                        } finally {
                        }
                    }
                }
                bufferedReader2.close();
            } catch (Throwable th2) {
            }
        } catch (Throwable th3) {
            th = th3;
        }
        Collections.sort(arrayList, new Comparator<long[]>() { // from class: com.inject.Mem.1
            @Override // java.util.Comparator
            public int compare(long[] jArr, long[] jArr2) {
                if (jArr[2] != jArr2[2]) {
                    return jArr[2] < jArr2[2] ? -1 : 1;
                }
                if (jArr[0] < jArr2[0]) {
                    return -1;
                }
                return jArr[0] == jArr2[0] ? 0 : 1;
            }
        });
        return arrayList;
    }

    static List<long[]> readableRanges() {
        int indexOf;
        int i;
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = null;
        try {
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new FileReader("/proc/self/maps"), 8192);
                long j = 0;
                while (true) {
                    try {
                        String readLine = bufferedReader2.readLine();
                        if (readLine == null) {
                            break;
                        }
                        String[] split = readLine.trim().split("\\s+", 6);
                        if (split.length >= 5) {
                            String str = split[1];
                            if (str.length() >= 2 && str.charAt(0) == 'r' && str.charAt(1) != 'x') {
                                String str2 = split.length >= 6 ? split[5] : "";
                                if (!str2.startsWith("[stack") && !str2.startsWith("[vvar") && !str2.startsWith("[vsyscall") && !str2.startsWith("[vectors") && !str2.startsWith("/dev/") && !str2.startsWith("/system/") && !str2.startsWith("/apex/") && !str2.startsWith("/memfd") && !str2.startsWith("/vendor/") && (indexOf = split[0].indexOf(45)) > 0) {
                                    long parseLong = Long.parseLong(split[0].substring(0, indexOf), 16);
                                    long parseLong2 = Long.parseLong(split[0].substring(indexOf + 1), 16);
                                    long j2 = parseLong2 - parseLong;
                                    if (j2 > 4096 && j2 <= 1073741824) {
                                        long j3 = j2 + j;
                                        if (j3 <= 1073741824) {
                                            if (str2.isEmpty() || str2.startsWith("[anon:dalvik") || str2.equals("[heap]")) {
                                                i = 0;
                                            } else if (str2.startsWith("[anon")) {
                                                i = 1;
                                            } else {
                                                i = 2;
                                            }
                                            arrayList.add(new long[]{parseLong, parseLong2, i});
                                            j = j3;
                                        }
                                    }
                                }
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        bufferedReader = bufferedReader2;
                        try {
                            Log.e(TAG, "read maps failed", th);
                            if (bufferedReader != null) {
                                bufferedReader.close();
                            }
                            Collections.sort(arrayList, new Comparator<long[]>() { // from class: com.inject.Mem.2
                                @Override // java.util.Comparator
                                public int compare(long[] jArr, long[] jArr2) {
                                    if (jArr[2] != jArr2[2]) {
                                        return jArr[2] < jArr2[2] ? -1 : 1;
                                    }
                                    if (jArr[0] < jArr2[0]) {
                                        return -1;
                                    }
                                    return jArr[0] == jArr2[0] ? 0 : 1;
                                }
                            });
                            return arrayList;
                        } finally {
                        }
                    }
                }
                bufferedReader2.close();
            } catch (Throwable th2) {
            }
        } catch (Throwable th3) {
            th = th3;
        }
        Collections.sort(arrayList, new Comparator<long[]>() { // from class: com.inject.Mem.2
            @Override // java.util.Comparator
            public int compare(long[] jArr, long[] jArr2) {
                if (jArr[2] != jArr2[2]) {
                    return jArr[2] < jArr2[2] ? -1 : 1;
                }
                if (jArr[0] < jArr2[0]) {
                    return -1;
                }
                return jArr[0] == jArr2[0] ? 0 : 1;
            }
        });
        return arrayList;
    }

    static int read(long j, byte[] bArr) {
        return nativeRead(j, bArr, 0, bArr.length);
    }

    static boolean write(long j, byte[] bArr) {
        return nativeWrite(j, bArr, 0, bArr.length) == bArr.length;
    }
}
