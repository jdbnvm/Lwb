package org.p017jf.baksmali.Adaptors;

import org.p017jf.baksmali.BaksmaliOptions;

/* loaded from: classes3.dex */
public class EndTryLabelMethodItem extends LabelMethodItem {
    private int endTryAddress;

    @Override // org.p017jf.baksmali.Adaptors.LabelMethodItem, org.p017jf.baksmali.Adaptors.MethodItem
    public double getSortOrder() {
        return 101.0d;
    }

    public EndTryLabelMethodItem(BaksmaliOptions baksmaliOptions, int i, int i2) {
        super(baksmaliOptions, i, "try_end_");
        this.endTryAddress = i2;
    }

    @Override // org.p017jf.baksmali.Adaptors.LabelMethodItem
    public int getLabelAddress() {
        return this.endTryAddress;
    }
}
