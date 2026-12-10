package org.p017jf.dexlib2.base.reference;

import org.p017jf.dexlib2.formatter.DexFormatter;
import org.p017jf.dexlib2.iface.reference.CallSiteReference;
import org.p017jf.util.CollectionUtils;

/* loaded from: classes3.dex */
public abstract class BaseCallSiteReference extends BaseReference implements CallSiteReference {
    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference, java.lang.Comparable
    public int compareTo(CallSiteReference callSiteReference) {
        if (callSiteReference == this) {
            return 0;
        }
        int compareTo = getMethodHandle().compareTo(callSiteReference.getMethodHandle());
        if (compareTo != 0) {
            return compareTo;
        }
        int compareAsList = CollectionUtils.compareAsList(getExtraArguments(), callSiteReference.getExtraArguments());
        if (compareAsList != 0) {
            return compareAsList;
        }
        int compareTo2 = getMethodName().compareTo(callSiteReference.getMethodName());
        return compareTo2 != 0 ? compareTo2 : getMethodProto().compareTo(callSiteReference.getMethodProto());
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public int hashCode() {
        return (((((((getName().hashCode() * 31) + getMethodHandle().hashCode()) * 31) + getMethodName().hashCode()) * 31) + getMethodProto().hashCode()) * 31) + getExtraArguments().hashCode();
    }

    @Override // org.p017jf.dexlib2.iface.reference.CallSiteReference
    public boolean equals(Object obj) {
        if (obj instanceof CallSiteReference) {
            CallSiteReference callSiteReference = (CallSiteReference) obj;
            if (getMethodHandle().equals(callSiteReference.getMethodHandle()) && getMethodName().equals(callSiteReference.getMethodName()) && getMethodProto().equals(callSiteReference.getMethodProto()) && getExtraArguments().equals(callSiteReference.getExtraArguments())) {
                return true;
            }
        }
        return false;
    }

    public String toString() {
        return DexFormatter.INSTANCE.getCallSite(this);
    }
}
