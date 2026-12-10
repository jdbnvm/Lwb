package com.reandroid.dex.ins;

/* loaded from: classes2.dex */
public class Size8Ins extends SizeXIns {
    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.Instruction
    public int getCodeUnits() {
        return 4;
    }

    public Size8Ins(Opcode<?> opcode) {
        super(opcode);
    }
}
