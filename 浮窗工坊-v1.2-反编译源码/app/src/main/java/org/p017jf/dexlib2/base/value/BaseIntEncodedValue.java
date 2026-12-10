package org.p017jf.dexlib2.base.value;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.iface.value.IntEncodedValue;

/* loaded from: classes3.dex */
public abstract class BaseIntEncodedValue implements IntEncodedValue {
    @Override // org.p017jf.dexlib2.iface.value.EncodedValue
    public int getValueType() {
        return 4;
    }

    @Override // org.p017jf.dexlib2.iface.value.IntEncodedValue
    public int hashCode() {
        return getValue();
    }

    @Override // org.p017jf.dexlib2.iface.value.IntEncodedValue
    public boolean equals(Object obj) {
        return (obj instanceof IntEncodedValue) && getValue() == ((IntEncodedValue) obj).getValue();
    }

    @Override // org.p017jf.dexlib2.iface.value.IntEncodedValue, java.lang.Comparable
    public int compareTo(EncodedValue encodedValue) {
        int compare = Integer.compare(getValueType(), encodedValue.getValueType());
        return compare != 0 ? compare : Integer.compare(getValue(), ((IntEncodedValue) encodedValue).getValue());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getEncodedValue(this);
    }
}
