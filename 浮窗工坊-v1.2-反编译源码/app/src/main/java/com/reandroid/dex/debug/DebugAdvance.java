package com.reandroid.dex.debug;

import com.reandroid.dex.base.Le128;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class DebugAdvance extends DebugElementBlock {
    private final Le128 advance;

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean isVisible() {
        return false;
    }

    DebugAdvance(DebugElementType<?> debugElementType, Le128 le128) {
        super(1, debugElementType);
        this.advance = le128;
        addChild(1, le128);
    }

    public int getAdvance() {
        return this.advance.get();
    }

    public void setAdvance(int i) {
        this.advance.set(i);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean isValid() {
        return (isRemoved() || getAdvance() == 0) ? false : true;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void merge(DebugElementBlock debugElementBlock) {
        super.merge(debugElementBlock);
        this.advance.set(((DebugAdvance) debugElementBlock).advance.get());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DebugAdvance debugAdvance = (DebugAdvance) obj;
            if (getFlag() == debugAdvance.getFlag() && this.advance.get() == debugAdvance.advance.get()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public int hashCode() {
        return (getFlag() * 31) + this.advance.get();
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public String toString() {
        return "advance=" + this.advance;
    }
}
