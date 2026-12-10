package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseMethodHandleEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodHandleEncodedValue;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodHandleReference;

/* loaded from: classes3.dex */
public class ImmutableMethodHandleEncodedValue extends BaseMethodHandleEncodedValue implements ImmutableEncodedValue {
    protected final ImmutableMethodHandleReference methodHandleReference;

    public ImmutableMethodHandleEncodedValue(ImmutableMethodHandleReference immutableMethodHandleReference) {
        this.methodHandleReference = immutableMethodHandleReference;
    }

    /* renamed from: of */
    public static ImmutableMethodHandleEncodedValue m348of(MethodHandleEncodedValue methodHandleEncodedValue) {
        if (methodHandleEncodedValue instanceof ImmutableMethodHandleEncodedValue) {
            return (ImmutableMethodHandleEncodedValue) methodHandleEncodedValue;
        }
        return new ImmutableMethodHandleEncodedValue(ImmutableMethodHandleReference.m328of(methodHandleEncodedValue.getValue()));
    }

    @Override // org.p017jf.dexlib2.iface.value.MethodHandleEncodedValue
    public ImmutableMethodHandleReference getValue() {
        return this.methodHandleReference;
    }
}
