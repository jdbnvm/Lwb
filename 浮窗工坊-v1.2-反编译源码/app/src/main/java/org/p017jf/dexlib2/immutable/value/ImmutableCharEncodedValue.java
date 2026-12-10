package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseCharEncodedValue;
import org.p017jf.dexlib2.iface.value.CharEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableCharEncodedValue extends BaseCharEncodedValue implements ImmutableEncodedValue {
    protected final char value;

    public ImmutableCharEncodedValue(char c) {
        this.value = c;
    }

    /* renamed from: of */
    public static ImmutableCharEncodedValue m339of(CharEncodedValue charEncodedValue) {
        if (charEncodedValue instanceof ImmutableCharEncodedValue) {
            return (ImmutableCharEncodedValue) charEncodedValue;
        }
        return new ImmutableCharEncodedValue(charEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.CharEncodedValue
    public char getValue() {
        return this.value;
    }
}
