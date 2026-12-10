package org.p017jf.dexlib2.util;

import org.p017jf.dexlib2.AccessFlags;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.iface.reference.TypeReference;

/* loaded from: classes3.dex */
public final class TypeUtils {
    public static boolean isWideType(String str) {
        char charAt = str.charAt(0);
        return charAt == 'J' || charAt == 'D';
    }

    public static boolean isWideType(TypeReference typeReference) {
        return isWideType(typeReference.getType());
    }

    public static boolean isPrimitiveType(String str) {
        return str.length() == 1;
    }

    public static String getPackage(String str) {
        int lastIndexOf = str.lastIndexOf(47);
        if (lastIndexOf < 0) {
            return "";
        }
        return str.substring(1, lastIndexOf);
    }

    public static boolean canAccessClass(String str, ClassDef classDef) {
        if (AccessFlags.PUBLIC.isSet(classDef.getAccessFlags())) {
            return true;
        }
        return getPackage(classDef.getType()).equals(getPackage(str));
    }

    private TypeUtils() {
    }
}
