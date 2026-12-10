package org.p017jf.dexlib2.builder.debug;

import org.p017jf.dexlib2.builder.BuilderDebugItem;
import org.p017jf.dexlib2.iface.debug.LineNumber;

/* loaded from: classes3.dex */
public class BuilderLineNumber extends BuilderDebugItem implements LineNumber {
    private final int lineNumber;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 10;
    }

    public BuilderLineNumber(int i) {
        this.lineNumber = i;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LineNumber
    public int getLineNumber() {
        return this.lineNumber;
    }
}
