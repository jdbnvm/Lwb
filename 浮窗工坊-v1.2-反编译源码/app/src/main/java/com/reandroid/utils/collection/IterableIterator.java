package com.reandroid.utils.collection;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* loaded from: classes2.dex */
public abstract class IterableIterator<E, T> implements Iterator<T> {
    private final Iterator<? extends E> iterator;
    private int mCount;
    private Iterator<? extends T> mCurrent;
    private boolean mStop;

    public abstract Iterator<? extends T> iterator(E e);

    public IterableIterator(Iterator<? extends E> it) {
        this.iterator = it;
    }

    public int getCountValue() {
        return this.mCount;
    }

    public void stop() {
        this.mStop = true;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        Iterator<? extends T> current = getCurrent();
        return (current == null || this.mStop || !current.hasNext()) ? false : true;
    }

    @Override // java.util.Iterator
    public T next() {
        Iterator<? extends T> current = getCurrent();
        if (current == null) {
            throw new NoSuchElementException();
        }
        T next = current.next();
        this.mCount++;
        return next;
    }

    private Iterator<? extends T> getCurrent() {
        Iterator<? extends T> it = this.mCurrent;
        if (it == null || !it.hasNext()) {
            this.mCurrent = null;
            while (true) {
                if (!this.iterator.hasNext()) {
                    break;
                }
                Iterator<? extends T> it2 = iterator(this.iterator.next());
                if (it2 != null && it2.hasNext()) {
                    this.mCurrent = it2;
                    break;
                }
            }
        }
        return this.mCurrent;
    }
}
