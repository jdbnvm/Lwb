package org.p017jf.util;

import java.util.Comparator;
import java.util.List;

/* loaded from: classes3.dex */
public class LinearSearch {
    public static <T> int linearSearch(List<? extends T> list, Comparator<T> comparator, T t, int i) {
        int compare;
        if (i >= list.size()) {
            i = list.size() - 1;
        }
        int compare2 = comparator.compare(list.get(i), t);
        if (compare2 == 0) {
            return i;
        }
        if (compare2 < 0) {
            do {
                i++;
                if (i < list.size()) {
                    compare = comparator.compare(list.get(i), t);
                    if (compare == 0) {
                        return i;
                    }
                } else {
                    return -(list.size() + 1);
                }
            } while (compare <= 0);
            return -(i + 1);
        }
        for (int i2 = i - 1; i2 >= 0; i2--) {
            int compare3 = comparator.compare(list.get(i2), t);
            if (compare3 == 0) {
                return i2;
            }
            if (compare3 < 0) {
                return -(i2 + 2);
            }
        }
        return -1;
    }
}
