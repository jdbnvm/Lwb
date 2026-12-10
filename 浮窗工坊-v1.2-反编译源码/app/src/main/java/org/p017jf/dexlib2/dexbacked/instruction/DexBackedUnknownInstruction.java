package org.p017jf.dexlib2.dexbacked.instruction;

import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.iface.instruction.formats.UnknownInstruction;

/* loaded from: classes3.dex */
public class DexBackedUnknownInstruction extends DexBackedInstruction implements UnknownInstruction {
    public DexBackedUnknownInstruction(DexBackedDexFile dexBackedDexFile, int i) {
        super(dexBackedDexFile, Opcode.NOP, i);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.formats.UnknownInstruction
    public int getOriginalOpcode() {
        int readUbyte = this.dexFile.getDataBuffer().readUbyte(this.instructionStart);
        return readUbyte == 0 ? this.dexFile.getDataBuffer().readUshort(this.instructionStart) : readUbyte;
    }
}
