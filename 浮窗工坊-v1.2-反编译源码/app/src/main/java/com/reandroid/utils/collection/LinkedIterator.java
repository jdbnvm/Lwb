package com.reandroid.utils.collection;

import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class LinkedIterator<T> implements Iterator<T> {
    private final Function<? super T, T> function;
    private boolean mComputed;
    private T mNext;

    public LinkedIterator(boolean z, T t, Function<? super T, T> function) {
        this.mNext = t;
        this.function = function;
        this.mComputed = z;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return computeNext() != null;
    }

    @Override // java.util.Iterator
    public T next() {
        T computeNext = computeNext();
        if (computeNext == null) {
            throw new NoSuchElementException();
        }
        this.mComputed = false;
        return computeNext;
    }

    private T computeNext() {
        T t = this.mNext;
        if (t != null && !this.mComputed) {
            t = this.function.apply(t);
            this.mNext = t;
            this.mComputed = t != null;
        }
        return t;
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m197of(boolean z, T1 t1, Function<? super T1, T1> function) {
        if (t1 == null) {
            return EmptyIterator.m187of();
        }
        return new LinkedIterator(z, t1, function);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m196of(T1 t1, Function<? super T1, T1> function) {
        return m197of(false, t1, function);
    }
}
