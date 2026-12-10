package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseEnumEncodedValue;
import org.p017jf.dexlib2.iface.value.EnumEncodedValue;
import org.p017jf.dexlib2.immutable.reference.ImmutableFieldReference;

/* loaded from: classes3.dex */
public class ImmutableEnumEncodedValue extends BaseEnumEncodedValue implements ImmutableEncodedValue {
    protected final ImmutableFieldReference value;

    public ImmutableEnumEncodedValue(ImmutableFieldReference immutableFieldReference) {
        this.value = immutableFieldReference;
    }

    /* renamed from: of */
    public static ImmutableEnumEncodedValue m342of(EnumEncodedValue enumEncodedValue) {
        if (enumEncodedValue instanceof ImmutableEnumEncodedValue) {
            return (ImmutableEnumEncodedValue) enumEncodedValue;
        }
        return new ImmutableEnumEncodedValue(ImmutableFieldReference.m327of(enumEncodedValue.getValue()));
    }

    @Override // org.p017jf.dexlib2.iface.value.EnumEncodedValue
    public ImmutableFieldReference getValue() {
        return this.value;
    }
}
