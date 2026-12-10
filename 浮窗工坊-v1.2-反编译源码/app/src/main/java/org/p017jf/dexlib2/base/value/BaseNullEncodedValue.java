package org.p017jf.dexlib2.base.value;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.value.EncodedValue;
import org.p017jf.dexlib2.iface.value.NullEncodedValue;

/* loaded from: classes3.dex */
public abstract class BaseNullEncodedValue implements NullEncodedValue {
    @Override // org.p017jf.dexlib2.iface.value.EncodedValue
    public int getValueType() {
        return 30;
    }

    @Override // org.p017jf.dexlib2.iface.value.NullEncodedValue
    public int hashCode() {
        return 0;
    }

    @Override // org.p017jf.dexlib2.iface.value.NullEncodedValue
    public boolean equals(Object obj) {
        return obj instanceof NullEncodedValue;
    }

    @Override // org.p017jf.dexlib2.iface.value.NullEncodedValue, java.lang.Comparable
    public int compareTo(EncodedValue encodedValue) {
        return Integer.compare(getValueType(), encodedValue.getValueType());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getEncodedValue(this);
    }
}
