package org.p017jf.util.collection;

import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Predicate;

/* loaded from: classes3.dex */
public class FilterIterator<E, T extends E> implements Iterator<T> {
    private final Predicate<E> filter;
    private final Iterator<? extends T> iterator;
    private T mNext;
    private boolean mNextComputed;

    public FilterIterator(Iterator<? extends T> it, Predicate<E> predicate) {
        this.iterator = it;
        this.filter = predicate;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        getNext();
        return this.mNextComputed;
    }

    @Override // java.util.Iterator
    public T next() {
        T next = getNext();
        if (!this.mNextComputed) {
            throw new NoSuchElementException();
        }
        this.mNextComputed = false;
        this.mNext = null;
        return next;
    }

    private T getNext() {
        if (!this.mNextComputed) {
            while (true) {
                if (!this.iterator.hasNext()) {
                    break;
                }
                T next = this.iterator.next();
                if (testAll(next)) {
                    this.mNext = next;
                    this.mNextComputed = true;
                    break;
                }
            }
        }
        return this.mNext;
    }

    private boolean testAll(T t) {
        Predicate<E> predicate = this.filter;
        if (predicate == null) {
            return true;
        }
        return predicate.test(t);
    }
}
