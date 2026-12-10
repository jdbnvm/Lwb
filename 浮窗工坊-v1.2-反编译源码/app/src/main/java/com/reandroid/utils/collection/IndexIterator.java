package com.reandroid.utils.collection;

import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class IndexIterator<T> implements Iterator<T> {
    private final Predicate<? super T> mFilter;
    private int mIndex;
    private T mNext;
    private final SizedSupplier<? extends T> mSupplier;

    public IndexIterator(SizedSupplier<? extends T> sizedSupplier, Predicate<? super T> predicate) {
        this.mSupplier = sizedSupplier;
        this.mFilter = predicate;
    }

    public IndexIterator(SizedSupplier<? extends T> sizedSupplier) {
        this(sizedSupplier, null);
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return getNext() != null;
    }

    @Override // java.util.Iterator
    public T next() {
        T next = getNext();
        if (next == null) {
            throw new NoSuchElementException();
        }
        this.mNext = null;
        return next;
    }

    private T getNext() {
        if (this.mNext == null) {
            while (true) {
                if (this.mIndex >= this.mSupplier.size()) {
                    break;
                }
                T mo7821get = this.mSupplier.mo7821get(this.mIndex);
                this.mIndex++;
                if (testAll(mo7821get)) {
                    this.mNext = mo7821get;
                    break;
                }
            }
        }
        return this.mNext;
    }

    private boolean testAll(T t) {
        if (t == null) {
            return false;
        }
        Predicate<? super T> predicate = this.mFilter;
        return predicate == null || predicate.test(t);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m192of(SizedSupplier<T1> sizedSupplier) {
        return m193of(sizedSupplier, null);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m193of(SizedSupplier<T1> sizedSupplier, Predicate<? super T1> predicate) {
        if (sizedSupplier == null || sizedSupplier.size() == 0) {
            return EmptyIterator.m187of();
        }
        return new IndexIterator(sizedSupplier, predicate);
    }
}
