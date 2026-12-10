package org.p017jf.dexlib2.immutable.instruction;

import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction30t;

/* loaded from: classes3.dex */
public class ImmutableInstruction30t extends ImmutableInstruction implements Instruction30t {
    public static final Format FORMAT = Format.Format30t;
    protected final int codeOffset;

    public ImmutableInstruction30t(Opcode opcode, int i) {
        super(opcode);
        this.codeOffset = i;
    }

    /* renamed from: of */
    public static ImmutableInstruction30t m308of(Instruction30t instruction30t) {
        if (instruction30t instanceof ImmutableInstruction30t) {
            return (ImmutableInstruction30t) instruction30t;
        }
        return new ImmutableInstruction30t(instruction30t.getOpcode(), instruction30t.getCodeOffset());
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OffsetInstruction
    public int getCodeOffset() {
        return this.codeOffset;
    }

    @Override // org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction
    public Format getFormat() {
        return FORMAT;
    }
}
