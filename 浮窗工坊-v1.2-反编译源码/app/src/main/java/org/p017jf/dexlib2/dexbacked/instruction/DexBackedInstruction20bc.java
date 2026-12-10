package org.p017jf.dexlib2.dexbacked.instruction;

import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.ReferenceType;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.reference.DexBackedReference;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction20bc;
import org.p017jf.dexlib2.iface.reference.Reference;

/* loaded from: classes3.dex */
public class DexBackedInstruction20bc extends DexBackedInstruction implements Instruction20bc {
    public DexBackedInstruction20bc(DexBackedDexFile dexBackedDexFile, Opcode opcode, int i) {
        super(dexBackedDexFile, opcode, i);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.VerificationErrorInstruction
    public int getVerificationError() {
        return this.dexFile.getDataBuffer().readUbyte(this.instructionStart + 1) & 63;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.ReferenceInstruction
    public Reference getReference() {
        final int readUshort = this.dexFile.getDataBuffer().readUshort(this.instructionStart + 2);
        try {
            return DexBackedReference.makeReference(this.dexFile, getReferenceType(), readUshort);
        } catch (ReferenceType.InvalidReferenceTypeException e) {
            return new Reference() { // from class: org.jf.dexlib2.dexbacked.instruction.DexBackedInstruction20bc.1
                @Override // org.p017jf.dexlib2.iface.reference.Reference
                public void validateReference() throws Reference.InvalidReferenceException {
                    throw new Reference.InvalidReferenceException(String.format("%d@%d", Integer.valueOf(e.getReferenceType()), Integer.valueOf(readUshort)), e);
                }
            };
        }
    }

    @Override // org.p017jf.dexlib2.iface.instruction.ReferenceInstruction
    public int getReferenceType() {
        int readUbyte = (this.dexFile.getDataBuffer().readUbyte(this.instructionStart + 1) >>> 6) + 1;
        ReferenceType.validateReferenceType(readUbyte);
        return readUbyte;
    }
}
