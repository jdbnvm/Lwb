package antlr.collections.impl;

import java.util.Enumeration;
import java.util.NoSuchElementException;

/* loaded from: classes2.dex */
class VectorEnumerator implements Enumeration {

    /* renamed from: i */
    int f221i = 0;
    Vector vector;

    VectorEnumerator(Vector vector) {
        this.vector = vector;
    }

    @Override // java.util.Enumeration
    public boolean hasMoreElements() {
        boolean z;
        synchronized (this.vector) {
            z = this.f221i <= this.vector.lastElement;
        }
        return z;
    }

    @Override // java.util.Enumeration
    public Object nextElement() {
        Object obj;
        synchronized (this.vector) {
            if (this.f221i <= this.vector.lastElement) {
                Object[] objArr = this.vector.data;
                int i = this.f221i;
                this.f221i = i + 1;
                obj = objArr[i];
            } else {
                throw new NoSuchElementException("VectorEnumerator");
            }
        }
        return obj;
    }
}
