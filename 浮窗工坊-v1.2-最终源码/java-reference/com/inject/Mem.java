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
        int iIndexOf;
        int i;
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = null;
        try {
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new FileReader("/proc/self/maps"), 8192);
                long j = 0;
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        String[] strArrSplit = line.trim().split("\\s+", 6);
                        if (strArrSplit.length >= 5) {
                            String str = strArrSplit[1];
                            if (str.length() >= 2 && str.charAt(0) == 'r' && str.charAt(1) == 'w') {
                                String str2 = strArrSplit.length >= 6 ? strArrSplit[5] : "";
                                if (!str2.startsWith("[stack") && !str2.startsWith("[vvar") && !str2.startsWith("[vsyscall") && !str2.startsWith("[vectors") && !str2.startsWith("/dev/") && !str2.startsWith("/system/") && !str2.startsWith("/apex/") && !str2.startsWith("/memfd") && !str2.startsWith("/vendor/") && (iIndexOf = strArrSplit[0].indexOf(45)) > 0) {
                                    long j2 = Long.parseLong(strArrSplit[0].substring(0, iIndexOf), 16);
                                    long j3 = Long.parseLong(strArrSplit[0].substring(iIndexOf + 1), 16);
                                    long j4 = j3 - j2;
                                    if (j4 > 4096 && j4 <= 1073741824) {
                                        long j5 = j4 + j;
                                        if (j5 <= 1073741824) {
                                            if (str2.isEmpty() || str2.startsWith("[anon:dalvik") || str2.equals("[heap]")) {
                                                i = 0;
                                            } else if (str2.startsWith("[anon")) {
                                                i = 1;
                                            } else {
                                                i = 2;
                                            }
                                            arrayList.add(new long[]{j2, j3, i});
                                            j = j5;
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
        int iIndexOf;
        int i;
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = null;
        try {
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new FileReader("/proc/self/maps"), 8192);
                long j = 0;
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        String[] strArrSplit = line.trim().split("\\s+", 6);
                        if (strArrSplit.length >= 5) {
                            String str = strArrSplit[1];
                            if (str.length() >= 2 && str.charAt(0) == 'r' && str.charAt(1) != 'x') {
                                String str2 = strArrSplit.length >= 6 ? strArrSplit[5] : "";
                                if (!str2.startsWith("[stack") && !str2.startsWith("[vvar") && !str2.startsWith("[vsyscall") && !str2.startsWith("[vectors") && !str2.startsWith("/dev/") && !str2.startsWith("/system/") && !str2.startsWith("/apex/") && !str2.startsWith("/memfd") && !str2.startsWith("/vendor/") && (iIndexOf = strArrSplit[0].indexOf(45)) > 0) {
                                    long j2 = Long.parseLong(strArrSplit[0].substring(0, iIndexOf), 16);
                                    long j3 = Long.parseLong(strArrSplit[0].substring(iIndexOf + 1), 16);
                                    long j4 = j3 - j2;
                                    if (j4 > 4096 && j4 <= 1073741824) {
                                        long j5 = j4 + j;
                                        if (j5 <= 1073741824) {
                                            if (str2.isEmpty() || str2.startsWith("[anon:dalvik") || str2.equals("[heap]")) {
                                                i = 0;
                                            } else if (str2.startsWith("[anon")) {
                                                i = 1;
                                            } else {
                                                i = 2;
                                            }
                                            arrayList.add(new long[]{j2, j3, i});
                                            j = j5;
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
