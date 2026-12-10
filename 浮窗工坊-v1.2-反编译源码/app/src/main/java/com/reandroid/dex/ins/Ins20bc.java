package com.reandroid.dex.ins;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;

/* loaded from: classes2.dex */
public class Ins20bc extends Size4Ins {
    public Ins20bc(Opcode<?> opcode) {
        super(opcode, true);
    }

    public int getVerificationError() {
        return getByteUnsigned(1) & 63;
    }

    public void setVerificationError(int i) {
        setByte(1, (getByteUnsigned(1) & 192) | (i & 63));
    }

    public int getReferenceTypeValue() {
        return (getByteUnsigned(1) >> 6) & 3;
    }

    public void setReferenceTypeValue(int i) {
        setByte(1, (getByteUnsigned(1) & 63) | ((i & 3) << 6));
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public SectionType<? extends IdItem> getSectionType() {
        return SectionType.getReferenceType(getReferenceTypeValue());
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public void setKey(Key key) {
        setSectionType(SectionType.getIdSectionType(key));
        super.setKey(key);
    }

    public void setSectionType(SectionType<?> sectionType) {
        setReferenceTypeValue(sectionType.getReferenceType());
    }

    @Override // com.reandroid.dex.ins.Size4Ins, com.reandroid.dex.ins.SizeXIns
    public int getData() {
        return getShortUnsigned(2);
    }

    @Override // com.reandroid.dex.ins.Size4Ins, com.reandroid.dex.ins.SizeXIns
    public void setData(int i) {
        setShort(2, i);
    }
}
