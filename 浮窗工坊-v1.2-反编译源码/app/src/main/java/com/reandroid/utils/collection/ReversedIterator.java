package com.reandroid.utils.collection;

import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public abstract class ReversedIterator<T> implements Iterator<T> {
    private int index;
    private final int mEndIndex;
    private T mNext;

    private T testAll(T t) {
        return t;
    }

    public abstract T get(int i);

    public ReversedIterator(int i, int i2) {
        int i3 = i - i2;
        this.mEndIndex = i3 < 0 ? 0 : i3;
        this.index = i;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return computeNext() != null;
    }

    @Override // java.util.Iterator
    public T next() {
        T computeNext = computeNext();
        this.mNext = null;
        return computeNext;
    }

    private T computeNext() {
        T t = this.mNext;
        while (t == null) {
            int i = this.index;
            if (i < this.mEndIndex) {
                break;
            }
            t = testAll(get(i));
            this.index--;
        }
        this.mNext = t;
        return t;
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m202of(List<? extends T1> list) {
        int size = list.size();
        if (size == 0) {
            return EmptyIterator.m187of();
        }
        return m204of(list, size - 1, size);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m203of(List<? extends T1> list, int i) {
        return m204of(list, i, i + 1);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m204of(final List<? extends T1> list, int i, int i2) {
        if (list.isEmpty()) {
            return EmptyIterator.m187of();
        }
        return new ReversedIterator<T1>(i, i2) { // from class: com.reandroid.utils.collection.ReversedIterator.1
            @Override // com.reandroid.utils.collection.ReversedIterator
            public T1 get(int i3) {
                return (T1) list.get(i3);
            }
        };
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m205of(Object[] objArr) {
        if (objArr == null || objArr.length == 0) {
            return EmptyIterator.m187of();
        }
        int length = objArr.length;
        return m207of(objArr, length - 1, length);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m206of(Object[] objArr, int i) {
        return m207of(objArr, i, i + 1);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m207of(final Object[] objArr, int i, int i2) {
        if (objArr == null || objArr.length == 0) {
            return EmptyIterator.m187of();
        }
        return new ReversedIterator<T1>(i, i2) { // from class: com.reandroid.utils.collection.ReversedIterator.2
            @Override // com.reandroid.utils.collection.ReversedIterator
            public T1 get(int i3) {
                return (T1) objArr[i3];
            }
        };
    }
}
