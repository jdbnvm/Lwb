package com.reandroid.dex.ins;

import com.reandroid.dex.program.InstructionLabelType;

/* loaded from: classes2.dex */
public class InsPackedSwitch extends InsSwitch {
    private InsSparseSwitch mReplacement;

    public InsPackedSwitch() {
        super(Opcode.PACKED_SWITCH);
    }

    @Override // com.reandroid.dex.ins.InsSwitch
    public InsPackedSwitchData getPayload() {
        return (InsPackedSwitchData) super.getPayload();
    }

    @Override // com.reandroid.dex.ins.InsSwitch
    public Opcode<InsPackedSwitchData> getPayloadOpcode() {
        return Opcode.PACKED_SWITCH_PAYLOAD;
    }

    InsSparseSwitch getSparseSwitchReplacement() {
        InsSparseSwitch insSparseSwitch = this.mReplacement;
        if (insSparseSwitch != null) {
            return insSparseSwitch;
        }
        int register = getRegister();
        int targetAddress = getTargetAddress();
        InsSparseSwitch insSparseSwitch2 = (InsSparseSwitch) replace(Opcode.SPARSE_SWITCH);
        this.mReplacement = insSparseSwitch2;
        insSparseSwitch2.setRegister(register);
        insSparseSwitch2.clearReferenceLabels();
        insSparseSwitch2.setTargetAddress(targetAddress);
        return insSparseSwitch2;
    }

    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.P_SWITCH_DATA;
    }

    @Override // com.reandroid.dex.ins.Ins31t
    String getLabelPrefix() {
        return ":pswitch_data_";
    }
}
