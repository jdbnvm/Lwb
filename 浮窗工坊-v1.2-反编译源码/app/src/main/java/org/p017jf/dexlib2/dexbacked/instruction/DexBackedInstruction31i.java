package org.p017jf.dexlib2.dexbacked.instruction;

import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction31i;

/* loaded from: classes3.dex */
public class DexBackedInstruction31i extends DexBackedInstruction implements Instruction31i {
    public DexBackedInstruction31i(DexBackedDexFile dexBackedDexFile, Opcode opcode, int i) {
        super(dexBackedDexFile, opcode, i);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction
    public int getRegisterA() {
        return this.dexFile.getDataBuffer().readUbyte(this.instructionStart + 1);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.NarrowLiteralInstruction
    public int getNarrowLiteral() {
        return this.dexFile.getDataBuffer().readInt(this.instructionStart + 2);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.WideLiteralInstruction
    public long getWideLiteral() {
        return getNarrowLiteral();
    }
}
