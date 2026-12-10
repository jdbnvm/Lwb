package org.p017jf.dexlib2.dexbacked.reference;

import org.p017jf.dexlib2.base.reference.BaseTypeReference;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.iface.reference.Reference;

/* loaded from: classes3.dex */
public class DexBackedTypeReference extends BaseTypeReference {
    public final DexBackedDexFile dexFile;
    public final int typeIndex;

    public int getSize() {
        return 4;
    }

    public DexBackedTypeReference(DexBackedDexFile dexBackedDexFile, int i) {
        this.dexFile = dexBackedDexFile;
        this.typeIndex = i;
    }

    @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
    public String getType() {
        return this.dexFile.getTypeSection().get(this.typeIndex);
    }

    @Override // org.p017jf.dexlib2.base.reference.BaseReference, org.p017jf.dexlib2.iface.reference.Reference
    public void validateReference() throws Reference.InvalidReferenceException {
        int i = this.typeIndex;
        if (i < 0 || i >= this.dexFile.getTypeSection().size()) {
            throw new Reference.InvalidReferenceException("type@" + this.typeIndex);
        }
    }
}
