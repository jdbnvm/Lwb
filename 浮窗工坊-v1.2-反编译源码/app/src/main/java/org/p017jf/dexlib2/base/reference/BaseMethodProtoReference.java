package org.p017jf.dexlib2.base.reference;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.util.CharSequenceUtils;
import org.p017jf.util.CollectionUtils;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public abstract class BaseMethodProtoReference extends BaseReference implements MethodProtoReference {
    @Override // org.p017jf.dexlib2.iface.reference.MethodProtoReference
    public int hashCode() {
        return (getReturnType().hashCode() * 31) + getParameterTypes().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodProtoReference
    public boolean equals(Object obj) {
        if (obj instanceof MethodProtoReference) {
            MethodProtoReference methodProtoReference = (MethodProtoReference) obj;
            if (getReturnType().equals(methodProtoReference.getReturnType()) && CharSequenceUtils.listEquals(getParameterTypes(), methodProtoReference.getParameterTypes())) {
                return true;
            }
        }
        return false;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodProtoReference, java.lang.Comparable
    public int compareTo(MethodProtoReference methodProtoReference) {
        int compareTo = getReturnType().compareTo(methodProtoReference.getReturnType());
        return compareTo != 0 ? compareTo : CollectionUtils.compareAsIterable(ListUtil.toStringComparator(), getParameterTypes(), methodProtoReference.getParameterTypes());
    }

    public String toString() {
        return DexFormatter.INSTANCE.getMethodProtoDescriptor(this);
    }
}
