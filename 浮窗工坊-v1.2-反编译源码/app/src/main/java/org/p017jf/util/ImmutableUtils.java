package org.p017jf.util;

import java.util.List;
import java.util.Set;
import org.p017jf.util.collection.ArraySet;
import org.p017jf.util.collection.ListUtil;
import org.p017jf.util.collection.SetUtil;

/* loaded from: classes3.dex */
public class ImmutableUtils {
    public static <T> List<T> nullToEmptyList(List<T> list) {
        return ListUtil.nullToEmptyList(list);
    }

    public static <T> Set<T> nullToEmptySet(Set<T> set) {
        return SetUtil.nullToEmptySet(set);
    }

    public static <T> Set<T> nullToEmptySortedSet(Set<T> set) {
        return set == null ? ArraySet.m364of() : set;
    }
}
