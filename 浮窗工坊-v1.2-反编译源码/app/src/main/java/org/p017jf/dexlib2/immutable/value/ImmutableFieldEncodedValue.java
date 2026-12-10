package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseFieldEncodedValue;
import org.p017jf.dexlib2.iface.value.FieldEncodedValue;
import org.p017jf.dexlib2.immutable.reference.ImmutableFieldReference;

/* loaded from: classes3.dex */
public class ImmutableFieldEncodedValue extends BaseFieldEncodedValue implements ImmutableEncodedValue {
    protected final ImmutableFieldReference value;

    public ImmutableFieldEncodedValue(ImmutableFieldReference immutableFieldReference) {
        this.value = immutableFieldReference;
    }

    /* renamed from: of */
    public static ImmutableFieldEncodedValue m343of(FieldEncodedValue fieldEncodedValue) {
        if (fieldEncodedValue instanceof ImmutableFieldEncodedValue) {
            return (ImmutableFieldEncodedValue) fieldEncodedValue;
        }
        return new ImmutableFieldEncodedValue(ImmutableFieldReference.m327of(fieldEncodedValue.getValue()));
    }

    @Override // org.p017jf.dexlib2.iface.value.FieldEncodedValue
    public ImmutableFieldReference getValue() {
        return this.value;
    }
}
