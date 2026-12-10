package com.reandroid.arsc.coder;

/* loaded from: classes2.dex */
public abstract class CoderComplexData extends Coder {
    abstract ComplexUnit parseUnit(String str);

    @Override // com.reandroid.arsc.coder.Coder
    public EncodeResult encode(String str) {
        Float parseFloat;
        ComplexUnit parseUnit = parseUnit(str);
        if (parseUnit == null || (parseFloat = parseFloat(str.substring(0, str.length() - parseUnit.getSymbol().length()))) == null) {
            return null;
        }
        return new EncodeResult(parseUnit.getValueType(), ComplexUtil.encodeComplex(parseFloat.floatValue(), parseUnit));
    }

    @Override // com.reandroid.arsc.coder.Coder
    boolean canStartWith(char c) {
        return isNumberStart(c);
    }
}
