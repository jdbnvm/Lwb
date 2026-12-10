package com.reandroid.dex.ins;

import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.p012id.StringId;

/* loaded from: classes2.dex */
public class InsConstStringJumbo extends Ins31c implements ConstString {
    public InsConstStringJumbo() {
        super(Opcode.CONST_STRING_JUMBO);
    }

    @Override // com.reandroid.dex.ins.ConstString
    public String getString() {
        StringId stringId = getStringId();
        if (stringId != null) {
            return stringId.getString();
        }
        return null;
    }

    @Override // com.reandroid.dex.ins.ConstString
    public void setString(StringKey stringKey) {
        super.setKey(stringKey);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public int getRegister() {
        return getRegister(0);
    }

    @Override // com.reandroid.dex.ins.RegistersSet
    public void setRegister(int i) {
        setRegister(0, i);
    }

    public StringId getStringId() {
        return getSectionId();
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public StringId getSectionId() {
        return (StringId) super.getSectionId();
    }

    @Override // com.reandroid.dex.ins.SizeXIns
    public StringKey getKey() {
        return (StringKey) super.getKey();
    }

    public InsConstString toConstString() {
        StringId sectionId;
        if (getParent() == null || (sectionId = getSectionId()) == null || !needsConvertToConstString(sectionId)) {
            return null;
        }
        InsConstString insConstString = (InsConstString) replace(Opcode.CONST_STRING);
        insConstString.setRegister(getRegister());
        insConstString.setSectionId(sectionId);
        return insConstString;
    }

    private boolean needsConvertToConstString(StringId stringId) {
        int index = stringId.getIndex();
        return index == (65535 & index);
    }
}
