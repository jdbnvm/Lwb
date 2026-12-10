package org.p017jf.dexlib2.immutable.instruction;

import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction10x;

/* loaded from: classes3.dex */
public class ImmutableInstruction10x extends ImmutableInstruction implements Instruction10x {
    public static final Format FORMAT = Format.Format10x;

    public ImmutableInstruction10x(Opcode opcode) {
        super(opcode);
    }

    /* renamed from: of */
    public static ImmutableInstruction10x m290of(Instruction10x instruction10x) {
        if (instruction10x instanceof ImmutableInstruction10x) {
            return (ImmutableInstruction10x) instruction10x;
        }
        return new ImmutableInstruction10x(instruction10x.getOpcode());
    }

    @Override // org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction
    public Format getFormat() {
        return FORMAT;
    }
}
