package com.reandroid.dex.base;

import com.reandroid.arsc.item.IntegerReference;

/* loaded from: classes2.dex */
public interface IntegerPair {
    IntegerReference getFirst();

    IntegerReference getSecond();

    /* renamed from: of */
    static IntegerPair m109of(final IntegerReference integerReference, final IntegerReference integerReference2) {
        return new IntegerPair() { // from class: com.reandroid.dex.base.IntegerPair.1
            @Override // com.reandroid.dex.base.IntegerPair
            public IntegerReference getFirst() {
                return IntegerReference.this;
            }

            @Override // com.reandroid.dex.base.IntegerPair
            public IntegerReference getSecond() {
                return integerReference2;
            }

            public String toString() {
                return "(" + getFirst() + ", " + getSecond() + ")";
            }
        };
    }
}
