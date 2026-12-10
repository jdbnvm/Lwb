package com.reandroid.dex.smali.model;

import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.debug.DebugRestartLocalBlock;

/* loaded from: classes2.dex */
public class SmaliDebugRestartLocal extends SmaliDebugRegister {
    @Override // com.reandroid.dex.smali.model.SmaliDebugRegister, com.reandroid.dex.smali.model.SmaliDebugElement
    public DebugElementType<DebugRestartLocalBlock> getDebugElementType() {
        return DebugElementType.RESTART_LOCAL;
    }
}
