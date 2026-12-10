package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseTypeEncodedValue;
import org.p017jf.dexlib2.iface.value.TypeEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableTypeEncodedValue extends BaseTypeEncodedValue implements ImmutableEncodedValue {
    protected final String value;

    public ImmutableTypeEncodedValue(String str) {
        this.value = str;
    }

    /* renamed from: of */
    public static ImmutableTypeEncodedValue m352of(TypeEncodedValue typeEncodedValue) {
        if (typeEncodedValue instanceof ImmutableTypeEncodedValue) {
            return (ImmutableTypeEncodedValue) typeEncodedValue;
        }
        return new ImmutableTypeEncodedValue(typeEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.TypeEncodedValue
    public String getValue() {
        return this.value;
    }
}
