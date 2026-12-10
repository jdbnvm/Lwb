package com.reandroid.dex.debug;

import com.reandroid.dex.program.DebugStatement;

/* loaded from: classes2.dex */
public interface DebugElement extends DebugStatement {
    @Override // com.reandroid.dex.program.InstructionLabel
    int getTargetAddress();
}
