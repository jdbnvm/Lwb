package org.antlr.stringtemplate.language;

import java.lang.reflect.Array;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* loaded from: classes3.dex */
public class ArrayIterator implements Iterator {
    protected Object array;

    /* renamed from: i */
    protected int f393i = -1;

    /* renamed from: n */
    protected int f394n;

    public ArrayIterator(Object obj) {
        this.array = obj;
        this.f394n = Array.getLength(obj);
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        int i = this.f393i + 1;
        int i2 = this.f394n;
        return i < i2 && i2 > 0;
    }

    @Override // java.util.Iterator
    public Object next() {
        int i = this.f393i + 1;
        this.f393i = i;
        if (i >= this.f394n) {
            throw new NoSuchElementException();
        }
        return Array.get(this.array, i);
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }
}
