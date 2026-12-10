package com.reandroid.dex.ins;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.item.ShortItem;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.dex.smali.model.SmaliInstructionOperand;
import com.reandroid.dex.smali.model.SmaliPayloadPackedSwitch;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class InsPackedSwitchData extends InsSwitchPayload<PackedSwitchEntry> {
    public static final Creator<PackedSwitchEntry> CREATOR = new Creator() { // from class: com.reandroid.dex.ins.InsPackedSwitchData$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new PackedSwitchEntry();
        }
    };
    private final PackedSwitchDataList elements;
    private final IntegerItem firstKey;
    private InsSparseSwitchData mReplacement;

    public InsPackedSwitchData() {
        super(3, Opcode.PACKED_SWITCH_PAYLOAD);
        ShortItem shortItem = new ShortItem();
        IntegerItem integerItem = new IntegerItem();
        this.firstKey = integerItem;
        PackedSwitchDataList packedSwitchDataList = new PackedSwitchDataList(this, shortItem);
        this.elements = packedSwitchDataList;
        addChild(1, shortItem);
        addChild(2, integerItem);
        addChild(3, packedSwitchDataList);
    }

    public int getFirstKey() {
        return this.firstKey.get();
    }

    public void setFirstKey(int i) {
        this.firstKey.set(i);
    }

    @Override // com.reandroid.dex.ins.PayloadData, java.lang.Iterable
    public Iterator<PackedSwitchEntry> iterator() {
        return (Iterator) ObjectsUtil.cast(this.elements.iterator());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.ins.PayloadData
    public PackedSwitchEntry get(int i) {
        return (PackedSwitchEntry) this.elements.get(i);
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public int size() {
        return this.elements.size();
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public void setSize(int i) {
        Object requestLock = requestLock();
        this.elements.setSize(i);
        releaseLock(requestLock);
    }

    void onDataChange(int i, int i2) {
        replaceBySparse().get(i).set(i2);
    }

    public InsSparseSwitchData replaceBySparse() {
        InsSparseSwitchData insSparseSwitchData = this.mReplacement;
        if (insSparseSwitchData != null) {
            return insSparseSwitchData;
        }
        Object requestLock = requestLock();
        InsSparseSwitch sparseSwitchReplacement = getSwitch().getSparseSwitchReplacement();
        InsSparseSwitchData newInstance = Opcode.SPARSE_SWITCH_PAYLOAD.newInstance();
        this.mReplacement = newInstance;
        newInstance.setSwitch(sparseSwitchReplacement);
        newInstance.fromPackedSwitchData(this.elements);
        replace(newInstance);
        releaseLock(requestLock);
        return newInstance;
    }

    @Override // com.reandroid.dex.ins.InsSwitchPayload
    public Opcode<InsPackedSwitch> getSwitchOpcode() {
        return Opcode.PACKED_SWITCH;
    }

    @Override // com.reandroid.dex.ins.InsSwitchPayload
    public InsPackedSwitch getSwitch() {
        return (InsPackedSwitch) super.getSwitch();
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.PACKED_SWITCH;
    }

    @Override // com.reandroid.dex.program.InstructionLabelSet
    public Iterator<PackedSwitchEntry> getLabels() {
        return this.elements.getLabels();
    }

    @Override // com.reandroid.dex.ins.Ins, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.P_SWITCH_DATA;
    }

    @Override // com.reandroid.dex.ins.Ins
    public void merge(Ins ins) {
        InsPackedSwitchData insPackedSwitchData = (InsPackedSwitchData) ins;
        setFirstKey(insPackedSwitchData.getFirstKey());
        this.elements.merge(insPackedSwitchData.elements);
    }

    @Override // com.reandroid.dex.ins.PayloadData, com.reandroid.dex.ins.Ins
    public void fromSmali(SmaliInstruction smaliInstruction) {
        validateOpcode(smaliInstruction);
        SmaliPayloadPackedSwitch smaliPayloadPackedSwitch = (SmaliPayloadPackedSwitch) smaliInstruction;
        setFirstKey(smaliPayloadPackedSwitch.getFirstKey());
        this.elements.fromSmali(smaliPayloadPackedSwitch);
    }

    @Override // com.reandroid.dex.ins.PayloadData, com.reandroid.dex.ins.Ins
    void toSmaliOperand(SmaliInstruction smaliInstruction) {
        super.toSmaliOperand(smaliInstruction);
        ((SmaliInstructionOperand.SmaliHexOperand) smaliInstruction.getOperand()).setNumber(Integer.valueOf(getFirstKey()));
    }

    @Override // com.reandroid.dex.ins.PayloadData
    void toSmaliEntries(SmaliInstruction smaliInstruction) {
        super.toSmaliEntries(smaliInstruction);
        this.elements.toSmali((SmaliPayloadPackedSwitch) smaliInstruction);
    }

    @Override // com.reandroid.dex.ins.Ins
    public void appendCode(SmaliWriter smaliWriter) throws IOException {
        getSmaliDirective().append(smaliWriter);
        smaliWriter.appendHex(getFirstKey());
        smaliWriter.indentPlus();
        this.elements.append(smaliWriter);
        smaliWriter.indentMinus();
        getSmaliDirective().appendEnd(smaliWriter);
    }

    @Override // com.reandroid.dex.ins.Ins
    public String toString() {
        return "InsPackedSwitchData{, firstKey=" + this.firstKey + ", elements=" + this.elements + '}';
    }
}
