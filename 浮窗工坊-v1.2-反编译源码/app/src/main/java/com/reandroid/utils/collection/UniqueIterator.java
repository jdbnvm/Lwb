package com.reandroid.utils.collection;

import com.reandroid.utils.ObjectsUtil;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class UniqueIterator<T> extends FilterIterator<T> {
    private Set<T> excludeSet;

    public UniqueIterator(Iterator<? extends T> it, Predicate<? super T> predicate) {
        super(it, predicate);
    }

    public UniqueIterator(Iterator<? extends T> it) {
        super(it);
    }

    public UniqueIterator<T> exclude(T t) {
        addExclude(t);
        return this;
    }

    private T addExclude(T t) {
        if (t == null) {
            return null;
        }
        Set set = this.excludeSet;
        if (set == null) {
            set = new HashSet();
            this.excludeSet = set;
        }
        set.add(t);
        return t;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.utils.collection.FilterIterator, java.util.Iterator
    public T next() {
        return (T) addExclude(super.next());
    }

    @Override // com.reandroid.utils.collection.FilterIterator, java.util.function.Predicate
    public boolean test(T t) {
        if (t == null) {
            return false;
        }
        Set<T> set = this.excludeSet;
        return set == null || !set.contains(t);
    }

    @Override // com.reandroid.utils.collection.FilterIterator
    public void onFinished() {
        Set<T> set = this.excludeSet;
        if (set != null) {
            set.clear();
            this.excludeSet = null;
        }
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m211of(Iterator<? extends T1> it) {
        if (it == null || !it.hasNext()) {
            return EmptyIterator.m187of();
        }
        if (it instanceof UniqueIterator) {
            return (Iterator) ObjectsUtil.cast(it);
        }
        return new UniqueIterator(it);
    }

    /* renamed from: of */
    public static <T1> Iterator<T1> m212of(Iterator<? extends T1> it, Predicate<? super T1> predicate) {
        if (it == null || !it.hasNext()) {
            return EmptyIterator.m187of();
        }
        if (predicate == null && (it instanceof UniqueIterator)) {
            return (Iterator) ObjectsUtil.cast(it);
        }
        return new UniqueIterator(it, predicate);
    }
}
