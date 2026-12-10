package org.p017jf.dexlib2.base.value;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.value.DoubleEncodedValue;
import org.p017jf.dexlib2.iface.value.EncodedValue;

/* loaded from: classes3.dex */
public abstract class BaseDoubleEncodedValue implements DoubleEncodedValue {
    @Override // org.p017jf.dexlib2.iface.value.EncodedValue
    public int getValueType() {
        return 17;
    }

    @Override // org.p017jf.dexlib2.iface.value.DoubleEncodedValue
    public int hashCode() {
        long doubleToRawLongBits = Double.doubleToRawLongBits(getValue());
        return (int) (doubleToRawLongBits ^ (doubleToRawLongBits >>> 32));
    }

    @Override // org.p017jf.dexlib2.iface.value.DoubleEncodedValue
    public boolean equals(Object obj) {
        return (obj instanceof DoubleEncodedValue) && Double.doubleToRawLongBits(getValue()) == Double.doubleToRawLongBits(((DoubleEncodedValue) obj).getValue());
    }

    @Override // org.p017jf.dexlib2.iface.value.DoubleEncodedValue, java.lang.Comparable
    public int compareTo(EncodedValue encodedValue) {
        int compare = Integer.compare(getValueType(), encodedValue.getValueType());
        return compare != 0 ? compare : Double.compare(getValue(), ((DoubleEncodedValue) encodedValue).getValue());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getEncodedValue(this);
    }
}
