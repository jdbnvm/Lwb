package org.p017jf.dexlib2.writer;

import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;

/* loaded from: classes3.dex */
public interface MethodHandleSection<MethodHandleKey extends MethodHandleReference, FieldRefKey extends FieldReference, MethodRefKey extends MethodReference> extends IndexSection<MethodHandleKey> {
    FieldRefKey getFieldReference(MethodHandleKey methodhandlekey);

    MethodRefKey getMethodReference(MethodHandleKey methodhandlekey);
}
