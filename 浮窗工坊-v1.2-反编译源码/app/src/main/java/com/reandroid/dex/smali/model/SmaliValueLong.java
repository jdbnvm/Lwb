package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.value.DexValueType;
import com.reandroid.utils.HexUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliValueLong extends SmaliValueNumber<Long> {
    private long value;

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public int getWidth() {
        return 8;
    }

    public SmaliValueLong() {
        this(0L);
    }

    public SmaliValueLong(long j) {
        this.value = j;
    }

    public long getValue() {
        return this.value;
    }

    public void setValue(long j) {
        this.value = j;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public Long getNumber() {
        return Long.valueOf(getValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public void setNumber(Long l) {
        setValue(l.longValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber
    public long getValueAsLong() {
        return getValue();
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber, com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyItem
    public PrimitiveKey getKey() {
        return PrimitiveKey.m149of(getValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValueNumber, com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        setValue(((PrimitiveKey.LongKey) key).value());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue
    public DexValueType<?> getValueType() {
        return DexValueType.LONG;
    }

    @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendHex(getValue());
    }

    @Override // com.reandroid.dex.smali.model.SmaliValue, com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        long parseLong;
        char charAt;
        smaliReader.skipSpaces();
        int position = smaliReader.position();
        try {
            String readStringForNumber = smaliReader.readStringForNumber();
            if (readStringForNumber.indexOf(120) > 0) {
                parseLong = HexUtil.parseHexLong(readStringForNumber);
            } else {
                int length = readStringForNumber.length() - 1;
                if (length > 0 && ((charAt = readStringForNumber.charAt(length)) == 'L' || charAt == 'l')) {
                    readStringForNumber = readStringForNumber.substring(0, length);
                }
                parseLong = Long.parseLong(readStringForNumber);
            }
            setValue(parseLong);
        } catch (NumberFormatException e) {
            smaliReader.position(position);
            throw new SmaliParseException(e.getMessage(), smaliReader);
        }
    }
}
