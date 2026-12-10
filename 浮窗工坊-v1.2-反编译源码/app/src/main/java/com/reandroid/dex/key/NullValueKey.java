package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public class NullValueKey implements Key {
    public static NullValueKey INSTANCE = new NullValueKey();

    @Override // com.reandroid.dex.key.Key
    public Object asObject() {
        return null;
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        return obj == null ? -1 : 0;
    }

    public int hashCode() {
        return 0;
    }

    private NullValueKey() {
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        return obj != null && getClass() == obj.getClass();
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append("null");
    }

    public String toString() {
        return "null";
    }

    public static NullValueKey read(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, 'n');
        SmaliParseException.expect(smaliReader, 'u');
        SmaliParseException.expect(smaliReader, 'l');
        SmaliParseException.expect(smaliReader, 'l');
        return INSTANCE;
    }
}
