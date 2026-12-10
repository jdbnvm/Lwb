package com.reandroid.arsc.coder;

import com.reandroid.arsc.value.ValueType;
import com.reandroid.utils.HexUtil;

/* loaded from: classes2.dex */
public class CoderUnknownReferenceId extends Coder {
    public static final CoderUnknownReferenceId INS = new CoderUnknownReferenceId();
    private static final int LENGTH = 11;
    private static final String PREFIX = "@0x";
    private static final char PREFIX_CHAR = '@';

    @Override // com.reandroid.arsc.coder.Coder
    boolean canStartWith(char c) {
        return c == '@';
    }

    @Override // com.reandroid.arsc.coder.Coder
    public EncodeResult encode(String str) {
        Integer parseHex;
        if (str == null || str.length() != 11 || !str.startsWith(PREFIX) || (parseHex = parseHex(str.substring(1))) == null) {
            return null;
        }
        return new EncodeResult(getValueType(), parseHex.intValue());
    }

    @Override // com.reandroid.arsc.coder.Coder
    public String decode(int i) {
        return HexUtil.toHex8(PREFIX, i);
    }

    @Override // com.reandroid.arsc.coder.Coder
    public ValueType getValueType() {
        return ValueType.REFERENCE;
    }
}
