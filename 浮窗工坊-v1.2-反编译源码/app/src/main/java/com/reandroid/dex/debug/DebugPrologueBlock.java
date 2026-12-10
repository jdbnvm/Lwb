package com.reandroid.dex.debug;

import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDebugPrologue;

/* loaded from: classes2.dex */
public class DebugPrologueBlock extends DebugElementBlock {
    public DebugPrologueBlock() {
        super(DebugElementType.PROLOGUE);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        if (!(smali instanceof SmaliDebugPrologue)) {
            throw new ClassCastException("Mismatch class: " + smali.getClass() + ", expecting: " + SmaliDebugPrologue.class);
        }
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugPrologueBlock> getElementType() {
        return DebugElementType.PROLOGUE;
    }
}
