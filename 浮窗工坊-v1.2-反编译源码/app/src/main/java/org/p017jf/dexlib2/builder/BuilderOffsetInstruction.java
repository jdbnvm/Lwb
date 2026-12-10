package org.p017jf.dexlib2.builder;

import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.iface.instruction.OffsetInstruction;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public abstract class BuilderOffsetInstruction extends BuilderInstruction implements OffsetInstruction {
    protected final Label target;

    public BuilderOffsetInstruction(Opcode opcode, Label label) {
        super(opcode);
        this.target = label;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.OffsetInstruction
    public int getCodeOffset() {
        int internalGetCodeOffset = internalGetCodeOffset();
        if (getCodeUnits() == 1) {
            if (internalGetCodeOffset < -128 || internalGetCodeOffset > 127) {
                throw new ExceptionWithContext("Invalid instruction offset: %d. Offset must be in [-128, 127]", Integer.valueOf(internalGetCodeOffset));
            }
        } else if (getCodeUnits() == 2 && (internalGetCodeOffset < -32768 || internalGetCodeOffset > 32767)) {
            throw new ExceptionWithContext("Invalid instruction offset: %d. Offset must be in [-32768, 32767]", Integer.valueOf(internalGetCodeOffset));
        }
        return internalGetCodeOffset;
    }

    int internalGetCodeOffset() {
        return this.target.getCodeAddress() - getLocation().getCodeAddress();
    }

    public Label getTarget() {
        return this.target;
    }
}
