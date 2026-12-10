package org.p017jf.dexlib2.immutable.reference;

import org.p017jf.dexlib2.iface.reference.CallSiteReference;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodProtoReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.dexlib2.iface.reference.StringReference;
import org.p017jf.dexlib2.iface.reference.TypeReference;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class ImmutableReferenceFactory {
    /* renamed from: of */
    public static ImmutableReference m332of(Reference reference) {
        if (reference instanceof StringReference) {
            return ImmutableStringReference.m333of((StringReference) reference);
        }
        if (reference instanceof TypeReference) {
            return ImmutableTypeReference.m334of((TypeReference) reference);
        }
        if (reference instanceof FieldReference) {
            return ImmutableFieldReference.m327of((FieldReference) reference);
        }
        if (reference instanceof MethodReference) {
            return ImmutableMethodReference.m330of((MethodReference) reference);
        }
        if (reference instanceof MethodProtoReference) {
            return ImmutableMethodProtoReference.m329of((MethodProtoReference) reference);
        }
        if (reference instanceof CallSiteReference) {
            return ImmutableCallSiteReference.m326of((CallSiteReference) reference);
        }
        if (reference instanceof MethodHandleReference) {
            return ImmutableMethodHandleReference.m328of((MethodHandleReference) reference);
        }
        throw new ExceptionWithContext("Invalid reference type", new Object[0]);
    }

    /* renamed from: of */
    public static ImmutableReference m331of(int i, Reference reference) {
        switch (i) {
            case 0:
                return ImmutableStringReference.m333of((StringReference) reference);
            case 1:
                return ImmutableTypeReference.m334of((TypeReference) reference);
            case 2:
                return ImmutableFieldReference.m327of((FieldReference) reference);
            case 3:
                return ImmutableMethodReference.m330of((MethodReference) reference);
            case 4:
                return ImmutableMethodProtoReference.m329of((MethodProtoReference) reference);
            case 5:
                return ImmutableCallSiteReference.m326of((CallSiteReference) reference);
            case 6:
                return ImmutableMethodHandleReference.m328of((MethodHandleReference) reference);
            default:
                throw new ExceptionWithContext("Invalid reference type: %d", Integer.valueOf(i));
        }
    }
}
