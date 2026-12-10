package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseBooleanEncodedValue;
import org.p017jf.dexlib2.iface.value.BooleanEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableBooleanEncodedValue extends BaseBooleanEncodedValue implements ImmutableEncodedValue {
    protected final boolean value;
    public static final ImmutableBooleanEncodedValue TRUE_VALUE = new ImmutableBooleanEncodedValue(true);
    public static final ImmutableBooleanEncodedValue FALSE_VALUE = new ImmutableBooleanEncodedValue(false);

    private ImmutableBooleanEncodedValue(boolean z) {
        this.value = z;
    }

    public static ImmutableBooleanEncodedValue forBoolean(boolean z) {
        return z ? TRUE_VALUE : FALSE_VALUE;
    }

    /* renamed from: of */
    public static ImmutableBooleanEncodedValue m337of(BooleanEncodedValue booleanEncodedValue) {
        return forBoolean(booleanEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.BooleanEncodedValue
    public boolean getValue() {
        return this.value;
    }
}
