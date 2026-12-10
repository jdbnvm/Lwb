package org.p017jf.baksmali.Adaptors.Format;

import java.io.IOException;
import java.util.List;
import org.p017jf.baksmali.Adaptors.MethodDefinition;
import org.p017jf.baksmali.formatter.BaksmaliWriter;
import org.p017jf.dexlib2.iface.instruction.formats.ArrayPayload;

/* loaded from: classes3.dex */
public class ArrayDataMethodItem extends InstructionMethodItem<ArrayPayload> {
    public ArrayDataMethodItem(MethodDefinition methodDefinition, int i, ArrayPayload arrayPayload) {
        super(methodDefinition, i, arrayPayload);
    }

    @Override // org.p017jf.baksmali.Adaptors.Format.InstructionMethodItem, org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        String str;
        int elementWidth = ((ArrayPayload) this.instruction).getElementWidth();
        baksmaliWriter.write(".array-data ");
        baksmaliWriter.writeSignedIntAsDec(((ArrayPayload) this.instruction).getElementWidth());
        baksmaliWriter.write(10);
        baksmaliWriter.indent(4);
        List<Number> arrayElements = ((ArrayPayload) this.instruction).getArrayElements();
        if (elementWidth == 1) {
            str = "t";
        } else if (elementWidth != 2) {
            str = "";
        } else {
            str = "s";
        }
        for (Number number : arrayElements) {
            baksmaliWriter.writeSignedIntOrLongTo(number.longValue());
            baksmaliWriter.write(str);
            if (elementWidth == 8) {
                writeCommentIfLikelyDouble(baksmaliWriter, number.longValue());
            } else if (elementWidth == 4) {
                int intValue = number.intValue();
                if (!writeCommentIfResourceId(baksmaliWriter, intValue)) {
                    writeCommentIfLikelyFloat(baksmaliWriter, intValue);
                }
            }
            baksmaliWriter.write("\n");
        }
        baksmaliWriter.deindent(4);
        baksmaliWriter.write(".end array-data");
        return true;
    }
}
