package com.reandroid.dex.ins;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.dex.program.Instruction;

/* loaded from: classes2.dex */
public class SparseSwitchEntryKey extends IntegerItem {
    public static final Creator<SparseSwitchEntryKey> CREATOR = new Creator() { // from class: com.reandroid.dex.ins.SparseSwitchEntryKey$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new SparseSwitchEntryKey();
        }
    };
    private Instruction targetInstruction;

    public Instruction getTargetInstruction() {
        return this.targetInstruction;
    }

    public void setTargetInstruction(Instruction instruction) {
        this.targetInstruction = instruction;
    }
}
