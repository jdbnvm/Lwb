package com.reandroid.dex.smali.model;

import com.reandroid.dex.debug.DebugElement;
import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliDirective;

/* loaded from: classes2.dex */
public abstract class SmaliDebugElement extends SmaliDebug implements DebugElement {
    public abstract DebugElementType<?> getDebugElementType();

    @Override // com.reandroid.dex.program.InstructionLabel
    public Instruction getTargetInstruction() {
        return null;
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebug, com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return getDebugElementType().getSmaliDirective();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.DEBUG;
    }
}
