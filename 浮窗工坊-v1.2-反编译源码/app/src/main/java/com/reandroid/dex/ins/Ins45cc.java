package com.reandroid.dex.ins;

import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.key.DualKeyReference;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.ProtoId;
import com.reandroid.dex.reference.IdSectionReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class Ins45cc extends Size8Ins implements RegistersSet, DualKeyReference {
    private final IdSectionReference<ProtoId> reference2;

    public Ins45cc(Opcode<?> opcode) {
        super(opcode);
        this.reference2 = new IdSectionReference<ProtoId>(this, UsageMarker.USAGE_INSTRUCTION) { // from class: com.reandroid.dex.ins.Ins45cc.1
            @Override // com.reandroid.dex.reference.IdSectionReference, com.reandroid.arsc.item.IntegerReference
            public int get() {
                return this.getData2();
            }

            @Override // com.reandroid.dex.reference.IdSectionReference, com.reandroid.arsc.item.IntegerReference
            public void set(int i) {
                this.setData2(i);
            }

            @Override // com.reandroid.dex.reference.IdSectionReference, com.reandroid.dex.reference.DexReference
            public SectionType<ProtoId> getSectionType() {
                return this.getSectionType2();
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.reandroid.dex.reference.IdSectionReference
            public String buildTrace(ProtoId protoId) {
                return SizeXIns.buildTrace(this, protoId, get());
            }
        };
    }

    @Override // com.reandroid.dex.key.DualKeyReference
    public Key getKey2() {
        return this.reference2.getKey();
    }

    @Override // com.reandroid.dex.key.DualKeyReference
    public void setKey2(Key key) {
        this.reference2.setKey(key);
    }

    public ProtoId getSectionId2() {
        return this.reference2.getItem();
    }

    public void setSectionId2(IdItem idItem) {
        this.reference2.setItem((IdSectionReference<ProtoId>) idItem);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegistersCount() {
        return getNibble(3);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public void setRegistersCount(int i) {
        setNibble(3, i);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegister(int i) {
        if (i < 4) {
            return getNibble(i + 8);
        }
        return getNibble(2);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public void setRegister(int i, int i2) {
        if (i < 4) {
            setNibble(i + 8, i2);
        } else {
            setNibble(2, i2);
        }
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return getShortUnsigned(2);
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public void setData(int i) {
        setShort(2, i);
    }

    public int getData2() {
        return getShortUnsigned(6);
    }

    public void setData2(int i) {
        setShort(6, i);
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public SectionType<ProtoId> getSectionType2() {
        return (SectionType) ObjectsUtil.cast(super.getSectionType2());
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    void pullSectionItem() {
        super.pullSectionItem();
        this.reference2.pullItem();
    }

    @Override // com.reandroid.dex.ins.SizeXIns, com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        this.reference2.refresh();
    }

    @Override // com.reandroid.dex.ins.SizeXIns, com.reandroid.dex.ins.Ins
    public void replaceKeys(Key key, Key key2) {
        Key replaceKey;
        super.replaceKeys(key, key2);
        Key key22 = getKey2();
        if (key22 == null || key22 == (replaceKey = key22.replaceKey(key, key2))) {
            return;
        }
        setKey2(replaceKey);
    }

    @Override // com.reandroid.dex.ins.SizeXIns, com.reandroid.dex.ins.Ins
    public Iterator<IdItem> usedIds() {
        return CombiningIterator.two(super.usedIds(), SingleIterator.m208of(getSectionId2()));
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    void appendOperand(SmaliWriter smaliWriter) throws IOException {
        super.appendOperand(smaliWriter);
        smaliWriter.append(", ");
        this.reference2.append(smaliWriter);
    }

    @Override // com.reandroid.dex.ins.SizeXIns, com.reandroid.dex.ins.Ins
    public void fromSmali(SmaliInstruction smaliInstruction) {
        super.fromSmali(smaliInstruction);
        setKey2(smaliInstruction.getKey2());
    }
}
