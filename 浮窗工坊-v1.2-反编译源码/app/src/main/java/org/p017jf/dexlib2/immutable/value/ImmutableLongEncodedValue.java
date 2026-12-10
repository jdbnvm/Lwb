package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseLongEncodedValue;
import org.p017jf.dexlib2.iface.value.LongEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableLongEncodedValue extends BaseLongEncodedValue implements ImmutableEncodedValue {
    protected final long value;

    public ImmutableLongEncodedValue(long j) {
        this.value = j;
    }

    /* renamed from: of */
    public static ImmutableLongEncodedValue m346of(LongEncodedValue longEncodedValue) {
        if (longEncodedValue instanceof ImmutableLongEncodedValue) {
            return (ImmutableLongEncodedValue) longEncodedValue;
        }
        return new ImmutableLongEncodedValue(longEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.LongEncodedValue
    public long getValue() {
        return this.value;
    }
}
