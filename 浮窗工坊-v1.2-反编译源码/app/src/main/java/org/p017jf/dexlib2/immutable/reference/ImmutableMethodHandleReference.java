package org.p017jf.dexlib2.immutable.reference;

import org.p017jf.dexlib2.base.reference.BaseMethodHandleReference;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodHandleReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class ImmutableMethodHandleReference extends BaseMethodHandleReference implements ImmutableReference {
    protected final ImmutableReference memberReference;
    protected final int methodHandleType;

    public ImmutableMethodHandleReference(int i, ImmutableReference immutableReference) {
        this.methodHandleType = i;
        this.memberReference = immutableReference;
    }

    public ImmutableMethodHandleReference(int i, Reference reference) {
        this.methodHandleType = i;
        this.memberReference = ImmutableReferenceFactory.m332of(reference);
    }

    /* renamed from: of */
    public static ImmutableMethodHandleReference m328of(MethodHandleReference methodHandleReference) {
        ImmutableReference m327of;
        if (methodHandleReference instanceof ImmutableMethodHandleReference) {
            return (ImmutableMethodHandleReference) methodHandleReference;
        }
        int methodHandleType = methodHandleReference.getMethodHandleType();
        switch (methodHandleType) {
            case 0:
            case 1:
            case 2:
            case 3:
                m327of = ImmutableFieldReference.m327of((FieldReference) methodHandleReference.getMemberReference());
                break;
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
                m327of = ImmutableMethodReference.m330of((MethodReference) methodHandleReference.getMemberReference());
                break;
            default:
                throw new ExceptionWithContext("Invalid method handle type: %d", Integer.valueOf(methodHandleType));
        }
        return new ImmutableMethodHandleReference(methodHandleType, m327of);
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference
    public int getMethodHandleType() {
        return this.methodHandleType;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference
    public Reference getMemberReference() {
        return this.memberReference;
    }
}
