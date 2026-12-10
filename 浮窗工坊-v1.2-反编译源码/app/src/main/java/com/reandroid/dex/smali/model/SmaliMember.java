package com.reandroid.dex.smali.model;

import com.reandroid.dex.common.HiddenApiFlag;
import com.reandroid.dex.key.MemberKey;
import com.reandroid.dex.program.MemberProgram;

/* loaded from: classes2.dex */
public abstract class SmaliMember extends SmaliDef implements MemberProgram {
    private int hiddenApiFlagsValue = HiddenApiFlag.NO_RESTRICTION;

    @Override // com.reandroid.dex.smali.model.SmaliDef, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public abstract MemberKey getKey();

    @Override // com.reandroid.dex.program.MemberProgram
    public int getHiddenApiFlagsValue() {
        return this.hiddenApiFlagsValue;
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public void setHiddenApiFlagsValue(int i) {
        this.hiddenApiFlagsValue = i;
    }
}
