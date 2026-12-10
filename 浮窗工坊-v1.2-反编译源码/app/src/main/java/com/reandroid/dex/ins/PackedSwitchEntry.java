package com.reandroid.dex.ins;

import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliPackedSwitchEntry;
import com.reandroid.utils.HexUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class PackedSwitchEntry extends IntegerItem implements SwitchEntry {
    private Instruction targetIns;

    @Override // com.reandroid.dex.program.InstructionLabel
    public Instruction getTargetInstruction() {
        Instruction instruction = this.targetIns;
        if (instruction != null) {
            return instruction;
        }
        setTargetInstruction(findTargetIns());
        return this.targetIns;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetInstruction(Instruction instruction) {
        if (instruction != this.targetIns) {
            this.targetIns = instruction;
            if (instruction != null) {
                instruction.addReferencingLabel(this);
            }
        }
    }

    @Override // com.reandroid.dex.ins.SwitchEntry, com.reandroid.dex.program.InstructionLabel
    /* renamed from: getOwnerInstruction */
    public InsPackedSwitchData mo7810getOwnerInstruction() {
        return getParentDataList().getSwitchData();
    }

    @Override // com.reandroid.arsc.item.IntegerItem, com.reandroid.arsc.item.IntegerReference
    public int get() {
        return getParentDataList().getFirstKey() + getIndex();
    }

    @Override // com.reandroid.arsc.item.IntegerItem, com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        if (i != get()) {
            getParentDataList().onDataChange(getIndex(), i);
        }
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.newLine();
        smaliWriter.appendLabelName(getLabelName());
        int i = get();
        smaliWriter.appendComment(HexUtil.toSignedHex(i));
        smaliWriter.appendResourceIdComment(i);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendLabelName(getLabelName());
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void appendLabelComment(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendComment(HexUtil.toSignedHex(get()));
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int getOwnerAddress() {
        return super.get();
    }

    public void setAddress(int i) {
        super.set(i);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int getTargetAddress() {
        return getParentDataList().getBaseAddress() + getOwnerAddress();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetAddress(int i) {
        setAddress(i - getParentDataList().getBaseAddress());
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.P_SWITCH;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public String getLabelName() {
        return HexUtil.toHex(":pswitch_", getTargetAddress(), 1);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public boolean equalsLabel(Object obj) {
        if (obj == this) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && getTargetAddress() == ((SwitchEntry) obj).getTargetAddress();
    }

    private PackedSwitchDataList getParentDataList() {
        return (PackedSwitchDataList) getParent();
    }

    public void merge(PackedSwitchEntry packedSwitchEntry) {
        setAddress(packedSwitchEntry.getOwnerAddress());
    }

    public void fromSmali(SmaliPackedSwitchEntry smaliPackedSwitchEntry) {
        setAddress(smaliPackedSwitchEntry.getRelativeOffset().intValue());
    }

    public SmaliPackedSwitchEntry toSmali() {
        SmaliPackedSwitchEntry smaliPackedSwitchEntry = new SmaliPackedSwitchEntry();
        smaliPackedSwitchEntry.getLabel().setLabelName(getLabelName());
        return smaliPackedSwitchEntry;
    }

    public int hashCode() {
        return getIndex();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            PackedSwitchEntry packedSwitchEntry = (PackedSwitchEntry) obj;
            if (getIndex() == packedSwitchEntry.getIndex() && getParent() == packedSwitchEntry.getParent()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.arsc.item.IntegerItem
    public String toString() {
        return getLabelName();
    }
}
