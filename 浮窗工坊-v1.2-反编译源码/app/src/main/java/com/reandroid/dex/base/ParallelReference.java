package com.reandroid.dex.base;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class ParallelReference implements IntegerReference, BlockRefresh {
    private final IntegerReference reference1;
    private IntegerReference reference2;

    public ParallelReference(IntegerReference integerReference, IntegerReference integerReference2) {
        this.reference1 = integerReference;
        this.reference2 = integerReference2;
    }

    public ParallelReference(IntegerReference integerReference) {
        this(integerReference, null);
    }

    public IntegerReference getReference2() {
        return this.reference2;
    }

    public boolean contains(IntegerReference integerReference) {
        if (integerReference == this) {
            return true;
        }
        if (!(integerReference instanceof ParallelReference)) {
            return CollectionUtil.contains(getRootReferences(), integerReference);
        }
        Iterator<IntegerReference> rootReferences = ((ParallelReference) integerReference).getRootReferences();
        while (rootReferences.hasNext()) {
            if (!contains(rootReferences.next())) {
                return false;
            }
        }
        return true;
    }

    public Iterator<IntegerReference> getRootReferences() {
        return CombiningIterator.two(getRootReferences(this.reference1), getRootReferences(this.reference2));
    }

    public void remove(IntegerReference integerReference) {
        Iterator<IntegerReference> rootReferences = getRootReferences(integerReference);
        while (rootReferences.hasNext()) {
            removeRoot(rootReferences.next());
        }
    }

    private void removeRoot(IntegerReference integerReference) {
        IntegerReference integerReference2 = this.reference2;
        if (integerReference == integerReference2) {
            this.reference2 = null;
            return;
        }
        if (integerReference2 instanceof ParallelReference) {
            ParallelReference parallelReference = (ParallelReference) integerReference2;
            if (parallelReference.reference1 == integerReference) {
                IntegerReference integerReference3 = parallelReference.reference2;
                if (integerReference3 == null) {
                    this.reference2 = null;
                } else {
                    parallelReference = new ParallelReference(integerReference3);
                    this.reference2 = parallelReference;
                }
            }
            parallelReference.removeRoot(integerReference);
        }
    }

    public void add(IntegerReference integerReference) {
        Iterator<IntegerReference> rootReferences = getRootReferences(integerReference);
        while (rootReferences.hasNext()) {
            addRoot(rootReferences.next());
        }
    }

    private void addRoot(IntegerReference integerReference) {
        if (integerReference == null || contains(integerReference) || putOnNull(integerReference)) {
            return;
        }
        this.reference2 = new ParallelReference(this.reference2, integerReference);
    }

    private boolean putOnNull(IntegerReference integerReference) {
        IntegerReference integerReference2 = this.reference1;
        if ((integerReference2 instanceof ParallelReference) && ((ParallelReference) integerReference2).putOnNull(integerReference)) {
            return true;
        }
        IntegerReference integerReference3 = this.reference2;
        if (integerReference3 == null) {
            this.reference2 = integerReference;
            return true;
        }
        if (integerReference3 instanceof ParallelReference) {
            return ((ParallelReference) integerReference3).putOnNull(integerReference);
        }
        return false;
    }

    public void setReference2(IntegerReference integerReference) {
        if (integerReference == null || contains(integerReference)) {
            return;
        }
        IntegerReference integerReference2 = this.reference2;
        if (integerReference2 instanceof ParallelReference) {
            ((ParallelReference) integerReference2).setReference2(integerReference);
        } else if (integerReference != this) {
            this.reference2 = integerReference;
        }
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        this.reference1.set(i);
        IntegerReference integerReference = this.reference2;
        if (integerReference != null) {
            integerReference.set(i);
        }
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return this.reference1.get();
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        set(get());
    }

    public int get2() {
        IntegerReference integerReference = this.reference2;
        if (integerReference != null) {
            return integerReference.get();
        }
        return this.reference1.get();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            ParallelReference parallelReference = (ParallelReference) obj;
            if (contains(parallelReference) && parallelReference.contains(this)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ObjectsUtil.hash(this.reference1);
    }

    public String toString() {
        int i = this.reference1.get();
        IntegerReference integerReference = this.reference2;
        if (integerReference == null) {
            return Integer.toString(i);
        }
        if (i == integerReference.get()) {
            return Integer.toString(i);
        }
        return "r1=" + this.reference1 + ", r2=" + this.reference2;
    }

    public static IntegerReference combine(IntegerReference integerReference, IntegerReference integerReference2) {
        if (integerReference == null) {
            return integerReference2;
        }
        if (integerReference2 != null) {
            if (integerReference instanceof ParallelReference) {
                ParallelReference parallelReference = (ParallelReference) integerReference;
                if (parallelReference.getReference2() == null) {
                    parallelReference.setReference2(integerReference2);
                    return parallelReference;
                }
            }
            if (integerReference2 instanceof ParallelReference) {
                ParallelReference parallelReference2 = (ParallelReference) integerReference2;
                if (parallelReference2.getReference2() == null) {
                    parallelReference2.setReference2(integerReference);
                    return parallelReference2;
                }
            }
            if (!integerReference.equals(integerReference2)) {
                return new ParallelReference(integerReference, integerReference2);
            }
        }
        return integerReference;
    }

    private static Iterator<IntegerReference> getRootReferences(IntegerReference integerReference) {
        if (integerReference == null) {
            return EmptyIterator.m187of();
        }
        if (integerReference instanceof ParallelReference) {
            return ((ParallelReference) integerReference).getRootReferences();
        }
        return SingleIterator.m208of(integerReference);
    }
}
