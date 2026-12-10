package com.reandroid.dex.ins;

import com.reandroid.dex.program.InstructionLabel;

/* loaded from: classes2.dex */
public interface ExceptionLabel extends InstructionLabel {
    ExceptionHandler getHandler();

    @Override // com.reandroid.dex.program.InstructionLabel
    default boolean isRemoved() {
        return getHandler().isRemoved();
    }
}
