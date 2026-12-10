package com.reandroid.dex.key;

import com.reandroid.dex.key.Key;

/* loaded from: classes2.dex */
public abstract class AnnotationsKey<T extends Key> extends KeyList<T> {
    public abstract AnnotationsKey<T> merge(int i, T t);

    /* renamed from: merge */
    public abstract AnnotationsKey<T> merge2(AnnotationsKey<? extends T> annotationsKey);

    protected AnnotationsKey(Key[] keyArr, boolean z) {
        super(keyArr, z);
    }

    public boolean isBlank() {
        return isEmpty();
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj != this && getClass().isInstance(obj)) {
            return compareElements((AnnotationsKey) obj);
        }
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (getClass().isInstance(obj)) {
            return equalsElements((AnnotationsKey) obj);
        }
        return false;
    }

    @Override // com.reandroid.dex.key.KeyList
    public int hashCode() {
        return getHashCode();
    }
}
