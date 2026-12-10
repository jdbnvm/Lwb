package com.reandroid.dex.debug;

import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDebugElement;
import com.reandroid.dex.smali.model.SmaliDebugRegister;
import com.reandroid.utils.CompareUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
abstract class DebugRegisterNumber extends DebugElementBlock {
    private final Ule128Item registerNumber;

    DebugRegisterNumber(int i, int i2) {
        super(i + 1, i2);
        Ule128Item ule128Item = new Ule128Item();
        this.registerNumber = ule128Item;
        addChild(1, ule128Item);
    }

    DebugRegisterNumber(int i, DebugElementType<?> debugElementType) {
        this(i, debugElementType.getFlag());
    }

    public int getRegisterNumber() {
        return this.registerNumber.get();
    }

    public void setRegister(int i) {
        this.registerNumber.set(i);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        if (isValid()) {
            getSmaliDirective().append(smaliWriter);
            smaliWriter.appendRegister(getRegisterNumber());
        }
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void merge(DebugElementBlock debugElementBlock) {
        super.merge(debugElementBlock);
        this.registerNumber.set(((DebugRegisterNumber) debugElementBlock).registerNumber.get());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        setRegister(((SmaliDebugRegister) ((SmaliDebugElement) smali)).getRegister().getValue());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    int compareDetailElement(DebugElementBlock debugElementBlock) {
        return CompareUtil.compare(getRegisterNumber(), ((DebugRegisterNumber) debugElementBlock).getRegisterNumber());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DebugRegisterNumber debugRegisterNumber = (DebugRegisterNumber) obj;
            if (getFlag() == debugRegisterNumber.getFlag() && this.registerNumber.get() == debugRegisterNumber.registerNumber.get()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public int hashCode() {
        return (getFlag() * 31) + this.registerNumber.get();
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public String toString() {
        return getElementType() + " v" + getRegisterNumber();
    }
}
