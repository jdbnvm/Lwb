package org.p017jf.dexlib2.iface.value;

import org.p017jf.dexlib2.iface.reference.FieldReference;

/* loaded from: classes3.dex */
public interface FieldEncodedValue extends EncodedValue {
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // java.lang.Comparable
    int compareTo(EncodedValue encodedValue);

    boolean equals(Object obj);

    FieldReference getValue();

    int hashCode();
}
