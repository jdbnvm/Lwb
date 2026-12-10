package com.reandroid.dex.ins;

/* loaded from: classes2.dex */
public class Size4Ins extends SizeXIns {
    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.Instruction
    public int getCodeUnits() {
        return 2;
    }

    public Size4Ins(Opcode<?> opcode) {
        super(opcode);
    }

    public Size4Ins(Opcode<?> opcode, boolean z) {
        super(opcode, z);
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return getShortUnsigned(2);
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public void setData(int i) {
        setShort(2, i);
    }
}
