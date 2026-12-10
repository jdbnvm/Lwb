package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseDoubleEncodedValue;
import org.p017jf.dexlib2.iface.value.DoubleEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableDoubleEncodedValue extends BaseDoubleEncodedValue implements ImmutableEncodedValue {
    protected final double value;

    public ImmutableDoubleEncodedValue(double d) {
        this.value = d;
    }

    /* renamed from: of */
    public static ImmutableDoubleEncodedValue m340of(DoubleEncodedValue doubleEncodedValue) {
        if (doubleEncodedValue instanceof ImmutableDoubleEncodedValue) {
            return (ImmutableDoubleEncodedValue) doubleEncodedValue;
        }
        return new ImmutableDoubleEncodedValue(doubleEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.DoubleEncodedValue
    public double getValue() {
        return this.value;
    }
}
