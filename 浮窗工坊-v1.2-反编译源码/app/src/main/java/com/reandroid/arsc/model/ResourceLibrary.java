package com.reandroid.arsc.model;

import com.reandroid.common.Namespace;

/* loaded from: classes2.dex */
public interface ResourceLibrary extends Namespace {
    int getId();

    String getName();

    boolean packageNameMatches(String str);

    static String toPrefix(String str) {
        if (str == null) {
            return null;
        }
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf > 0 ? str.substring(lastIndexOf + 1) : str;
    }

    static boolean packageNameMatches(ResourceLibrary resourceLibrary, String str) {
        if (str == null) {
            return false;
        }
        if (PREFIX_ANDROID.equals(resourceLibrary.getName())) {
            return PREFIX_ANDROID.equals(str);
        }
        return str.equals(resourceLibrary.getName()) || str.equals(resourceLibrary.getPrefix());
    }
}
