package org.p017jf.util.collection;

import java.util.Iterator;

/* loaded from: classes3.dex */
public class ConcatIterators<T> implements Iterator<T> {
    private final Iterator<? extends Iterable<? extends T>> iterables;
    private final Iterator<? extends Iterator<? extends T>> iterators;
    private Iterator<? extends T> mCurrentIterator;

    public ConcatIterators(Iterator<? extends Iterator<? extends T>> it) {
        this.iterators = it;
        this.iterables = null;
    }

    public ConcatIterators(Iterator<? extends Iterable<? extends T>> it, boolean z) {
        this.iterators = null;
        this.iterables = it;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        Iterator<? extends T> current = getCurrent();
        return current != null && current.hasNext();
    }

    @Override // java.util.Iterator
    public T next() {
        return getCurrent().next();
    }

    private Iterator<? extends T> getCurrent() {
        if (this.iterators != null) {
            return getCurrentIterator();
        }
        return getCurrentIterables();
    }

    private Iterator<? extends T> getCurrentIterator() {
        Iterator<? extends T> it;
        Iterator<? extends T> it2 = this.mCurrentIterator;
        if (it2 != null && it2.hasNext()) {
            return it2;
        }
        this.mCurrentIterator = null;
        Iterator<? extends Iterator<? extends T>> it3 = this.iterators;
        if (it3 == null || !it3.hasNext()) {
            return null;
        }
        loop0: while (true) {
            it = null;
            while (it == null && this.iterators.hasNext()) {
                it = this.iterators.next();
                if (it == null || it.hasNext()) {
                }
            }
        }
        this.mCurrentIterator = it;
        return it;
    }

    private Iterator<? extends T> getCurrentIterables() {
        Iterator<? extends T> it;
        Iterator<? extends T> it2 = this.mCurrentIterator;
        if (it2 != null && it2.hasNext()) {
            return it2;
        }
        this.mCurrentIterator = null;
        Iterator<? extends Iterable<? extends T>> it3 = this.iterables;
        if (it3 == null || !it3.hasNext()) {
            return null;
        }
        loop0: while (true) {
            it = null;
            while (it == null && this.iterables.hasNext()) {
                Iterable<? extends T> next = this.iterables.next();
                if (next != null) {
                    it = next.iterator();
                }
                if (it == null || it.hasNext()) {
                }
            }
        }
        this.mCurrentIterator = it;
        return it;
    }
}
