package com.reandroid.dex.debug;

import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDebugEpilogue;

/* loaded from: classes2.dex */
public class DebugEpilogueBlock extends DebugElementBlock {
    public DebugEpilogueBlock() {
        super(DebugElementType.EPILOGUE);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        if (!(smali instanceof SmaliDebugEpilogue)) {
            throw new ClassCastException("Mismatch class: " + smali.getClass() + ", expecting: " + SmaliDebugEpilogue.class);
        }
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugEpilogueBlock> getElementType() {
        return DebugElementType.EPILOGUE;
    }
}
