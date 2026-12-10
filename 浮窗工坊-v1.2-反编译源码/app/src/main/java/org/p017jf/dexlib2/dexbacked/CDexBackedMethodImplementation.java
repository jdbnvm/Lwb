package org.p017jf.dexlib2.dexbacked;

import org.p017jf.dexlib2.dexbacked.raw.CodeItem;

/* loaded from: classes3.dex */
public class CDexBackedMethodImplementation extends DexBackedMethodImplementation {
    public CDexBackedMethodImplementation(DexBackedDexFile dexBackedDexFile, DexBackedMethod dexBackedMethod, int i) {
        super(dexBackedDexFile, dexBackedMethod, i);
    }

    public int getInsCount() {
        int readUshort = (this.dexFile.getDataBuffer().readUshort(this.codeOffset) >> CodeItem.CDEX_INS_COUNT_SHIFT) & 15;
        if ((getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_INS_COUNT) == 0) {
            return readUshort;
        }
        int i = (getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE) != 0 ? 3 : 1;
        if ((getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_REGISTER_COUNT) != 0) {
            i++;
        }
        return readUshort + this.dexFile.getDataBuffer().readUshort(this.codeOffset - (i << 1));
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedMethodImplementation, org.p017jf.dexlib2.iface.MethodImplementation
    public int getRegisterCount() {
        int readUshort = ((this.dexFile.getDataBuffer().readUshort(this.codeOffset) >> CodeItem.CDEX_REGISTER_COUNT_SHIFT) & 15) + getInsCount();
        if ((getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_REGISTER_COUNT) != 0) {
            return readUshort + this.dexFile.getDataBuffer().readUshort(this.codeOffset - (((getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE) > 0 ? 3 : 1) << 1));
        }
        return readUshort;
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedMethodImplementation
    protected int getInstructionsSize() {
        int readUshort = this.dexFile.getDataBuffer().readUshort(this.codeOffset + CodeItem.CDEX_INSTRUCTIONS_SIZE_AND_PREHEADER_FLAGS_OFFSET) >> CodeItem.CDEX_INSTRUCTIONS_SIZE_SHIFT;
        return (getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE) != 0 ? readUshort + this.dexFile.getDataBuffer().readUshort(this.codeOffset - 2) + (this.dexFile.getDataBuffer().readUshort(this.codeOffset - 4) << 16) : readUshort;
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedMethodImplementation
    protected int getInstructionsStartOffset() {
        return this.codeOffset + 4;
    }

    private int getPreheaderFlags() {
        return this.dexFile.getDataBuffer().readUshort(this.codeOffset + CodeItem.CDEX_INSTRUCTIONS_SIZE_AND_PREHEADER_FLAGS_OFFSET) & CodeItem.CDEX_PREHEADER_FLAGS_MASK;
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedMethodImplementation
    protected int getTriesSize() {
        int readUshort = (this.dexFile.getDataBuffer().readUshort(this.codeOffset) >> CodeItem.CDEX_TRIES_SIZE_SHIFT) & 15;
        if ((getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_TRIES_COUNT) == 0) {
            return readUshort;
        }
        int bitCount = Integer.bitCount(getPreheaderFlags());
        if ((getPreheaderFlags() & CodeItem.CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE) != 0) {
            bitCount++;
        }
        return readUshort + this.dexFile.getDataBuffer().readUshort(this.codeOffset - (bitCount << 1));
    }

    @Override // org.p017jf.dexlib2.dexbacked.DexBackedMethodImplementation
    protected int getDebugOffset() {
        CDexBackedDexFile cDexBackedDexFile = (CDexBackedDexFile) this.dexFile;
        int i = (this.method.methodIndex / 16) << 2;
        int i2 = this.method.methodIndex % 16;
        int debugInfoOffsetsPos = cDexBackedDexFile.getDebugInfoOffsetsPos();
        DexReader<? extends DexBuffer> readerAt = cDexBackedDexFile.getDataBuffer().readerAt(debugInfoOffsetsPos + cDexBackedDexFile.getDataBuffer().readSmallUint(cDexBackedDexFile.getDebugInfoOffsetsTableOffset() + debugInfoOffsetsPos + i));
        int readUbyte = (readerAt.readUbyte() << 8) + readerAt.readUbyte();
        if (((1 << i2) & readUbyte) == 0) {
            return 0;
        }
        int bitCount = Integer.bitCount(readUbyte & (65535 >> (16 - i2)));
        int debugInfoBase = cDexBackedDexFile.getDebugInfoBase();
        for (int i3 = 0; i3 < bitCount; i3++) {
            debugInfoBase += readerAt.readBigUleb128();
        }
        return debugInfoBase + readerAt.readBigUleb128();
    }
}
