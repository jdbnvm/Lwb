package org.p017jf.dexlib2.dexbacked.value;

import org.p017jf.dexlib2.base.value.BaseStringEncodedValue;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.DexReader;

/* loaded from: classes3.dex */
public class DexBackedStringEncodedValue extends BaseStringEncodedValue {
    public final DexBackedDexFile dexFile;
    private final int stringIndex;

    public DexBackedStringEncodedValue(DexBackedDexFile dexBackedDexFile, DexReader dexReader, int i) {
        this.dexFile = dexBackedDexFile;
        this.stringIndex = dexReader.readSizedSmallUint(i + 1);
    }

    @Override // org.p017jf.dexlib2.iface.value.StringEncodedValue
    public String getValue() {
        return this.dexFile.getStringSection().get(this.stringIndex);
    }
}
