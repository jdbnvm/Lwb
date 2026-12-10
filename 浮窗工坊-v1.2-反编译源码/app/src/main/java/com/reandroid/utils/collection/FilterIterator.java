package com.reandroid.utils.collection;

import com.reandroid.utils.ObjectsUtil;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class FilterIterator<T> implements Iterator<T>, Predicate<T> {
    private final Iterator<? extends T> iterator;
    private final Predicate<? super T> mFilter;
    private boolean mFinished;
    private T mNext;

    public void onFinished() {
    }

    public boolean test(T t) {
        return t != null;
    }

    public FilterIterator(Iterator<? extends T> it, Predicate<? super T> predicate) {
        this.iterator = it;
        this.mFilter = predicate;
    }

    public FilterIterator(Iterator<? extends T> it) {
        this(it, null);
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.mFinished) {
            return false;
        }
        if (getNext() != null) {
            return true;
        }
        this.mFinished = true;
        onFinished();
        return false;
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
                if (!this.iterator.hasNext()) {
                    break;
                }
                T next = this.iterator.next();
                if (testAll(next)) {
                    this.mNext = next;
                    break;
                }
            }
        }
        return this.mNext;
    }

    private boolean testAll(T t) {
        if (t == null || !test(t)) {
            return false;
        }
        Predicate<? super T> predicate = this.mFilter;
        return predicate == null || predicate.test(t);
    }

    public static final class Except<T1> extends FilterIterator<T1> {
        private final T1 excludeItem;
        private final boolean useEquals;

        public Except(Iterator<? extends T1> it, T1 t1, boolean z) {
            super(it);
            this.excludeItem = t1;
            this.useEquals = z;
        }

        public Except(Iterator<? extends T1> it, T1 t1) {
            this(it, t1, false);
        }

        @Override // com.reandroid.utils.collection.FilterIterator, java.util.function.Predicate
        public boolean test(T1 t1) {
            T1 t12;
            if (t1 == null || t1 == (t12 = this.excludeItem)) {
                return false;
            }
            if (this.useEquals) {
                return t1.equals(t12);
            }
            return true;
        }
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m191of(Iterator<? extends T1> it, Predicate<? super T1> predicate) {
        if (predicate == null) {
            if (it == null) {
                return EmptyIterator.m187of();
            }
            return (Iterator) ObjectsUtil.cast(it);
        }
        if (it == null || !it.hasNext()) {
            return EmptyIterator.m187of();
        }
        return new FilterIterator(it, predicate);
    }
}
