package com.reandroid.dex.ins;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliSparseSwitchEntry;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SparseSwitchEntry implements SwitchEntry {
    private final IntegerReference element;
    private final SparseSwitchEntryKey entryKey;
    private final InsSparseSwitchData payload;

    public SparseSwitchEntry(InsSparseSwitchData insSparseSwitchData, IntegerReference integerReference, SparseSwitchEntryKey sparseSwitchEntryKey) {
        this.payload = insSparseSwitchData;
        this.element = integerReference;
        this.entryKey = sparseSwitchEntryKey;
    }

    @Override // com.reandroid.dex.ins.SwitchEntry, com.reandroid.dex.program.InstructionLabel
    /* renamed from: getOwnerInstruction */
    public InsSparseSwitchData mo7810getOwnerInstruction() {
        return this.payload;
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return this.element.get();
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        if (i != this.element.get()) {
            this.element.set(i);
            this.payload.mSortRequired = true;
        }
    }

    @Override // com.reandroid.dex.ins.PayloadEntry
    public int getIndex() {
        return this.entryKey.getIndex();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public Instruction getTargetInstruction() {
        Instruction targetInstruction = this.entryKey.getTargetInstruction();
        if (targetInstruction != null) {
            return targetInstruction;
        }
        setTargetInstruction(findTargetIns());
        return this.entryKey.getTargetInstruction();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetInstruction(Instruction instruction) {
        if (instruction != this.entryKey.getTargetInstruction()) {
            this.entryKey.setTargetInstruction(instruction);
            if (instruction != null) {
                instruction.addReferencingLabel(this);
            }
        }
    }

    SparseSwitchEntryKey getEntryKey() {
        return this.entryKey;
    }

    IntegerReference getElement() {
        return this.element;
    }

    public int getKey() {
        return this.entryKey.get();
    }

    public void setKey(int i) {
        this.entryKey.set(i);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int getOwnerAddress() {
        return this.payload.getAddress();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int getTargetAddress() {
        return getKey() + this.payload.getBaseAddress();
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetAddress(int i) {
        setKey(i - this.payload.getBaseAddress());
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.S_SWITCH;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public String getLabelName() {
        return HexUtil.toHex(":sswitch_", getTargetAddress(), 1);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public boolean equalsLabel(Object obj) {
        if (obj == this) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && getTargetAddress() == ((SwitchEntry) obj).getTargetAddress();
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.newLine();
        int i = get();
        smaliWriter.appendHex(i);
        smaliWriter.append(" -> ");
        smaliWriter.appendLabelName(getLabelName());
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

    public void removeSelf() {
        this.payload.remove(this);
    }

    public void fromPackedSwitch(PackedSwitchEntry packedSwitchEntry) {
        set(packedSwitchEntry.get());
        Instruction targetInstruction = packedSwitchEntry.getTargetInstruction();
        setTargetAddress(targetInstruction.getAddress());
        setTargetInstruction(targetInstruction);
        targetInstruction.addReferencingLabel(this);
    }

    public void merge(SparseSwitchEntry sparseSwitchEntry) {
        set(sparseSwitchEntry.get());
        setKey(sparseSwitchEntry.getKey());
    }

    public void fromSmali(SmaliSparseSwitchEntry smaliSparseSwitchEntry) {
        set(smaliSparseSwitchEntry.getValue());
        setKey(smaliSparseSwitchEntry.getRelativeOffset().intValue());
    }

    public SmaliSparseSwitchEntry toSmali() {
        SmaliSparseSwitchEntry smaliSparseSwitchEntry = new SmaliSparseSwitchEntry();
        smaliSparseSwitchEntry.getLabel().setLabelName(getLabelName());
        smaliSparseSwitchEntry.setValue(get());
        return smaliSparseSwitchEntry;
    }

    public int hashCode() {
        return ObjectsUtil.hash(this.payload, this.element);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            SparseSwitchEntry sparseSwitchEntry = (SparseSwitchEntry) obj;
            if (this.element == sparseSwitchEntry.element && this.payload == sparseSwitchEntry.payload) {
                return true;
            }
        }
        return false;
    }

    public String toString() {
        return HexUtil.toHex8(get()) + " -> " + getKey();
    }
}
