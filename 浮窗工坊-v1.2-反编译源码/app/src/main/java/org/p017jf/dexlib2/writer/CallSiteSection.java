package org.p017jf.dexlib2.writer;

import org.p017jf.dexlib2.iface.reference.CallSiteReference;

/* loaded from: classes3.dex */
public interface CallSiteSection<CallSiteKey extends CallSiteReference, EncodedArrayKey> extends IndexSection<CallSiteKey> {
    EncodedArrayKey getEncodedCallSite(CallSiteKey callsitekey);
}
