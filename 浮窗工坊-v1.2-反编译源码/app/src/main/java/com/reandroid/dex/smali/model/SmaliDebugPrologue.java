package com.reandroid.dex.smali.model;

import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.debug.DebugPrologueBlock;
import com.reandroid.dex.smali.SmaliRegion;

/* loaded from: classes2.dex */
public class SmaliDebugPrologue extends SmaliDebugElement implements SmaliRegion {
    @Override // com.reandroid.dex.smali.model.SmaliDebugElement
    public DebugElementType<DebugPrologueBlock> getDebugElementType() {
        return DebugElementType.PROLOGUE;
    }
}
