package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseMethodTypeEncodedValue;
import org.p017jf.dexlib2.iface.value.MethodTypeEncodedValue;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodProtoReference;

/* loaded from: classes3.dex */
public class ImmutableMethodTypeEncodedValue extends BaseMethodTypeEncodedValue implements ImmutableEncodedValue {
    protected final ImmutableMethodProtoReference methodProtoReference;

    public ImmutableMethodTypeEncodedValue(ImmutableMethodProtoReference immutableMethodProtoReference) {
        this.methodProtoReference = immutableMethodProtoReference;
    }

    /* renamed from: of */
    public static ImmutableMethodTypeEncodedValue m349of(MethodTypeEncodedValue methodTypeEncodedValue) {
        if (methodTypeEncodedValue instanceof ImmutableMethodTypeEncodedValue) {
            return (ImmutableMethodTypeEncodedValue) methodTypeEncodedValue;
        }
        return new ImmutableMethodTypeEncodedValue(ImmutableMethodProtoReference.m329of(methodTypeEncodedValue.getValue()));
    }

    @Override // org.p017jf.dexlib2.iface.value.MethodTypeEncodedValue
    public ImmutableMethodProtoReference getValue() {
        return this.methodProtoReference;
    }
}
