package org.p017jf.dexlib2.base.value;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.iface.value.FloatEncodedValue;

/* loaded from: classes3.dex */
public abstract class BaseFloatEncodedValue implements FloatEncodedValue {
    @Override // org.p017jf.dexlib2.iface.value.EncodedValue
    public int getValueType() {
        return 16;
    }

    @Override // org.p017jf.dexlib2.iface.value.FloatEncodedValue
    public int hashCode() {
        return Float.floatToRawIntBits(getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.FloatEncodedValue
    public boolean equals(Object obj) {
        return obj != null && (obj instanceof FloatEncodedValue) && Float.floatToRawIntBits(getValue()) == Float.floatToRawIntBits(((FloatEncodedValue) obj).getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.FloatEncodedValue, java.lang.Comparable
    public int compareTo(EncodedValue encodedValue) {
        int compare = Integer.compare(getValueType(), encodedValue.getValueType());
        return compare != 0 ? compare : Float.compare(getValue(), ((FloatEncodedValue) encodedValue).getValue());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getEncodedValue(this);
    }
}
