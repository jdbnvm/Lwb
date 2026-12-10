package org.p017jf.dexlib2.immutable.instruction;

import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction12x;
import org.p017jf.dexlib2.util.Preconditions;

/* loaded from: classes3.dex */
public class ImmutableInstruction12x extends ImmutableInstruction implements Instruction12x {
    public static final Format FORMAT = Format.Format12x;
    protected final int registerA;
    protected final int registerB;

    public ImmutableInstruction12x(Opcode opcode, int i, int i2) {
        super(opcode);
        this.registerA = Preconditions.checkNibbleRegister(i);
        this.registerB = Preconditions.checkNibbleRegister(i2);
    }

    /* renamed from: of */
    public static ImmutableInstruction12x m293of(Instruction12x instruction12x) {
        if (instruction12x instanceof ImmutableInstruction12x) {
            return (ImmutableInstruction12x) instruction12x;
        }
        return new ImmutableInstruction12x(instruction12x.getOpcode(), instruction12x.getRegisterA(), instruction12x.getRegisterB());
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction
    public int getRegisterA() {
        return this.registerA;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.TwoRegisterInstruction
    public int getRegisterB() {
        return this.registerB;
    }

    @Override // org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction
    public Format getFormat() {
        return FORMAT;
    }
}
