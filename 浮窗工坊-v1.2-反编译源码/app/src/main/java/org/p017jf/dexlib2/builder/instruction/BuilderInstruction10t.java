package org.p017jf.dexlib2.builder.instruction;

import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.builder.BuilderOffsetInstruction;
import org.p017jf.dexlib2.builder.Label;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction10t;

/* loaded from: classes3.dex */
public class BuilderInstruction10t extends BuilderOffsetInstruction implements Instruction10t {
    public static final Format FORMAT = Format.Format10t;

    public BuilderInstruction10t(Opcode opcode, Label label) {
        super(opcode, label);
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction
    public Format getFormat() {
        return FORMAT;
    }
}
