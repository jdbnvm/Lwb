package org.p017jf.dexlib2.dexbacked.value;

import org.p017jf.dexlib2.base.value.BaseMethodEncodedValue;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.DexReader;
import org.p017jf.dexlib2.dexbacked.reference.DexBackedMethodReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;

/* loaded from: classes3.dex */
public class DexBackedMethodEncodedValue extends BaseMethodEncodedValue {
    public final DexBackedDexFile dexFile;
    private final int methodIndex;

    public DexBackedMethodEncodedValue(DexBackedDexFile dexBackedDexFile, DexReader dexReader, int i) {
        this.dexFile = dexBackedDexFile;
        this.methodIndex = dexReader.readSizedSmallUint(i + 1);
    }

    @Override // org.p017jf.dexlib2.iface.value.MethodEncodedValue
    public MethodReference getValue() {
        return new DexBackedMethodReference(this.dexFile, this.methodIndex);
    }
}
