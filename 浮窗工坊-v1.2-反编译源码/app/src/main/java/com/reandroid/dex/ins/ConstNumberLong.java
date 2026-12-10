package com.reandroid.dex.ins;

import com.reandroid.arsc.item.LongReference;

/* loaded from: classes2.dex */
public interface ConstNumberLong extends ConstNumber, LongReference {
    @Override // com.reandroid.arsc.item.LongReference
    long getLong();

    @Override // com.reandroid.arsc.item.LongReference
    void set(long j);

    @Override // com.reandroid.arsc.item.IntegerReference
    default int get() {
        long j = getLong();
        int i = (int) j;
        if ((i & 4294967295L) != j) {
            return 0;
        }
        return i;
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    default void set(int i) {
        set(i);
    }
}
