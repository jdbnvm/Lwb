package org.p017jf.dexlib2.base.reference;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.iface.reference.Reference;

/* loaded from: classes3.dex */
public abstract class BaseMethodHandleReference extends BaseReference implements MethodHandleReference {
    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference
    public int hashCode() {
        return (getMethodHandleType() * 31) + getMemberReference().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference
    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof MethodHandleReference)) {
            MethodHandleReference methodHandleReference = (MethodHandleReference) obj;
            if (getMethodHandleType() == methodHandleReference.getMethodHandleType() && getMemberReference().equals(methodHandleReference.getMemberReference())) {
                return true;
            }
        }
        return false;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference, java.lang.Comparable
    public int compareTo(MethodHandleReference methodHandleReference) {
        int compare = Integer.compare(getMethodHandleType(), methodHandleReference.getMethodHandleType());
        if (compare != 0) {
            return compare;
        }
        Reference memberReference = getMemberReference();
        if (memberReference instanceof FieldReference) {
            if (methodHandleReference.getMemberReference() instanceof FieldReference) {
                return ((FieldReference) memberReference).compareTo((FieldReference) methodHandleReference.getMemberReference());
            }
            return -1;
        }
        if (methodHandleReference.getMemberReference() instanceof MethodReference) {
            return ((MethodReference) memberReference).compareTo((MethodReference) methodHandleReference.getMemberReference());
        }
        return 1;
    }

    public String toString() {
        return DexFormatter.INSTANCE.getMethodHandle(this);
    }
}
