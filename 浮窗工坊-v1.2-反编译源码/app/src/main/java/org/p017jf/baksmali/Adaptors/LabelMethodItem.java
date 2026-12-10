package org.p017jf.baksmali.Adaptors;

import java.io.IOException;
import org.p017jf.baksmali.BaksmaliOptions;
import org.p017jf.baksmali.formatter.BaksmaliWriter;

/* loaded from: classes3.dex */
public class LabelMethodItem extends MethodItem {
    private final String labelPrefix;
    private int labelSequence;
    private final BaksmaliOptions options;

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public double getSortOrder() {
        return 0.0d;
    }

    public LabelMethodItem(BaksmaliOptions baksmaliOptions, int i, String str) {
        super(i);
        this.options = baksmaliOptions;
        this.labelPrefix = str;
    }

    @Override // org.p017jf.baksmali.Adaptors.MethodItem, java.lang.Comparable
    public int compareTo(MethodItem methodItem) {
        int compareTo = super.compareTo(methodItem);
        return (compareTo == 0 && (methodItem instanceof LabelMethodItem)) ? this.labelPrefix.compareTo(((LabelMethodItem) methodItem).labelPrefix) : compareTo;
    }

    public int hashCode() {
        return getCodeAddress();
    }

    public boolean equals(Object obj) {
        return (obj instanceof LabelMethodItem) && compareTo((MethodItem) obj) == 0;
    }

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        baksmaliWriter.write(58);
        baksmaliWriter.write(this.labelPrefix);
        if (this.options.sequentialLabels) {
            baksmaliWriter.writeUnsignedLongAsHex(this.labelSequence);
            return true;
        }
        baksmaliWriter.writeUnsignedLongAsHex(getLabelAddress());
        return true;
    }

    public String getLabelPrefix() {
        return this.labelPrefix;
    }

    public int getLabelAddress() {
        return getCodeAddress();
    }

    public int getLabelSequence() {
        return this.labelSequence;
    }

    public void setLabelSequence(int i) {
        this.labelSequence = i;
    }
}
