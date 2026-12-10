package org.p017jf.dexlib2.iface.debug;

import org.p017jf.dexlib2.iface.reference.StringReference;
import org.p017jf.dexlib2.iface.reference.TypeReference;

/* loaded from: classes3.dex */
public interface StartLocal extends DebugItem, LocalInfo {
    StringReference getNameReference();

    int getRegister();

    StringReference getSignatureReference();

    TypeReference getTypeReference();
}
