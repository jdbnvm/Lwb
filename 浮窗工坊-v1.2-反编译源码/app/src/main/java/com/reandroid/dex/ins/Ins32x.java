package com.reandroid.dex.ins;

import com.reandroid.dex.smali.SmaliWriter;

/* loaded from: classes2.dex */
public class Ins32x extends Size6Ins implements RegistersSet {
    @Override // com.reandroid.dex.ins.SizeXIns
    void appendOperand(SmaliWriter smaliWriter) {
    }

    @Override // com.reandroid.dex.ins.Size6Ins, com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return 0;
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegistersCount() {
        return 2;
    }

    @Override // com.reandroid.dex.ins.Size6Ins, com.reandroid.dex.ins.SizeXIns
    public void setData(int i) {
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public final void setRegistersCount(int i) {
    }

    public Ins32x(Opcode<?> opcode) {
        super(opcode);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegister(int i) {
        return getShortUnsigned((i << 1) + 2);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public void setRegister(int i, int i2) {
        setShort((i << 1) + 2, i2);
    }
}
