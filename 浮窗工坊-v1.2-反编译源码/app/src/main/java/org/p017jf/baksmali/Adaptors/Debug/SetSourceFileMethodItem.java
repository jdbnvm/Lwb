package org.p017jf.baksmali.Adaptors.Debug;

import java.io.IOException;
import org.p017jf.baksmali.formatter.BaksmaliWriter;
import org.p017jf.dexlib2.iface.debug.SetSourceFile;

/* loaded from: classes3.dex */
public class SetSourceFileMethodItem extends DebugMethodItem {
    private final String sourceFile;

    public SetSourceFileMethodItem(int i, int i2, SetSourceFile setSourceFile) {
        super(i, i2);
        this.sourceFile = setSourceFile.getSourceFile();
    }

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        baksmaliWriter.write(".source");
        if (this.sourceFile == null) {
            return true;
        }
        baksmaliWriter.write(" ");
        baksmaliWriter.writeQuotedString(this.sourceFile);
        return true;
    }
}
