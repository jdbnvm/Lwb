package org.p017jf.baksmali.formatter;

import java.io.Writer;
import org.p017jf.dexlib2.formatter.DexFormatter;

/* loaded from: classes3.dex */
public class BaksmaliFormatter extends DexFormatter {
    private final String classContext;

    public BaksmaliFormatter() {
        this(null);
    }

    public BaksmaliFormatter(String str) {
        this.classContext = str;
    }

    @Override // org.p017jf.dexlib2.formatter.DexFormatter
    public BaksmaliWriter getWriter(Writer writer) {
        return new BaksmaliWriter(writer, this.classContext);
    }
}
