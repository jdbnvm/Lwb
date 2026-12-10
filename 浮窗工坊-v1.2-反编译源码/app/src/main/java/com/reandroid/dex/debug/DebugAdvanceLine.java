package com.reandroid.dex.debug;

import com.reandroid.dex.base.Sle128Item;

/* loaded from: classes2.dex */
public class DebugAdvanceLine extends DebugAdvance {
    public DebugAdvanceLine() {
        super(DebugElementType.ADVANCE_LINE, new Sle128Item());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public int getLineDiff() {
        return getAdvance();
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void setLineDiff(int i) {
        setAdvance(i);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugAdvanceLine> getElementType() {
        return DebugElementType.ADVANCE_LINE;
    }
}
