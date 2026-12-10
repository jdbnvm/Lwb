package com.reandroid.dex.ins;

import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.program.InstructionLabel;

/* loaded from: classes2.dex */
public interface SwitchEntry extends PayloadEntry, InstructionLabel {
    @Override // com.reandroid.dex.program.InstructionLabel
    /* renamed from: getOwnerInstruction, reason: merged with bridge method [inline-methods] */
    InsSwitchPayload<?> mo7810getOwnerInstruction();

    default InsSwitch getInsSwitch() {
        InsSwitchPayload<?> mo7810getOwnerInstruction = mo7810getOwnerInstruction();
        if (mo7810getOwnerInstruction != null) {
            return mo7810getOwnerInstruction.getSwitch();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    default boolean isRemoved() {
        return mo7810getOwnerInstruction().isRemoved();
    }

    default void updateTargetAddress() {
        setTargetAddress(getTargetInstruction().getAddress());
    }

    default void addEquivalentIfEq(int i) {
        InsSwitch insSwitch = getInsSwitch();
        InstructionList instructionList = insSwitch.getInstructionList();
        Ins ins = (Ins) getTargetInstruction();
        Ins ins2 = (Ins) instructionList.createConstIntegerAt(insSwitch.getIndex() + 1, i, get());
        Ins22t newInstance = Opcode.IF_EQ.newInstance();
        newInstance.setRegister(0, insSwitch.getRegister());
        newInstance.setRegister(1, i);
        newInstance.setTargetInstruction(ins);
        instructionList.add(ins2.getIndex() + 1, newInstance);
        newInstance.setTargetInstruction(ins);
    }

    default Ins findTargetIns() {
        InsBlockList insBlockList = mo7810getOwnerInstruction().getInsBlockList();
        if (insBlockList != null) {
            return insBlockList.getAtAddress(getTargetAddress());
        }
        return null;
    }
}
