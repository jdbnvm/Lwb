package org.p017jf.dexlib2.immutable.debug;

import org.p017jf.dexlib2.iface.debug.LineNumber;

/* loaded from: classes3.dex */
public class ImmutableLineNumber extends ImmutableDebugItem implements LineNumber {
    protected final int lineNumber;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 10;
    }

    public ImmutableLineNumber(int i, int i2) {
        super(i);
        this.lineNumber = i2;
    }

    /* renamed from: of */
    public static ImmutableLineNumber m282of(LineNumber lineNumber) {
        if (lineNumber instanceof ImmutableLineNumber) {
            return (ImmutableLineNumber) lineNumber;
        }
        return new ImmutableLineNumber(lineNumber.getCodeAddress(), lineNumber.getLineNumber());
    }

    @Override // org.p017jf.dexlib2.iface.debug.LineNumber
    public int getLineNumber() {
        return this.lineNumber;
    }
}
