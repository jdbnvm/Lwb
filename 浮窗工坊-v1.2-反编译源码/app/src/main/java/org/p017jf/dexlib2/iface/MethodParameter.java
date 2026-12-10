package org.p017jf.dexlib2.iface;

import java.util.Set;
import org.p017jf.dexlib2.iface.debug.LocalInfo;
import org.p017jf.dexlib2.iface.reference.TypeReference;

/* loaded from: classes3.dex */
public interface MethodParameter extends TypeReference, LocalInfo {
    Set<? extends Annotation> getAnnotations();

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    String getName();

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    String getSignature();

    @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
    String getType();
}
