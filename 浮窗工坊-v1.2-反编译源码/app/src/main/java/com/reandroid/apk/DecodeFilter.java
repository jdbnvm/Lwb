package com.reandroid.apk;

import java.util.HashSet;
import java.util.Set;

/* loaded from: classes2.dex */
public class DecodeFilter {
    private final Set<String> mExcludePaths = new HashSet();

    public void addExclude(String str) {
        if (str != null) {
            this.mExcludePaths.add(str);
        }
    }

    public boolean isExcluded(String str) {
        return this.mExcludePaths.contains(str);
    }
}
