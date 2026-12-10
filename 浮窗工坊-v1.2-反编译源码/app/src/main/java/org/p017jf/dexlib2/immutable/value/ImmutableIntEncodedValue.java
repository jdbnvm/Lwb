package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseIntEncodedValue;
import org.p017jf.dexlib2.iface.value.IntEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableIntEncodedValue extends BaseIntEncodedValue implements ImmutableEncodedValue {
    protected final int value;

    public ImmutableIntEncodedValue(int i) {
        this.value = i;
    }

    /* renamed from: of */
    public static ImmutableIntEncodedValue m345of(IntEncodedValue intEncodedValue) {
        if (intEncodedValue instanceof ImmutableIntEncodedValue) {
            return (ImmutableIntEncodedValue) intEncodedValue;
        }
        return new ImmutableIntEncodedValue(intEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.IntEncodedValue
    public int getValue() {
        return this.value;
    }
}
