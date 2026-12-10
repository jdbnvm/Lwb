package com.inject;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Iterator;

/* loaded from: assets/payload.dex */
final class MemTool {
    private static final int CHUNK = 1048576;
    static final int LIMIT = 300000;
    static final int OP_CHANGED = 4;
    static final int OP_DEC = 7;
    static final int OP_EQ = 0;
    static final int OP_GT = 1;
    static final int OP_INC = 6;
    static final int OP_LT = 2;
    static final int OP_RANGE = 3;
    static final int OP_UNCHANGED = 5;
    static final int T_BYTE = 0;
    static final int T_DOUBLE = 4;
    static final int T_DWORD = 1;
    static final int T_FLOAT = 3;
    static final int T_QWORD = 2;

    interface Cancel {
        boolean cancelled();
    }

    interface Progress {
        void onProgress(String str);
    }

    private MemTool() {
    }

    static boolean needValue(int i) {
        return i == 0 || i == 1 || i == 2 || i == 3;
    }

    static boolean isCompare(int i) {
        return i >= 4;
    }

    static String opName(int i) {
        switch (i) {
            case 0:
                return "等于";
            case 1:
                return "大于";
            case 2:
                return "小于";
            case 3:
                return "区间";
            case 4:
                return "变化";
            case 5:
                return "未变";
            case 6:
                return "增大";
            default:
                return "减小";
        }
    }

    static int sizeOf(int i) {
        switch (i) {
        }
        return 8;
    }

    static String typeName(int i) {
        switch (i) {
            case 0:
                return "BYTE";
            case 1:
                return "DWORD";
            case 2:
                return "QWORD";
            case 3:
                return "FLOAT";
            default:
                return "DOUBLE";
        }
    }

    static boolean isFloat(int i) {
        return i == 3 || i == 4;
    }

    static double parseValue(int i, String str) throws NumberFormatException {
        long j;
        String strTrim = str == null ? "" : str.trim();
        if (strTrim.isEmpty()) {
            throw new NumberFormatException("空");
        }
        if (isFloat(i)) {
            return i == 3 ? (float) r2 : Double.parseDouble(strTrim);
        }
        if (strTrim.startsWith("0x") || strTrim.startsWith("0X")) {
            j = Long.parseLong(strTrim.substring(2), 16);
        } else if (strTrim.startsWith("-0x") || strTrim.startsWith("-0X")) {
            j = -Long.parseLong(strTrim.substring(3), 16);
        } else {
            j = Long.parseLong(strTrim);
        }
        return j;
    }

    static String formatValue(int i, double d) {
        return i == 3 ? String.valueOf((float) d) : i == 4 ? String.valueOf(d) : String.valueOf((long) d);
    }

    static byte[] encode(int i, double d) {
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(8).order(ByteOrder.LITTLE_ENDIAN);
        switch (i) {
            case 0:
                byteBufferOrder.put((byte) d);
                break;
            case 1:
                byteBufferOrder.putInt((int) d);
                break;
            case 2:
                byteBufferOrder.putLong((long) d);
                break;
            case 3:
                byteBufferOrder.putFloat((float) d);
                break;
            default:
                byteBufferOrder.putDouble(d);
                break;
        }
        byte[] bArrArray = byteBufferOrder.array();
        int iSizeOf = sizeOf(i);
        byte[] bArr = new byte[iSizeOf];
        System.arraycopy(bArrArray, 0, bArr, 0, iSizeOf);
        return bArr;
    }

    static double decode(ByteBuffer byteBuffer, int i, int i2) {
        switch (i2) {
            case 0:
                return byteBuffer.get(i);
            case 1:
                return byteBuffer.getInt(i);
            case 2:
                return byteBuffer.getLong(i);
            case 3:
                return byteBuffer.getFloat(i);
            default:
                return byteBuffer.getDouble(i);
        }
    }

    static boolean match(double d, double d2, double d3, int i, double d4) {
        switch (i) {
            case 0:
                return d == d2;
            case 1:
                return d > d2;
            case 2:
                return d < d2;
            case 3:
                return d >= d2 && d <= d3;
            case 4:
                return d != d4;
            case 5:
                return d == d4;
            case 6:
                return d > d4;
            case 7:
                return d < d4;
            default:
                return false;
        }
    }

    static long[] search(int i, double d, double d2, int i2, Progress progress, Cancel cancel, int i3, int[] iArr, double[] dArr) {
        char c;
        byte[] bArr;
        Iterator<long[]> it;
        int i4;
        byte[] bArr2;
        Iterator<long[]> it2;
        int iSizeOf = sizeOf(i);
        long[] jArr = new long[i3];
        byte[] bArr3 = new byte[1048576];
        Iterator<long[]> it3 = Mem.ranges().iterator();
        char c2 = 0;
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        while (true) {
            char c3 = 1;
            if (!it3.hasNext()) {
                c = 1;
                break;
            }
            long[] next = it3.next();
            int i8 = i5 + 1;
            long j = next[c2];
            while (j < next[c3] && i7 < i3) {
                if (cancel != null && cancel.cancelled()) {
                    if (iArr != null) {
                        iArr[c2] = i8;
                        iArr[c3] = i6;
                    }
                    return trim(jArr, i7);
                }
                i4 = i8;
                int iMin = (int) Math.min(1048576L, next[c3] - j);
                int i9 = iMin - (iMin % iSizeOf);
                if (i9 <= 0) {
                    bArr = bArr3;
                    it = it3;
                    c = 1;
                    break;
                }
                c2 = 0;
                if (Mem.nativeRead(j, bArr3, 0, i9) != i9) {
                    j += i9;
                    i8 = i4;
                } else {
                    ByteBuffer byteBufferOrder = ByteBuffer.wrap(bArr3, 0, i9).order(ByteOrder.LITTLE_ENDIAN);
                    int i10 = i7;
                    int i11 = 0;
                    while (true) {
                        int i12 = i11 + iSizeOf;
                        if (i12 > i9 || i10 >= i3) {
                            break;
                        }
                        double dDecode = decode(byteBufferOrder, i11, i);
                        if (!match(dDecode, d, d2, i2, 0.0d)) {
                            bArr2 = bArr3;
                            it2 = it3;
                        } else {
                            if (dArr != null) {
                                dArr[i10] = dDecode;
                            }
                            bArr2 = bArr3;
                            it2 = it3;
                            jArr[i10] = i11 + j;
                            i10++;
                        }
                        i11 = i12;
                        bArr3 = bArr2;
                        it3 = it2;
                    }
                    byte[] bArr4 = bArr3;
                    Iterator<long[]> it4 = it3;
                    j += i9;
                    i6 += i9;
                    if (progress != null && i6 % 33554432 < i9) {
                        progress.onProgress("已扫描 " + (i6 >> 20) + " MB，命中 " + i10);
                    }
                    i7 = i10;
                    i8 = i4;
                    bArr3 = bArr4;
                    it3 = it4;
                    c2 = 0;
                    c3 = 1;
                }
            }
            bArr = bArr3;
            it = it3;
            i4 = i8;
            c = 1;
            if (i7 >= i3) {
                i5 = i4;
                break;
            }
            i5 = i4;
            bArr3 = bArr;
            it3 = it;
            c2 = 0;
        }
        if (iArr != null) {
            iArr[0] = i5;
            iArr[c] = i6;
        }
        if (progress != null) {
            progress.onProgress("扫描完成：共 " + (i6 >> 20) + " MB / " + i5 + " 个区间，命中 " + i7);
        }
        return trim(jArr, i7);
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x0080  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0086  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00a3  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x00af A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static long[] refine(int i, double d, double d2, int i2, long[] jArr, double[] dArr, int[] iArr, double[] dArr2) {
        long[] jArr2;
        int i3;
        double dDecode;
        double d3;
        int iSizeOf = sizeOf(i);
        if (jArr == null || jArr.length == 0) {
            int i4 = 0;
            return new long[i4];
        }
        long[] jArr3 = new long[jArr.length];
        byte[] bArr = new byte[65536];
        ByteBuffer byteBufferOrder = ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN);
        int i5 = 0;
        int i6 = 0;
        long j = -1;
        int i7 = 0;
        while (i5 < jArr.length) {
            long j2 = jArr[i5];
            if (j2 <= 0) {
                jArr2 = jArr3;
            } else {
                if (j < 0 || j2 < j) {
                    jArr2 = jArr3;
                } else {
                    jArr2 = jArr3;
                    if (iSizeOf + j2 <= i7 + j) {
                        i3 = (int) (j2 - j);
                        if (i3 >= 0 && i3 + iSizeOf <= i7) {
                            dDecode = decode(byteBufferOrder, i3, i);
                            d3 = (dArr != null || i5 >= dArr.length) ? Double.NaN : dArr[i5];
                            if (iArr != null) {
                                iArr[0] = iArr[0] + 1;
                                if (d3 == dDecode) {
                                    iArr[1] = iArr[1] + 1;
                                }
                            }
                            if (match(dDecode, d, d2, i2, d3)) {
                                if (dArr2 != null) {
                                    dArr2[i6] = dDecode;
                                }
                                jArr2[i6] = j2;
                                i6++;
                            }
                        }
                    }
                }
                j = j2 & (-4096);
                int iNativeRead = Mem.nativeRead(j, bArr, 0, 65536);
                if (iNativeRead < ((int) (j2 - j)) + iSizeOf) {
                    j = -1;
                } else {
                    i7 = iNativeRead;
                    i3 = (int) (j2 - j);
                    if (i3 >= 0) {
                        dDecode = decode(byteBufferOrder, i3, i);
                        if (dArr != null) {
                            d3 = (dArr != null || i5 >= dArr.length) ? Double.NaN : dArr[i5];
                            if (iArr != null) {
                            }
                            if (match(dDecode, d, d2, i2, d3)) {
                            }
                        }
                    }
                }
            }
            i5++;
            jArr3 = jArr2;
        }
        long[] jArr4 = new long[i6];
        System.arraycopy(jArr3, 0, jArr4, 0, i6);
        return jArr4;
    }

    static String readAsString(int i, long j) {
        int iSizeOf = sizeOf(i);
        byte[] bArr = new byte[iSizeOf];
        return Mem.nativeRead(j, bArr, 0, iSizeOf) != iSizeOf ? "?" : formatValue(i, decode(ByteBuffer.wrap(bArr, 0, iSizeOf).order(ByteOrder.LITTLE_ENDIAN), 0, i));
    }

    static boolean writeValue(int i, long j, double d) {
        return Mem.write(j, encode(i, d));
    }

    private static long[] trim(long[] jArr, int i) {
        if (i == jArr.length) {
            return jArr;
        }
        long[] jArr2 = new long[i];
        System.arraycopy(jArr, 0, jArr2, 0, i);
        return jArr2;
    }
}
