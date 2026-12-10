package org.p017jf.dexlib2.dexbacked.reference;

import java.util.List;
import org.p017jf.dexlib2.base.reference.BaseMethodReference;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.util.FixedSizeList;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.util.collection.EmptyList;

/* loaded from: classes3.dex */
public class DexBackedMethodReference extends BaseMethodReference {
    public final DexBackedDexFile dexFile;
    private final int methodIndex;
    private int protoIdItemOffset;

    public int getSize() {
        return 8;
    }

    public DexBackedMethodReference(DexBackedDexFile dexBackedDexFile, int i) {
        this.dexFile = dexBackedDexFile;
        this.methodIndex = i;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public String getDefiningClass() {
        return this.dexFile.getTypeSection().get(this.dexFile.getBuffer().readUshort(this.dexFile.getMethodSection().getOffset(this.methodIndex)));
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public String getName() {
        return this.dexFile.getStringSection().get(this.dexFile.getBuffer().readSmallUint(this.dexFile.getMethodSection().getOffset(this.methodIndex) + 4));
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference
    public List<String> getParameterTypes() {
        int readSmallUint = this.dexFile.getBuffer().readSmallUint(getProtoIdItemOffset() + 8);
        if (readSmallUint > 0) {
            final int readSmallUint2 = this.dexFile.getDataBuffer().readSmallUint(readSmallUint);
            final int i = readSmallUint + 4;
            return new FixedSizeList<String>() { // from class: org.jf.dexlib2.dexbacked.reference.DexBackedMethodReference.1
                @Override // org.p017jf.dexlib2.dexbacked.util.FixedSizeList
                public String readItem(int i2) {
                    return DexBackedMethodReference.this.dexFile.getTypeSection().get(DexBackedMethodReference.this.dexFile.getDataBuffer().readUshort(i + (i2 << 1)));
                }

                @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
                public int size() {
                    return readSmallUint2;
                }
            };
        }
        return EmptyList.m367of();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method
    public String getReturnType() {
        return this.dexFile.getTypeSection().get(this.dexFile.getBuffer().readSmallUint(getProtoIdItemOffset() + 4));
    }

    private int getProtoIdItemOffset() {
        int i = this.protoIdItemOffset;
        if (i != 0) {
            return i;
        }
        int offset = this.dexFile.getProtoSection().getOffset(this.dexFile.getBuffer().readUshort(this.dexFile.getMethodSection().getOffset(this.methodIndex) + 2));
        this.protoIdItemOffset = offset;
        return offset;
    }

    @Override // org.p017jf.dexlib2.base.reference.BaseReference, org.p017jf.dexlib2.iface.reference.Reference
    public void validateReference() throws Reference.InvalidReferenceException {
        int i = this.methodIndex;
        if (i < 0 || i >= this.dexFile.getMethodSection().size()) {
            throw new Reference.InvalidReferenceException("method@" + this.methodIndex);
        }
    }
}
