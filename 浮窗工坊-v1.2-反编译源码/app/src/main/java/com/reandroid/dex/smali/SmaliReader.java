package com.reandroid.dex.smali;

import com.reandroid.common.ByteSource;
import com.reandroid.common.Origin;
import com.reandroid.common.TextPosition;
import com.reandroid.dex.key.Key;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.p014io.IOUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashSet;
import java.util.Set;
import kotlin.UByte;

/* loaded from: classes2.dex */
public class SmaliReader {
    private final ByteSource byteSource;
    private Set<Key> internedItems;
    private Origin origin;
    private int position;
    private SmaliReaderSetting readerSetting;

    private static int base10Digit(byte b) {
        if (b < 48 || b > 57) {
            return -1;
        }
        return b - 48;
    }

    private static char decodeSkippedChar(char c) {
        if (c == 'b') {
            return '\b';
        }
        if (c == 'f') {
            return '\f';
        }
        if (c == 'n') {
            return '\n';
        }
        if (c == 'r') {
            return '\r';
        }
        if (c != 't') {
            return c;
        }
        return '\t';
    }

    private static boolean isLineEnd(byte b) {
        return b == 10 || b == 13 || b == 35;
    }

    private static boolean isNumber(byte b) {
        if (b >= 48 && b <= 57) {
            return true;
        }
        if (b < 97 || b > 122) {
            return (b >= 65 && b <= 90) || b == 43 || b == 45 || b == 46;
        }
        return true;
    }

    private boolean isSimpleNameEnd(char c) {
        if (c == '$' || c == '+' || c == '-') {
            return false;
        }
        return c <= '/' || c == '=' || c == ':' || c == ';' || c == '[' || c == '\\' || c == ']' || c == '^' || c == '{' || c == '|' || c == '}';
    }

    public static boolean isSpace(byte b) {
        return b == 9 || b == 32;
    }

    public static boolean isWhiteSpace(byte b) {
        return b == 9 || b == 10 || b == 13 || b == 32;
    }

    public SmaliReader(ByteSource byteSource) {
        this.byteSource = byteSource;
    }

    public SmaliReader(byte[] bArr) {
        this(ByteSource.m102of(bArr));
    }

    public SmaliReaderSetting getReaderSetting() {
        SmaliReaderSetting smaliReaderSetting = this.readerSetting;
        if (smaliReaderSetting != null) {
            return smaliReaderSetting;
        }
        SmaliReaderSetting smaliReaderSetting2 = new SmaliReaderSetting();
        this.readerSetting = smaliReaderSetting2;
        return smaliReaderSetting2;
    }

    public void setReaderSetting(SmaliReaderSetting smaliReaderSetting) {
        this.readerSetting = smaliReaderSetting;
    }

    public boolean isFixGoto() {
        SmaliReaderSetting smaliReaderSetting = this.readerSetting;
        return smaliReaderSetting == null || smaliReaderSetting.isFixGoto();
    }

    public boolean isValidateRegisters() {
        SmaliReaderSetting smaliReaderSetting = this.readerSetting;
        return smaliReaderSetting == null || smaliReaderSetting.isValidateRegisters();
    }

    public void reset() {
        position(0);
        this.internedItems = null;
    }

    public int position() {
        return this.position;
    }

    public void position(int i) {
        this.position = i;
    }

    public int available() {
        return this.byteSource.length() - this.position;
    }

    public boolean finished() {
        return available() == 0;
    }

    public void offset(int i) {
        position(position() + i);
    }

    public byte get() {
        return get(position());
    }

    public char getASCII(int i) {
        return (char) (get(i) & UByte.MAX_VALUE);
    }

    public byte get(int i) {
        return this.byteSource.read(i);
    }

    public char readASCII() {
        return (char) (read() & UByte.MAX_VALUE);
    }

    public byte read() {
        int i = this.position;
        this.position = i + 1;
        return this.byteSource.read(i);
    }

    public String getString(int i) {
        return new String(getBytes(i), StandardCharsets.UTF_8);
    }

    public String readString(int i) {
        return new String(readBytes(i), StandardCharsets.UTF_8);
    }

    public String readEscapedString(char c) throws IOException {
        int position = position();
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        boolean z2 = false;
        while (!finished()) {
            char readASCII = readASCII();
            if (readASCII > 127) {
                z2 = true;
            }
            if (z) {
                sb.append(decodeSkipped(this, readASCII));
                z = false;
            } else if (readASCII == '\\') {
                z = true;
            } else {
                if (readASCII == c) {
                    skip(-1);
                    if (z2) {
                        int position2 = position() - position;
                        position(position);
                        return decodeEscapedString(readString(position2));
                    }
                    return sb.toString();
                }
                sb.append(readASCII);
            }
        }
        skip(-1);
        throw new SmaliParseException("Missing character '" + c + "'", this);
    }

    public String readSimpleNameIgnoreWhitespaces() throws IOException {
        skipWhitespacesOrComment();
        String readSimpleName = readSimpleName();
        skipWhitespacesOrComment();
        return readSimpleName;
    }

    public String readSimpleName() throws IOException {
        int position = position();
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        boolean z2 = false;
        while (true) {
            if (finished()) {
                break;
            }
            char readASCII = readASCII();
            if (readASCII > 127) {
                z2 = true;
            }
            if (z) {
                sb.append(decodeSkipped(this, readASCII));
                z = false;
            } else if (readASCII == '\\') {
                z = true;
            } else {
                if (isSimpleNameEnd(readASCII)) {
                    skip(-1);
                    break;
                }
                sb.append(readASCII);
            }
        }
        int position2 = position() - position;
        if (position2 == 0) {
            throw new SmaliParseException("Expecting simple name", this);
        }
        if (z2) {
            position(position);
            return decodeEscapedString(readString(position2));
        }
        return sb.toString();
    }

    public String readStringForNumber() {
        int indexOfLineEnd = indexOfLineEnd();
        StringBuilder sb = new StringBuilder();
        int i = 0;
        for (int position = position(); position < indexOfLineEnd; position++) {
            byte b = get(position);
            if (!isNumber(b)) {
                break;
            }
            sb.append((char) (b & UByte.MAX_VALUE));
            i++;
        }
        skip(i);
        return sb.toString();
    }

    public int readInteger() throws IOException {
        byte b = get();
        int i = 0;
        boolean z = b == 45;
        if (z || b == 43) {
            skip(1);
        }
        int position = position();
        while (!finished()) {
            int base10Digit = base10Digit(read());
            if (base10Digit == -1 || i < 0) {
                skip(-1);
                break;
            }
            i = (i * 10) + base10Digit;
        }
        if (position == position()) {
            throw new SmaliParseException("Invalid integer format", this);
        }
        if (i >= 0) {
            return z ? -i : i;
        }
        skip(-1);
        throw new SmaliParseException("Integer overflow", this);
    }

    public byte[] readBytes(int i) {
        byte[] bytes = getBytes(i);
        offset(i);
        return bytes;
    }

    public byte[] getBytes(int i) {
        byte[] bArr = new byte[i];
        int position = position();
        for (int i2 = 0; i2 < i; i2++) {
            bArr[i2] = get(position + i2);
        }
        return bArr;
    }

    public boolean startsWith(byte[] bArr) {
        return startsWith(bArr, position());
    }

    public boolean startsWith(byte[] bArr, int i) {
        if (available() < bArr.length) {
            return false;
        }
        int length = bArr.length;
        for (int i2 = 0; i2 < length; i2++) {
            if (bArr[i2] != get(i + i2)) {
                return false;
            }
        }
        return true;
    }

    public int startsWithSqueezeSpaces(byte[] bArr) {
        int position = position();
        int available = available();
        int length = bArr.length;
        if (available != 0 && length != 0) {
            int i = 0;
            boolean z = false;
            for (int i2 = 0; i2 < available; i2++) {
                byte b = get(position + i2);
                if (b != 32) {
                    z = false;
                } else if (z) {
                    continue;
                } else {
                    z = true;
                }
                if (i == length) {
                    return i2;
                }
                byte b2 = bArr[i];
                i++;
                if (b != b2) {
                    return -1;
                }
            }
            if (i == length) {
                return length;
            }
        }
        return -1;
    }

    public int indexOf(char c) {
        return indexOf((byte) c);
    }

    public int indexOfWhiteSpace() {
        int position = position();
        int available = available() + position;
        while (position < available) {
            if (isWhiteSpace(get(position))) {
                return position;
            }
            position++;
        }
        return available;
    }

    public int indexOfWhiteSpaceOrComment() {
        int position = position();
        int available = available() + position;
        while (position < available) {
            if (isWhiteSpaceOrComment(get(position))) {
                return position;
            }
            position++;
        }
        return available;
    }

    public int indexOfLineEnd() {
        int position = position();
        int available = available() + position;
        while (position < available) {
            if (isLineEnd(get(position))) {
                return position;
            }
            position++;
        }
        return available;
    }

    public int indexOf(byte b) {
        return indexOf(position(), b);
    }

    public int indexOf(int i, byte b) {
        return this.byteSource.indexOf(i, b);
    }

    public int indexOfBeforeLineEnd(char c) {
        int position = position();
        int available = available() + position;
        while (position < available) {
            byte b = get(position);
            if (c == b) {
                return position;
            }
            if (isLineEnd(b)) {
                return -1;
            }
            position++;
        }
        return -1;
    }

    public int indexOf(byte[] bArr) {
        int length = bArr.length;
        if (length == 0) {
            return -1;
        }
        int position = position();
        int available = (available() + position) - length;
        while (position <= available) {
            if (equalsAt(position, bArr)) {
                return position;
            }
            position++;
        }
        return -1;
    }

    private boolean equalsAt(int i, byte[] bArr) {
        int length = bArr.length;
        if (length > available() - i) {
            return false;
        }
        for (int i2 = 0; i2 < length; i2++) {
            if (bArr[i2] != get(i2 + i)) {
                return false;
            }
        }
        return true;
    }

    public boolean skipWhitespacesOrComment() {
        boolean z = false;
        if (finished()) {
            return false;
        }
        if (get() == 35) {
            nextLine();
            z = true;
        }
        while (skipWhitespaces()) {
            if (get() == 35) {
                nextLine();
                z = true;
            } else {
                z = true;
            }
        }
        return z;
    }

    public boolean skipWhitespaces() {
        if (finished()) {
            return false;
        }
        int position = position();
        int available = available() + position;
        int i = position;
        int i2 = i;
        while (i < available && isWhiteSpace(get(i))) {
            i2 = i + 1;
            i = i2;
        }
        if (i2 != position) {
            position(i2);
            if (i2 != available) {
                return true;
            }
        }
        return false;
    }

    public boolean skipSpaces() {
        int position = position();
        int available = available() + position;
        int i = position;
        while (true) {
            if (i >= available) {
                i = position;
                break;
            }
            if (!isSpace(get(i))) {
                break;
            }
            i++;
        }
        if (i == position) {
            return false;
        }
        position(i);
        return true;
    }

    public boolean skipIfChar(char c) {
        int position = position();
        if (finished() || getASCII(position) != c) {
            return false;
        }
        position(position + 1);
        return true;
    }

    public void nextLine() {
        int indexOf = indexOf('\n');
        if (indexOf < 0) {
            indexOf = position() + available();
        }
        position(indexOf);
    }

    public void skip(int i) {
        int available = available();
        if (i > available) {
            i = available;
        }
        position(i + position());
    }

    public Origin getCurrentOrigin() {
        return getOrigin(position());
    }

    public Origin getCurrentOrigin(boolean z) {
        return getOrigin(position(), z);
    }

    public Origin getOrigin(int i) {
        return getOrigin(i, true);
    }

    public Origin getOrigin(int i, boolean z) {
        return getOrigin().createChild(new SmaliTextPosition(this.byteSource, i, z));
    }

    public Origin getOrigin() {
        Origin origin = this.origin;
        if (origin != null) {
            return origin;
        }
        Origin newRoot = Origin.newRoot();
        this.origin = newRoot;
        return newRoot;
    }

    public void setOrigin(Origin origin) {
        this.origin = origin;
    }

    public boolean checkInterned(Key key) {
        if (key == null) {
            return false;
        }
        Set set = this.internedItems;
        if (set == null) {
            set = new HashSet();
            this.internedItems = set;
        }
        return !set.add(key);
    }

    public String toString() {
        return getCurrentOrigin().toString();
    }

    public static boolean isWhiteSpaceOrComment(byte b) {
        return isWhiteSpace(b) || b == 35;
    }

    private static char decodeSkipped(SmaliReader smaliReader, char c) {
        if (c == 'u') {
            return decodeFourHex(smaliReader);
        }
        return decodeSkippedChar(c);
    }

    private static char decodeFourHex(SmaliReader smaliReader) {
        return (char) ((((((HexUtil.decodeHexChar(smaliReader.read()) << 4) | HexUtil.decodeHexChar(smaliReader.read())) << 4) | HexUtil.decodeHexChar(smaliReader.read())) << 4) | HexUtil.decodeHexChar(smaliReader.read()));
    }

    public static String decodeEscapedString(String str) {
        StringBuilder sb = new StringBuilder();
        int length = str.length();
        int i = 0;
        boolean z = false;
        while (i < length) {
            char charAt = str.charAt(i);
            if (z) {
                if (charAt == 'u') {
                    char charAt2 = str.charAt(i + 1);
                    char charAt3 = str.charAt(i + 2);
                    char charAt4 = str.charAt(i + 3);
                    i += 4;
                    sb.append(decodeHex(charAt2, charAt3, charAt4, str.charAt(i)));
                } else {
                    sb.append(decodeSkippedChar(charAt));
                }
                z = false;
            } else if (charAt == '\\') {
                z = true;
            } else {
                sb.append(charAt);
            }
            i++;
        }
        return sb.toString();
    }

    private static char decodeHex(char c, char c2, char c3, char c4) {
        return (char) ((((((HexUtil.decodeHexChar(c) << 4) | HexUtil.decodeHexChar(c2)) << 4) | HexUtil.decodeHexChar(c3)) << 4) | HexUtil.decodeHexChar(c4));
    }

    /* renamed from: of */
    public static SmaliReader m157of(String str) {
        SmaliReader smaliReader = new SmaliReader(str.getBytes(StandardCharsets.UTF_8));
        smaliReader.setOrigin(Origin.createNew("<text-source>"));
        return smaliReader;
    }

    /* renamed from: of */
    public static SmaliReader m155of(File file) throws IOException {
        SmaliReader smaliReader = new SmaliReader(IOUtil.readFully(file));
        smaliReader.setOrigin(Origin.createNew(file));
        return smaliReader;
    }

    /* renamed from: of */
    public static SmaliReader m156of(InputStream inputStream) throws IOException {
        SmaliReader smaliReader = new SmaliReader(IOUtil.readFully(inputStream));
        smaliReader.setOrigin(Origin.createNew("<" + inputStream.getClass().getName() + ">"));
        return smaliReader;
    }

    static class SmaliTextPosition extends TextPosition {
        private ByteSource byteSource;
        private final int position;
        private final boolean withDescription;

        public SmaliTextPosition(ByteSource byteSource, int i, boolean z) {
            this.byteSource = byteSource;
            this.position = i;
            this.withDescription = z;
        }

        @Override // com.reandroid.common.TextPosition
        public int getLineNumber() {
            computeValues();
            return super.getLineNumber();
        }

        @Override // com.reandroid.common.TextPosition
        public int getColumnNumber() {
            computeValues();
            return super.getColumnNumber();
        }

        private void computeValues() {
            int i;
            int i2;
            ByteSource byteSource = this.byteSource;
            if (byteSource == null) {
                return;
            }
            this.byteSource = null;
            int i3 = 1;
            try {
                int min = NumbersUtil.min(this.position, byteSource.length());
                i2 = 1;
                i = 1;
                for (int i4 = 0; i4 < min; i4++) {
                    try {
                        if (byteSource.read(i4) == 10) {
                            i2++;
                            i = 1;
                        } else {
                            i++;
                        }
                    } catch (Throwable th) {
                        th = th;
                        i3 = i2;
                        setDescription(th.getMessage());
                        i2 = i3;
                        setLineNumber(i2);
                        setColumnNumber(i);
                        this.byteSource = null;
                    }
                }
                setDescription(computePositionDescription(byteSource));
            } catch (Throwable th2) {
                th = th2;
                i = 1;
            }
            setLineNumber(i2);
            setColumnNumber(i);
            this.byteSource = null;
        }

        private String computePositionDescription(ByteSource byteSource) {
            if (!this.withDescription) {
                return null;
            }
            int i = this.position;
            if (i >= byteSource.length()) {
                return "EOF";
            }
            StringBuilder sb = new StringBuilder("\n");
            int i2 = i;
            while (byteSource.read(i2) != 10 && i2 != 0) {
                i2--;
            }
            if (byteSource.read(i2) == 10) {
                i2++;
            }
            if (i - i2 > 38) {
                i2 = i - 38;
            }
            int indexOf = byteSource.length() - i > 1 ? byteSource.indexOf(i2, (byte) 10) : -1;
            if (indexOf < 0) {
                indexOf = (i == 0 ? i2 : i) + (byteSource.length() - i);
            }
            if (indexOf - i > 38) {
                indexOf = i + 38;
            }
            for (int i3 = i2; i3 < indexOf; i3++) {
                sb.append((char) (byteSource.read(i3) & UByte.MAX_VALUE));
            }
            sb.append('\n');
            while (i2 < i) {
                sb.append(' ');
                i2++;
            }
            sb.append('^');
            return sb.toString();
        }
    }
}
