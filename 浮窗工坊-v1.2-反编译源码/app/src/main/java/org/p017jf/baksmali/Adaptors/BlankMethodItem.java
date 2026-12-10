package org.p017jf.baksmali.Adaptors;

import org.p017jf.baksmali.formatter.BaksmaliWriter;

/* loaded from: classes3.dex */
public class BlankMethodItem extends MethodItem {
    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public double getSortOrder() {
        return 2.147483647E9d;
    }

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) {
        return true;
    }

    public BlankMethodItem(int i) {
        super(i);
    }
}
