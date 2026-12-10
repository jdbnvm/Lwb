package com.reandroid.dex.ins;

/* loaded from: classes2.dex */
public class Size2Ins extends SizeXIns {
    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.Instruction
    public int getCodeUnits() {
        return 1;
    }

    public Size2Ins(Opcode<?> opcode) {
        super(opcode);
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return getNibble(2);
    }
}
