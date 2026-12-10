package org.p017jf.baksmali.Adaptors.Debug;

import java.io.IOException;
import org.p017jf.baksmali.formatter.BaksmaliWriter;

/* loaded from: classes3.dex */
public class BeginEpilogueMethodItem extends DebugMethodItem {
    public BeginEpilogueMethodItem(int i, int i2) {
        super(i, i2);
    }

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        baksmaliWriter.write(".prologue");
        return true;
    }
}
