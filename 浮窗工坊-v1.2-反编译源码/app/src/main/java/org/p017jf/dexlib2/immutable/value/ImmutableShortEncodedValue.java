package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseShortEncodedValue;
import org.p017jf.dexlib2.iface.value.ShortEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableShortEncodedValue extends BaseShortEncodedValue implements ImmutableEncodedValue {
    protected final short value;

    public ImmutableShortEncodedValue(short s) {
        this.value = s;
    }

    /* renamed from: of */
    public static ImmutableShortEncodedValue m350of(ShortEncodedValue shortEncodedValue) {
        if (shortEncodedValue instanceof ImmutableShortEncodedValue) {
            return (ImmutableShortEncodedValue) shortEncodedValue;
        }
        return new ImmutableShortEncodedValue(shortEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.ShortEncodedValue
    public short getValue() {
        return this.value;
    }
}
