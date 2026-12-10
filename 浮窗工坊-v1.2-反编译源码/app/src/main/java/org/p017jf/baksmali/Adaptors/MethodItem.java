package org.p017jf.baksmali.Adaptors;

import java.io.IOException;
import org.p017jf.baksmali.formatter.BaksmaliWriter;

/* loaded from: classes3.dex */
public abstract class MethodItem implements Comparable<MethodItem> {
    protected final int codeAddress;

    public abstract double getSortOrder();

    public abstract boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException;

    protected MethodItem(int i) {
        this.codeAddress = i;
    }

    public int getCodeAddress() {
        return this.codeAddress;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // java.lang.Comparable
    public int compareTo(MethodItem methodItem) {
        int compareTo = Integer.valueOf(this.codeAddress).compareTo(Integer.valueOf(methodItem.codeAddress));
        return compareTo == 0 ? Double.valueOf(getSortOrder()).compareTo(Double.valueOf(methodItem.getSortOrder())) : compareTo;
    }
}
