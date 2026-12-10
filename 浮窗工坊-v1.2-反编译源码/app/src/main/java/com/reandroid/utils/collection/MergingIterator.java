package com.reandroid.utils.collection;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* loaded from: classes2.dex */
public class MergingIterator<T> implements Iterator<T> {
    private final Iterator<Iterator<T>> iteratorIterator;
    private Iterator<T> mCurrent;

    public MergingIterator(Iterator<Iterator<T>> it) {
        this.iteratorIterator = it;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        Iterator<T> current = getCurrent();
        return current != null && current.hasNext();
    }

    @Override // java.util.Iterator
    public T next() {
        Iterator<T> current = getCurrent();
        if (current == null) {
            throw new NoSuchElementException();
        }
        return current.next();
    }

    private Iterator<T> getCurrent() {
        Iterator<T> it = this.mCurrent;
        while (true) {
            if (it == null || !it.hasNext()) {
                if (!this.iteratorIterator.hasNext()) {
                    return null;
                }
                it = this.iteratorIterator.next();
            } else {
                this.mCurrent = it;
                return it;
            }
        }
    }
}
