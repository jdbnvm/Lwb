package org.p017jf.dexlib2.base.reference;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.util.CharSequenceUtils;
import org.p017jf.util.CollectionUtils;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public abstract class BaseMethodReference extends BaseReference implements MethodReference {
    @Override // org.p017jf.dexlib2.iface.reference.MethodReference
    public int hashCode() {
        return (((((getDefiningClass().hashCode() * 31) + getReturnType().hashCode()) * 31) + getName().hashCode()) * 31) + getParameterTypes().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference
    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof MethodReference)) {
            MethodReference methodReference = (MethodReference) obj;
            if (getDefiningClass().equals(methodReference.getDefiningClass()) && getName().equals(methodReference.getName()) && getReturnType().equals(methodReference.getReturnType()) && CharSequenceUtils.listEquals(getParameterTypes(), methodReference.getParameterTypes())) {
                return true;
            }
        }
        return false;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, java.lang.Comparable
    public int compareTo(MethodReference methodReference) {
        int compareTo = getDefiningClass().compareTo(methodReference.getDefiningClass());
        if (compareTo != 0) {
            return compareTo;
        }
        int compareTo2 = getName().compareTo(methodReference.getName());
        if (compareTo2 != 0) {
            return compareTo2;
        }
        int compareTo3 = getReturnType().compareTo(methodReference.getReturnType());
        return compareTo3 != 0 ? compareTo3 : CollectionUtils.compareAsIterable(ListUtil.toStringComparator(), getParameterTypes(), methodReference.getParameterTypes());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getMethodDescriptor(this);
    }
}
