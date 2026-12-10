package org.p017jf.dexlib2.iface.reference;

import java.util.List;
import org.p017jf.dexlib2.iface.value.EncodedValue;

/* loaded from: classes3.dex */
public interface CallSiteReference extends Reference, Comparable<CallSiteReference> {
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // java.lang.Comparable
    int compareTo(CallSiteReference callSiteReference);

    boolean equals(Object obj);

    List<? extends EncodedValue> getExtraArguments();

    MethodHandleReference getMethodHandle();

    String getMethodName();

    MethodProtoReference getMethodProto();

    String getName();

    int hashCode();
}
