package com.reandroid.utils;

/* loaded from: classes2.dex */
public class ObjectsUtil {
    /* JADX WARN: Multi-variable type inference failed */
    public static <T> T cast(Object obj) throws ClassCastException {
        return obj;
    }

    public static <T> T getNull() throws ClassCastException {
        return null;
    }

    /* renamed from: of */
    public static byte m168of(byte b) {
        return b;
    }

    /* renamed from: of */
    public static double m169of(double d) {
        return d;
    }

    /* renamed from: of */
    public static float m170of(float f) {
        return f;
    }

    /* renamed from: of */
    public static int m171of(int i) {
        return i;
    }

    /* renamed from: of */
    public static long m172of(long j) {
        return j;
    }

    /* renamed from: of */
    public static <T> T m173of(T t) {
        return t;
    }

    /* renamed from: of */
    public static String m174of(String str) {
        return str;
    }

    /* renamed from: of */
    public static short m175of(short s) {
        return s;
    }

    public static boolean equals(Object obj, Object obj2) {
        if (obj == obj2) {
            return true;
        }
        if (obj == null || obj2 == null) {
            return false;
        }
        return obj.equals(obj2);
    }

    public static boolean equalsArray(Object[] objArr, Object[] objArr2) {
        int length;
        if (objArr == objArr2) {
            return true;
        }
        if (objArr == null || objArr2 == null || (length = objArr.length) != objArr2.length) {
            return false;
        }
        for (int i = 0; i < length; i++) {
            if (!equals(objArr[i], objArr2[i])) {
                return false;
            }
        }
        return true;
    }

    public static int hashElements(Object[] objArr) {
        if (objArr == null) {
            return 0;
        }
        int length = 961 + objArr.length;
        for (Object obj : objArr) {
            length = (length * 31) + hash(obj);
        }
        return length;
    }

    public static int hash(Object obj) {
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    public static int hash(Object obj, Object obj2) {
        return ((hash(obj) + 31) * 31) + hash(obj2);
    }

    public static int hash(Object obj, Object obj2, Object obj3) {
        return ((((hash(obj) + 31) * 31) + hash(obj2)) * 31) + hash(obj3);
    }

    public static int hash(Object obj, Object obj2, Object obj3, Object obj4) {
        return ((((((hash(obj) + 31) * 31) + hash(obj2)) * 31) + hash(obj3)) * 31) + hash(obj4);
    }

    public static int hash(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        return ((((((((hash(obj) + 31) * 31) + hash(obj2)) * 31) + hash(obj3)) * 31) + hash(obj4)) * 31) + hash(obj5);
    }
}
