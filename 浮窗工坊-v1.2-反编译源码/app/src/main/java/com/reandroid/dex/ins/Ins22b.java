package com.reandroid.dex.ins;

import com.reandroid.arsc.item.IntegerReference;

/* loaded from: classes2.dex */
public class Ins22b extends Ins22 implements RegistersSet, IntegerReference {
    public Ins22b(Opcode<?> opcode) {
        super(opcode);
    }

    @Override // com.reandroid.dex.ins.Ins22, com.reandroid.dex.ins.RegistersSet
    public int getRegister(int i) {
        return getByteUnsigned(i + 1);
    }

    @Override // com.reandroid.dex.ins.Ins22, com.reandroid.dex.ins.RegistersSet
    public void setRegister(int i, int i2) {
        setByte(i + 1, i2);
    }

    @Override // com.reandroid.dex.ins.Size4Ins, com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return getByteUnsigned(3);
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public int getSignedData() {
        return toSigned(getData(), 255);
    }

    @Override // com.reandroid.dex.ins.Size4Ins, com.reandroid.dex.ins.SizeXIns
    public void setData(int i) {
        setByte(3, i);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return getSignedData();
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        setData(i);
    }
}
