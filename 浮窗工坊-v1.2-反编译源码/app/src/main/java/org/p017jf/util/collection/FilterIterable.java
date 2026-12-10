package org.p017jf.util.collection;

import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes3.dex */
public class FilterIterable<E, T extends E> implements Iterable<T> {
    private final Predicate<E> filter;
    private final Iterable<? extends T> iterable;

    public FilterIterable(Iterable<? extends T> iterable, Predicate<E> predicate) {
        this.iterable = iterable;
        this.filter = predicate;
    }

    @Override // java.lang.Iterable
    public Iterator<T> iterator() {
        return new FilterIterator(this.iterable.iterator(), this.filter);
    }
}
