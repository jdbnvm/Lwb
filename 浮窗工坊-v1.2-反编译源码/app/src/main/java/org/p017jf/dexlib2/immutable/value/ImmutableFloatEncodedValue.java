package org.p017jf.dexlib2.immutable.value;

import org.p017jf.dexlib2.base.value.BaseFloatEncodedValue;
import org.p017jf.dexlib2.iface.value.FloatEncodedValue;

/* loaded from: classes3.dex */
public class ImmutableFloatEncodedValue extends BaseFloatEncodedValue implements ImmutableEncodedValue {
    protected final float value;

    public ImmutableFloatEncodedValue(float f) {
        this.value = f;
    }

    /* renamed from: of */
    public static ImmutableFloatEncodedValue m344of(FloatEncodedValue floatEncodedValue) {
        if (floatEncodedValue instanceof ImmutableFloatEncodedValue) {
            return (ImmutableFloatEncodedValue) floatEncodedValue;
        }
        return new ImmutableFloatEncodedValue(floatEncodedValue.getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.FloatEncodedValue
    public float getValue() {
        return this.value;
    }
}
