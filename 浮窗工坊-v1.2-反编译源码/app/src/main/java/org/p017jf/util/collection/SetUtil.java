package org.p017jf.util.collection;

import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes3.dex */
public class SetUtil {
    public static <T> Set<T> nullToEmptySet(Set<T> set) {
        return set == null ? m371of() : set;
    }

    /* renamed from: of */
    public static <E> HashSet<E> m371of() {
        return newHashSet(null);
    }

    /* renamed from: of */
    public static <E> HashSet<E> m372of(E... eArr) {
        return newHashSet(eArr);
    }

    public static <E> HashSet<E> newHashSet(E... eArr) {
        int length = eArr != null ? eArr.length : 0;
        if (length == 0) {
            length = 1;
        }
        HashSet<E> hashSet = new HashSet<>(length);
        if (eArr != null) {
            Collections.addAll(hashSet, eArr);
        }
        return hashSet;
    }
}
