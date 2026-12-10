package com.reandroid.utils.collection;

import com.reandroid.utils.ObjectsUtil;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class StartStopIterator<T> implements Iterator<T> {
    private final boolean excludeStop;
    private final Iterator<? extends T> iterator;
    private T mNext;
    private boolean mStarted;
    private boolean mStopped;
    private final Predicate<? super T> startPredicate;
    private final Predicate<? super T> stopPredicate;

    public StartStopIterator(boolean z, Iterator<? extends T> it, Predicate<? super T> predicate, Predicate<? super T> predicate2) {
        this.excludeStop = z;
        this.iterator = it;
        this.startPredicate = predicate;
        this.stopPredicate = predicate2;
        if (predicate == null) {
            this.mStarted = true;
        }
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
        T t = this.mNext;
        if (t == null && !this.mStopped) {
            Iterator<? extends T> it = this.iterator;
            Predicate<? super T> predicate = this.startPredicate;
            boolean z = this.mStarted;
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                t = it.next();
                if (t != null) {
                    if (z) {
                        break;
                    }
                    if (predicate.test(t)) {
                        this.mStarted = true;
                        break;
                    }
                }
            }
            Predicate<? super T> predicate2 = this.stopPredicate;
            if (t == null || (predicate2 != null && predicate2.test(t))) {
                this.mStopped = true;
                if (this.excludeStop) {
                    t = (T) null;
                }
            }
            this.mNext = (T) t;
        }
        return (T) t;
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m210of(boolean z, Iterator<? extends T1> it, Predicate<? super T1> predicate, Predicate<? super T1> predicate2) {
        if (it == null || !it.hasNext()) {
            return EmptyIterator.m187of();
        }
        if (predicate == null && predicate2 == null) {
            return (Iterator) ObjectsUtil.cast(it);
        }
        return new StartStopIterator(z, it, predicate, predicate2);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m209of(Iterator<? extends T1> it, Predicate<? super T1> predicate, Predicate<? super T1> predicate2) {
        return m210of(false, it, predicate, predicate2);
    }

    public static <T1> Iterator<T1> start(Iterator<? extends T1> it, Predicate<? super T1> predicate) {
        return m210of(false, it, predicate, null);
    }

    public static <T1> Iterator<T1> stop(Iterator<? extends T1> it, Predicate<? super T1> predicate) {
        return m210of(false, it, null, predicate);
    }

    public static <T1> Iterator<T1> stop(Iterator<? extends T1> it, Predicate<? super T1> predicate, boolean z) {
        return m210of(z, it, null, predicate);
    }

    public static <T1> Iterator<T1> stopExclude(Iterator<? extends T1> it, Predicate<? super T1> predicate) {
        return m210of(true, it, null, predicate);
    }
}
