package org.p017jf.dexlib2.dexbacked;

import java.io.UnsupportedEncodingException;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.dexbacked.raw.CdexHeaderItem;
import org.p017jf.dexlib2.util.DexUtil;

/* loaded from: classes3.dex */
public class CDexBackedDexFile extends DexBackedDexFile {
    public CDexBackedDexFile(Opcodes opcodes, byte[] bArr, int i, boolean z) {
        super(opcodes, bArr, i, z);
    }

    public CDexBackedDexFile(Opcodes opcodes, DexBuffer dexBuffer) {
        super(opcodes, dexBuffer);
    }

    public CDexBackedDexFile(Opcodes opcodes, byte[] bArr, int i) {
        super(opcodes, bArr, i);
    }

    public CDexBackedDexFile(Opcodes opcodes, byte[] bArr) {
        super(opcodes, bArr);
    }

    public static boolean isCdex(byte[] bArr, int i) {
        if (i + 4 > bArr.length) {
            return false;
        }
        try {
            byte[] bytes = "cdex".getBytes("US-ASCII");
            return bArr[i] == bytes[0] && bArr[i + 1] == bytes[1] && bArr[i + 2] == bytes[2] && bArr[i + 3] == bytes[3];
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedDexFile
    protected int getVersion(byte[] bArr, int i, boolean z) {
        if (z) {
            return DexUtil.verifyCdexHeader(bArr, i);
        }
        return CdexHeaderItem.getVersion(bArr, i);
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedDexFile
    protected Opcodes getDefaultOpcodes(int i) {
        return Opcodes.forApi(28);
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedDexFile
    public int getBaseDataOffset() {
        return getBuffer().readSmallUint(108);
    }

    public int getDebugInfoOffsetsPos() {
        return getBuffer().readSmallUint(116);
    }

    public int getDebugInfoOffsetsTableOffset() {
        return getBuffer().readSmallUint(120);
    }

    public int getDebugInfoBase() {
        return getBuffer().readSmallUint(124);
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedDexFile
    protected DexBackedMethodImplementation createMethodImplementation(DexBackedDexFile dexBackedDexFile, DexBackedMethod dexBackedMethod, int i) {
        return new CDexBackedMethodImplementation(dexBackedDexFile, dexBackedMethod, i);
    }
}
