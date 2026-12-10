package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseMethodEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodEncodedValue;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodReference;

/* loaded from: classes3.dex */
public class ImmutableMethodEncodedValue extends BaseMethodEncodedValue implements ImmutableEncodedValue {
    protected final ImmutableMethodReference value;

    public ImmutableMethodEncodedValue(ImmutableMethodReference immutableMethodReference) {
        this.value = immutableMethodReference;
    }

    /* renamed from: of */
    public static ImmutableMethodEncodedValue m347of(MethodEncodedValue methodEncodedValue) {
        if (methodEncodedValue instanceof ImmutableMethodEncodedValue) {
            return (ImmutableMethodEncodedValue) methodEncodedValue;
        }
        return new ImmutableMethodEncodedValue(ImmutableMethodReference.m330of(methodEncodedValue.getValue()));
    }

    @Override // org.p017jf.dexlib2.iface.value.MethodEncodedValue
    public ImmutableMethodReference getValue() {
        return this.value;
    }
}
