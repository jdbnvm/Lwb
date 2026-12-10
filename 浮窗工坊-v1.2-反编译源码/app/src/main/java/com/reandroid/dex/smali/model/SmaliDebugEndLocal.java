package com.reandroid.dex.smali.model;

import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.debug.DebugEndLocalBlock;

/* loaded from: classes2.dex */
public class SmaliDebugEndLocal extends SmaliDebugRegister {
    @Override // com.reandroid.dex.smali.model.SmaliDebugRegister, com.reandroid.dex.smali.model.SmaliDebugElement
    public DebugElementType<DebugEndLocalBlock> getDebugElementType() {
        return DebugElementType.END_LOCAL;
    }
}
