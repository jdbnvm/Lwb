package org.p017jf.dexlib2.dexbacked.instruction;

import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction21lh;

/* loaded from: classes3.dex */
public class DexBackedInstruction21lh extends DexBackedInstruction implements Instruction21lh {
    public DexBackedInstruction21lh(DexBackedDexFile dexBackedDexFile, Opcode opcode, int i) {
        super(dexBackedDexFile, opcode, i);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction
    public int getRegisterA() {
        return this.dexFile.getDataBuffer().readUbyte(this.instructionStart + 1);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.WideLiteralInstruction
    public long getWideLiteral() {
        return getHatLiteral() << 48;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.HatLiteralInstruction
    public short getHatLiteral() {
        return (short) this.dexFile.getDataBuffer().readShort(this.instructionStart + 2);
    }
}
