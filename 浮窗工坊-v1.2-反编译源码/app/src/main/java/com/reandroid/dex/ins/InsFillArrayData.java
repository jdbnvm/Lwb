package com.reandroid.dex.ins;

import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.program.InstructionLabelType;

/* loaded from: classes2.dex */
public class InsFillArrayData extends Ins31t {
    public InsFillArrayData() {
        super(Opcode.FILL_ARRAY_DATA);
    }

    public InsArrayData getInsArrayData() {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return null;
        }
        Ins atAddress = instructionList.getAtAddress(getTargetAddress());
        if (atAddress instanceof InsArrayData) {
            return (InsArrayData) atAddress;
        }
        return null;
    }

    Ins22c findNewArrayLazy() {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return null;
        }
        Ins ins = instructionList.get(getIndex() - 1);
        if (ins.getOpcode() == Opcode.NEW_ARRAY) {
            Ins22c ins22c = (Ins22c) ins;
            if (getRegister(0) == ins22c.getRegister(0)) {
                return ins22c;
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.ARRAY;
    }

    @Override // com.reandroid.dex.ins.Ins31t
    String getLabelPrefix() {
        return ":array_";
    }
}
