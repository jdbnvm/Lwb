package com.reandroid.dex.ins;

import com.reandroid.dex.program.InstructionLabelType;

/* loaded from: classes2.dex */
public class InsSparseSwitch extends InsSwitch {
    public InsSparseSwitch() {
        super(Opcode.SPARSE_SWITCH);
    }

    @Override // com.reandroid.dex.ins.InsSwitch
    public InsSparseSwitchData getPayload() {
        return (InsSparseSwitchData) super.getPayload();
    }

    @Override // com.reandroid.dex.ins.InsSwitch
    public Opcode<InsSparseSwitchData> getPayloadOpcode() {
        return Opcode.SPARSE_SWITCH_PAYLOAD;
    }

    @Override // com.reandroid.dex.ins.Ins31t, com.reandroid.dex.program.InstructionLabel
    public void setTargetAddress(int i) {
        setData(i - getAddress());
    }

    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.S_SWITCH_DATA;
    }

    @Override // com.reandroid.dex.ins.Ins31t
    String getLabelPrefix() {
        return ":sswitch_data_";
    }
}
