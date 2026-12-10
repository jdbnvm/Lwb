package org.p017jf.dexlib2.base.value;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.iface.value.EnumEncodedValue;

/* loaded from: classes3.dex */
public abstract class BaseEnumEncodedValue implements EnumEncodedValue {
    @Override // org.p017jf.dexlib2.iface.value.EncodedValue
    public int getValueType() {
        return 27;
    }

    @Override // org.p017jf.dexlib2.iface.value.EnumEncodedValue
    public int hashCode() {
        return getValue().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.value.EnumEncodedValue
    public boolean equals(Object obj) {
        if (obj instanceof EnumEncodedValue) {
            return getValue().equals(((EnumEncodedValue) obj).getValue());
        }
        return false;
    }

    @Override // org.p017jf.dexlib2.iface.value.EnumEncodedValue, java.lang.Comparable
    public int compareTo(EncodedValue encodedValue) {
        int compare = Integer.compare(getValueType(), encodedValue.getValueType());
        return compare != 0 ? compare : getValue().compareTo(((EnumEncodedValue) encodedValue).getValue());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getEncodedValue(this);
    }
}
