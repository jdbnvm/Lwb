package org.p017jf.baksmali.Adaptors.Format;

import java.io.IOException;
import org.p017jf.baksmali.Adaptors.MethodDefinition;
import org.p017jf.baksmali.formatter.BaksmaliWriter;
import org.p017jf.dexlib2.analysis.UnresolvedOdexInstruction;

/* loaded from: classes3.dex */
public class UnresolvedOdexInstructionMethodItem extends InstructionMethodItem<UnresolvedOdexInstruction> {
    public UnresolvedOdexInstructionMethodItem(MethodDefinition methodDefinition, int i, UnresolvedOdexInstruction unresolvedOdexInstruction) {
        super(methodDefinition, i, unresolvedOdexInstruction);
    }

    @Override // org.p017jf.baksmali.Adaptors.Format.InstructionMethodItem, org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        writeThrowTo(baksmaliWriter);
        return true;
    }

    private void writeThrowTo(BaksmaliWriter baksmaliWriter) throws IOException {
        baksmaliWriter.write("#Replaced unresolvable odex instruction with a throw\n");
        baksmaliWriter.write("throw ");
        writeRegister(baksmaliWriter, ((UnresolvedOdexInstruction) this.instruction).objectRegisterNum);
    }
}
