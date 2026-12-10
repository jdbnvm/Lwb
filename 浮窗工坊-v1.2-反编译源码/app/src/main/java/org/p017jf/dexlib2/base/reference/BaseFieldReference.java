package org.p017jf.dexlib2.base.reference;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.reference.FieldReference;

/* loaded from: classes3.dex */
public abstract class BaseFieldReference extends BaseReference implements FieldReference {
    @Override // org.p017jf.dexlib2.iface.reference.FieldReference
    public int hashCode() {
        return (((getDefiningClass().hashCode() * 31) + getType().hashCode()) * 31) + getName().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference
    public boolean equals(Object obj) {
        if (obj instanceof FieldReference) {
            FieldReference fieldReference = (FieldReference) obj;
            if (getDefiningClass().equals(fieldReference.getDefiningClass()) && getName().equals(fieldReference.getName()) && getType().equals(fieldReference.getType())) {
                return true;
            }
        }
        return false;
    }

    @Override // org.p017jf.dexlib2.iface.reference.FieldReference, java.lang.Comparable
    public int compareTo(FieldReference fieldReference) {
        int compareTo = getDefiningClass().compareTo(fieldReference.getDefiningClass());
        if (compareTo != 0) {
            return compareTo;
        }
        int compareTo2 = getName().compareTo(fieldReference.getName());
        return compareTo2 != 0 ? compareTo2 : getType().compareTo(fieldReference.getType());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getFieldDescriptor(this);
    }
}
