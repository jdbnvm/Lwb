package com.reandroid.dex.smali;

/* loaded from: classes2.dex */
public class SmaliReaderSetting {
    private boolean fixGoto = true;
    private boolean validateRegisters = true;

    public boolean isFixGoto() {
        return this.fixGoto;
    }

    public void setFixGoto(boolean z) {
        this.fixGoto = z;
    }

    public boolean isValidateRegisters() {
        return this.validateRegisters;
    }

    public void setValidateRegisters(boolean z) {
        this.validateRegisters = z;
    }
}
