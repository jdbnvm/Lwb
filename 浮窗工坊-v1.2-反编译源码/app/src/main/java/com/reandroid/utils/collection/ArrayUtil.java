package com.reandroid.utils.collection;

import com.reandroid.utils.NumbersUtil;

/* loaded from: classes2.dex */
public class ArrayUtil {
    public static boolean areEqual(int[] iArr, int[] iArr2) {
        int length;
        if (iArr == iArr2) {
            return true;
        }
        if (iArr == null || iArr2 == null || (length = iArr.length) != iArr2.length) {
            return false;
        }
        for (int i = 0; i < length; i++) {
            if (iArr[i] != iArr2[i]) {
                return false;
            }
        }
        return true;
    }

    public static void fill(byte[] bArr, byte b) {
        if (bArr == null) {
            return;
        }
        fill(bArr, b, 0, bArr.length);
    }

    public static void fill(byte[] bArr, byte b, int i, int i2) {
        if (bArr != null) {
            int min = NumbersUtil.min(i2 + i, bArr.length);
            while (i < min) {
                bArr[i] = b;
                i++;
            }
        }
    }

    public static void fill(char[] cArr, char c) {
        if (cArr == null) {
            return;
        }
        fill(cArr, c, 0, cArr.length);
    }

    public static void fill(char[] cArr, char c, int i, int i2) {
        if (cArr != null) {
            int min = NumbersUtil.min(i2 + i, cArr.length);
            while (i < min) {
                cArr[i] = c;
                i++;
            }
        }
    }

    public static void fill(Object[] objArr, Object obj) {
        if (objArr == null) {
            return;
        }
        fill(objArr, obj, 0, objArr.length);
    }

    public static void fill(Object[] objArr, Object obj, int i) {
        if (objArr == null) {
            return;
        }
        fill(objArr, obj, i, objArr.length - i);
    }

    public static void fill(Object[] objArr, Object obj, int i, int i2) {
        if (objArr != null) {
            int min = NumbersUtil.min(i2 + i, objArr.length);
            while (i < min) {
                objArr[i] = obj;
                i++;
            }
        }
    }

    public static void reverse(Object[] objArr) {
        reverse(objArr, 0, objArr.length);
    }

    public static void reverse(Object[] objArr, int i, int i2) {
        int i3 = i2 + i;
        int i4 = i3 / 2;
        int i5 = i3 - 1;
        while (i < i4) {
            Object obj = objArr[i];
            int i6 = i5 - i;
            objArr[i] = objArr[i6];
            objArr[i6] = obj;
            i++;
        }
    }
}
