package com.reandroid.dex.smali.model;

import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.debug.DebugEpilogueBlock;

/* loaded from: classes2.dex */
public class SmaliDebugEpilogue extends SmaliDebugElement {
    @Override // com.reandroid.dex.smali.model.SmaliDebugElement
    public DebugElementType<DebugEpilogueBlock> getDebugElementType() {
        return DebugElementType.EPILOGUE;
    }
}
