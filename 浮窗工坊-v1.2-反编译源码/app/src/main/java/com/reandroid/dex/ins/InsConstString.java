package com.reandroid.dex.ins;

import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.p012id.StringId;

/* loaded from: classes2.dex */
public class InsConstString extends Ins21c implements ConstString {
    public InsConstString() {
        super(Opcode.CONST_STRING);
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

    public InsConstStringJumbo toConstStringJumbo() {
        StringId sectionId = getSectionId();
        if (sectionId == null || !needsConvertToConstStringJumbo(sectionId)) {
            return null;
        }
        InsConstStringJumbo newInstance = Opcode.CONST_STRING_JUMBO.newInstance();
        newInstance.setRegister(getRegister());
        replace(newInstance);
        newInstance.setSectionId(sectionId);
        return newInstance;
    }

    private boolean needsConvertToConstStringJumbo(StringId stringId) {
        int index = stringId.getIndex();
        return index != (65535 & index);
    }
}
