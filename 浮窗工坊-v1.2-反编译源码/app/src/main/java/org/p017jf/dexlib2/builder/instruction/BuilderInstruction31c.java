package org.p017jf.dexlib2.builder.instruction;

import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.builder.BuilderInstruction;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction31c;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.dexlib2.util.Preconditions;

/* loaded from: classes3.dex */
public class BuilderInstruction31c extends BuilderInstruction implements Instruction31c {
    public static final Format FORMAT = Format.Format31c;
    protected final Reference reference;
    protected final int registerA;

    public BuilderInstruction31c(Opcode opcode, int i, Reference reference) {
        super(opcode);
        this.registerA = Preconditions.checkByteRegister(i);
        this.reference = reference;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction
    public int getRegisterA() {
        return this.registerA;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.ReferenceInstruction
    public Reference getReference() {
        return this.reference;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.ReferenceInstruction
    public int getReferenceType() {
        return this.opcode.referenceType;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction
    public Format getFormat() {
        return FORMAT;
    }
}
