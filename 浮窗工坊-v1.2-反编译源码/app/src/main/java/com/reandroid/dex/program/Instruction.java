package com.reandroid.dex.program;

/* loaded from: classes2.dex */
public interface Instruction extends InstructionStatement {
    void addReferencingLabel(Object obj);

    int getAddress();

    int getCodeUnits();

    InstructionOpcode getOpcode();

    default ReferenceLabelSet getReferenceLabelSet() {
        return null;
    }

    boolean isRemoved();
}
