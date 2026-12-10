package com.reandroid.dex.debug;

import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DebugRestartLocalBlock extends DebugRegisterNumber {
    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public /* bridge */ /* synthetic */ void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        super.appendLabelName(smaliWriter);
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public /* bridge */ /* synthetic */ boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public /* bridge */ /* synthetic */ void fromSmali(Smali smali) {
        super.fromSmali(smali);
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber
    public /* bridge */ /* synthetic */ int getRegisterNumber() {
        return super.getRegisterNumber();
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public /* bridge */ /* synthetic */ int hashCode() {
        return super.hashCode();
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public /* bridge */ /* synthetic */ void merge(DebugElementBlock debugElementBlock) {
        super.merge(debugElementBlock);
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber
    public /* bridge */ /* synthetic */ void setRegister(int i) {
        super.setRegister(i);
    }

    @Override // com.reandroid.dex.debug.DebugRegisterNumber, com.reandroid.dex.debug.DebugElementBlock
    public /* bridge */ /* synthetic */ String toString() {
        return super.toString();
    }

    public DebugRestartLocalBlock() {
        super(0, DebugElementType.RESTART_LOCAL);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugRestartLocalBlock> getElementType() {
        return DebugElementType.RESTART_LOCAL;
    }
}
