package org.p017jf.dexlib2.writer.builder;

import org.p017jf.dexlib2.base.reference.BaseMethodHandleReference;

/* loaded from: classes3.dex */
public class BuilderMethodHandleReference extends BaseMethodHandleReference implements BuilderReference {
    int index = -1;
    final BuilderReference memberReference;
    final int methodHandleType;

    public BuilderMethodHandleReference(int i, BuilderReference builderReference) {
        this.methodHandleType = i;
        this.memberReference = builderReference;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference
    public int getMethodHandleType() {
        return this.methodHandleType;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodHandleReference
    public BuilderReference getMemberReference() {
        return this.memberReference;
    }

    @Override // org.p017jf.dexlib2.writer.builder.BuilderReference
    public int getIndex() {
        return this.index;
    }

    @Override // org.p017jf.dexlib2.writer.builder.BuilderReference
    public void setIndex(int i) {
        this.index = i;
    }
}
