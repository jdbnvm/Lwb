package org.p017jf.dexlib2.dexbacked.instruction;

import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction11n;
import org.p017jf.util.NibbleUtils;

/* loaded from: classes3.dex */
public class DexBackedInstruction11n extends DexBackedInstruction implements Instruction11n {
    public DexBackedInstruction11n(DexBackedDexFile dexBackedDexFile, Opcode opcode, int i) {
        super(dexBackedDexFile, opcode, i);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction
    public int getRegisterA() {
        return NibbleUtils.extractLowUnsignedNibble(this.dexFile.getDataBuffer().readByte(this.instructionStart + 1));
    }

    @Override // org.p017jf.dexlib2.iface.instruction.NarrowLiteralInstruction
    public int getNarrowLiteral() {
        return NibbleUtils.extractHighSignedNibble(this.dexFile.getDataBuffer().readByte(this.instructionStart + 1));
    }

    @Override // org.p017jf.dexlib2.iface.instruction.WideLiteralInstruction
    public long getWideLiteral() {
        return getNarrowLiteral();
    }
}
