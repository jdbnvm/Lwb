package com.reandroid.dex.ins;

import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.HexUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Ins31t extends Size6Ins implements RegistersSet, InstructionLabel {
    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegistersCount() {
        return 1;
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public final void setRegistersCount(int i) {
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    /* renamed from: getOwnerInstruction */
    public /* bridge */ /* synthetic */ Instruction mo7810getOwnerInstruction() {
        return super.getOwnerInstruction();
    }

    public Ins31t(Opcode<?> opcode) {
        super(opcode);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegister(int i) {
        return getByteUnsigned(1);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public void setRegister(int i, int i2) {
        setByte(1, i2);
    }

    @Override // com.reandroid.dex.ins.Size6Ins, com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return getInteger();
    }

    @Override // com.reandroid.dex.ins.Size6Ins, com.reandroid.dex.ins.SizeXIns
    public void setData(int i) {
        setInteger(i);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int getTargetAddress() {
        return getAddress() + getData();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetAddress(int i) {
        setData(i - getAddress());
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public String getLabelName() {
        return HexUtil.toHex(getLabelPrefix(), getTargetAddress(), 1);
    }

    String getLabelPrefix() {
        return ":payload_";
    }

    @Override // com.reandroid.dex.ins.SizeXIns, com.reandroid.dex.ins.Ins
    public void appendCode(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getOpcode().getName());
        smaliWriter.append(' ');
        getRegistersIterator().append(smaliWriter);
        smaliWriter.append(", ");
        smaliWriter.appendLabelName(getLabelName());
    }
}
