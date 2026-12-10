package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseStringEncodedValue;
import org.p017jf.dexlib2.iface.value.StringEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableStringEncodedValue extends BaseStringEncodedValue implements ImmutableEncodedValue {
    protected final String value;

    public ImmutableStringEncodedValue(String str) {
        this.value = str;
    }

    /* renamed from: of */
    public static ImmutableStringEncodedValue m351of(StringEncodedValue stringEncodedValue) {
        if (stringEncodedValue instanceof ImmutableStringEncodedValue) {
            return (ImmutableStringEncodedValue) stringEncodedValue;
        }
        return new ImmutableStringEncodedValue(stringEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.StringEncodedValue
    public String getValue() {
        return this.value;
    }
}
