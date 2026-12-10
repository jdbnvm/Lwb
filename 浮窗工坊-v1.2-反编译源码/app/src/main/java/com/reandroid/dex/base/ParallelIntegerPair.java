package com.reandroid.dex.base;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.utils.ObjectsUtil;

/* loaded from: classes2.dex */
public class ParallelIntegerPair implements IntegerPair, BlockRefresh {
    private final ParallelReference first;
    private final ParallelReference second;

    public ParallelIntegerPair(IntegerPair integerPair) {
        this.first = new ParallelReference(integerPair.getFirst());
        this.second = new ParallelReference(integerPair.getSecond());
    }

    public void add(IntegerPair integerPair) {
        getFirst().add(integerPair.getFirst());
        getSecond().add(integerPair.getSecond());
    }

    public void remove(IntegerPair integerPair) {
        getFirst().remove(integerPair.getFirst());
        getSecond().remove(integerPair.getSecond());
    }

    public boolean contains(IntegerPair integerPair) {
        return getFirst().contains(integerPair.getFirst()) && getSecond().contains(integerPair.getSecond());
    }

    @Override // com.reandroid.dex.base.IntegerPair
    public ParallelReference getFirst() {
        return this.first;
    }

    @Override // com.reandroid.dex.base.IntegerPair
    public ParallelReference getSecond() {
        return this.second;
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        getFirst().refresh();
        getSecond().refresh();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            ParallelIntegerPair parallelIntegerPair = (ParallelIntegerPair) obj;
            if (ObjectsUtil.equals(this.first, parallelIntegerPair.first) && ObjectsUtil.equals(this.second, parallelIntegerPair.second)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ObjectsUtil.hash(this.first, this.second);
    }

    public String toString() {
        return "(" + this.first + ", " + this.second + ")";
    }

    public static IntegerPair combine(IntegerPair integerPair, IntegerPair integerPair2) {
        if (integerPair == null) {
            return integerPair2;
        }
        if (integerPair2 == null) {
            return integerPair;
        }
        if (integerPair instanceof ParallelIntegerPair) {
            ParallelIntegerPair parallelIntegerPair = (ParallelIntegerPair) integerPair;
            parallelIntegerPair.add(integerPair2);
            return parallelIntegerPair;
        }
        ParallelIntegerPair parallelIntegerPair2 = new ParallelIntegerPair(integerPair);
        parallelIntegerPair2.add(integerPair2);
        return parallelIntegerPair2;
    }
}
