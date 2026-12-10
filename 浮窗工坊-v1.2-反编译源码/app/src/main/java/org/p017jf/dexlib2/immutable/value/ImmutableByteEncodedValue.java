package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseByteEncodedValue;
import org.p017jf.dexlib2.iface.value.ByteEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableByteEncodedValue extends BaseByteEncodedValue implements ImmutableEncodedValue {
    protected final byte value;

    public ImmutableByteEncodedValue(byte b) {
        this.value = b;
    }

    /* renamed from: of */
    public static ImmutableByteEncodedValue m338of(ByteEncodedValue byteEncodedValue) {
        if (byteEncodedValue instanceof ImmutableByteEncodedValue) {
            return (ImmutableByteEncodedValue) byteEncodedValue;
        }
        return new ImmutableByteEncodedValue(byteEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.ByteEncodedValue
    public byte getValue() {
        return this.value;
    }
}
