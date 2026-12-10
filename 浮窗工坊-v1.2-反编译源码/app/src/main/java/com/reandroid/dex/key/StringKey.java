package com.reandroid.dex.key;

import androidx.compose.material3.ProgressIndicatorKt;
import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class StringKey implements Key {
    public static final StringKey EMPTY = new StringKey(StringsUtil.EMPTY);
    private final String text;

    private static char getEscaped(char c) {
        if (c == 'n') {
            return '\n';
        }
        if (c == 'b') {
            return '\b';
        }
        if (c == 'f') {
            return '\f';
        }
        if (c == 'r') {
            return '\r';
        }
        if (c == 't') {
            return '\t';
        }
        return c;
    }

    private static boolean isInvalidSimpleName(char c) {
        return c == '(' || c == ')' || c == '[' || c == ']' || c == '{' || c == '}' || c == ';' || c == '/' || c == '\\' || c == ':' || c == '.' || c == '*' || c == '%' || c == '|' || c == '^';
    }

    @Override // com.reandroid.dex.key.Key
    public TypeKey getDeclaring() {
        return null;
    }

    public StringKey(String str) {
        this.text = str;
    }

    public String getString() {
        return this.text;
    }

    public String getEncodedString() {
        return DexUtils.encodeString(getString());
    }

    public String getQuoted() {
        return DexUtils.quoteString(getString());
    }

    public String getAsSimpleName() {
        return encodeSimpleName(getString());
    }

    @Override // com.reandroid.dex.key.Key
    public String asObject() {
        return getString();
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<Key> contents() {
        return CombiningIterator.singleOne(getDeclaring(), SingleIterator.m208of(this));
    }

    @Override // com.reandroid.dex.key.Key
    public Key replaceKey(Key key, Key key2) {
        return key.equals(this) ? key2 : this;
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        append(smaliWriter, false);
    }

    public void append(SmaliWriter smaliWriter, boolean z) throws IOException {
        smaliWriter.append(Typography.quote);
        boolean encodeString = DexUtils.encodeString(smaliWriter, getString());
        smaliWriter.append(Typography.quote);
        if (z && encodeString && smaliWriter.isCommentUnicodeStrings()) {
            String string = getString();
            if (string.length() > 250) {
                string = string.substring(0, ProgressIndicatorKt.FirstLineTailDelay);
            }
            smaliWriter.appendComment("'" + string + "'");
        }
    }

    public void appendSimpleName(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getAsSimpleName());
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof StringKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        return CompareUtil.compare(getString(), ((StringKey) obj).getString());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof StringKey) {
            return ObjectsUtil.equals(getString(), ((StringKey) obj).getString());
        }
        return false;
    }

    public int hashCode() {
        return getString().hashCode();
    }

    public String toString() {
        return getQuoted();
    }

    public static StringKey create(String str) {
        if (str == null) {
            return null;
        }
        if (str.length() == 0) {
            return EMPTY;
        }
        return new StringKey(str);
    }

    public static StringKey parseQuotedString(String str) {
        if (str != null && str.length() >= 2) {
            SmaliReader m157of = SmaliReader.m157of(str);
            if (m157of.get() != 34) {
                return null;
            }
            try {
                m157of.skip(1);
                String readEscapedString = m157of.readEscapedString(Typography.quote);
                if (m157of.available() == 1) {
                    if (m157of.get() == 34) {
                        return create(readEscapedString);
                    }
                }
            } catch (IOException unused) {
            }
        }
        return null;
    }

    public static StringKey read(SmaliReader smaliReader) throws IOException {
        smaliReader.skipSpaces();
        SmaliParseException.expect(smaliReader, Typography.quote);
        String readEscapedString = smaliReader.readEscapedString(Typography.quote);
        SmaliParseException.expect(smaliReader, Typography.quote);
        return create(readEscapedString);
    }

    public static String encodeSimpleName(String str) {
        int length = str.length();
        StringBuilder sb = null;
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            String encodeSimpleName = encodeSimpleName(charAt);
            if (encodeSimpleName != null) {
                if (sb == null) {
                    sb = new StringBuilder();
                    sb.append((CharSequence) str, 0, i);
                }
                sb.append(encodeSimpleName);
            } else if (sb != null) {
                sb.append(charAt);
            }
        }
        return sb == null ? str : sb.toString();
    }

    private static String encodeSimpleName(char c) {
        if (c == ' ') {
            return HexUtil.toHex("\\u", (int) c, 4);
        }
        if (c == '\n') {
            return "\\n";
        }
        if (c == '\r') {
            return "\\r";
        }
        if (c == '\t') {
            return "\\t";
        }
        if (c == '\b') {
            return "\\b";
        }
        if (c == '\f') {
            return "\\f";
        }
        return null;
    }

    public static String decodeEscapedString(String str) {
        return decodeEscapedString(str, 0);
    }

    public static String decodeEscapedString(String str, int i) {
        int length = str.length();
        StringBuilder sb = null;
        int i2 = i;
        boolean z = false;
        while (i2 < length) {
            char charAt = str.charAt(i2);
            if (z) {
                if (sb == null) {
                    sb = new StringBuilder();
                    sb.append((CharSequence) str, i, i2 - 1);
                }
                if (charAt == 'u') {
                    Character decodeNextHex = decodeNextHex(str, i2 + 1);
                    if (decodeNextHex != null) {
                        sb.append(decodeNextHex.charValue());
                        i2 += 4;
                    } else {
                        sb.append(charAt);
                    }
                } else {
                    sb.append(getEscaped(charAt));
                }
                z = false;
            } else if (charAt == '\\') {
                z = true;
            } else if (sb != null) {
                sb.append(charAt);
            }
            i2++;
        }
        return sb == null ? str : sb.toString();
    }

    private static Character decodeNextHex(String str, int i) {
        int i2 = i + 4;
        if (i2 > str.length()) {
            return null;
        }
        int i3 = 0;
        while (i < i2) {
            int decodeHexChar = HexUtil.decodeHexChar(str.charAt(i));
            if (decodeHexChar == -1) {
                return null;
            }
            i3 = (i3 << 4) | decodeHexChar;
            i++;
        }
        return Character.valueOf((char) i3);
    }

    public static StringKey readSimpleName(SmaliReader smaliReader, char c) throws IOException {
        int position = smaliReader.position();
        String readEscapedString = smaliReader.readEscapedString(c);
        SmaliParseException.expect(smaliReader, c);
        smaliReader.skip(-1);
        String validateSimpleName = validateSimpleName(readEscapedString);
        if (validateSimpleName != null) {
            smaliReader.position(position);
            throw new SmaliParseException(validateSimpleName, smaliReader);
        }
        return create(readEscapedString);
    }

    public static StringKey readSimpleName(SmaliReader smaliReader) throws IOException {
        return create(smaliReader.readSimpleNameIgnoreWhitespaces());
    }

    private static String validateSimpleName(String str) {
        int length = str.length();
        if (length == 0) {
            return "Invalid name";
        }
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            if (isInvalidSimpleName(charAt)) {
                return "Invalid name character '" + charAt + "'";
            }
        }
        return null;
    }
}
