package com.reandroid.dex.smali.model;

import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.value.DexValueType;
import com.reandroid.utils.HexUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliValueChar extends SmaliValueNumber<Integer> {
    private char value;

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public int getWidth() {
        return 2;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public Integer getNumber() {
        return Integer.valueOf(getValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public void setNumber(Integer num) {
        setValue((char) num.intValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public long getValueAsLong() {
        return getValue();
    }

    public char getValue() {
        return this.value;
    }

    public void setValue(char c) {
        this.value = c;
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber, com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyItem
    public PrimitiveKey getKey() {
        return PrimitiveKey.m144of(getValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber, com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        setValue(((PrimitiveKey.CharKey) key).value());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue
    public DexValueType<?> getValueType() {
        return DexValueType.CHAR;
    }

    @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        DexUtils.appendSingleQuotedChar(smaliWriter, getValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        smaliReader.skipSpaces();
        if (smaliReader.read() != 39) {
            smaliReader.skip(-1);
            throw new SmaliParseException("Missing start \"'\"", smaliReader);
        }
        char readASCII = smaliReader.readASCII();
        if (readASCII == '\\') {
            readASCII = smaliReader.readASCII();
            if (readASCII == 'u') {
                try {
                    readASCII = (char) HexUtil.parseHex(smaliReader.readString(4));
                } catch (NumberFormatException unused) {
                    smaliReader.skip(-4);
                    throw new SmaliParseException("Invalid four-char hex encoded char", smaliReader);
                }
            } else if (readASCII == 'b') {
                readASCII = '\b';
            } else if (readASCII == 'f') {
                readASCII = '\f';
            } else if (readASCII == 'n') {
                readASCII = '\n';
            } else if (readASCII == 'r') {
                readASCII = '\r';
            } else if (readASCII == 't') {
                readASCII = '\t';
            }
        }
        setValue(readASCII);
        if (smaliReader.read() == 39) {
            return;
        }
        smaliReader.skip(-2);
        throw new SmaliParseException("Missing end \"'\"", smaliReader);
    }
}
