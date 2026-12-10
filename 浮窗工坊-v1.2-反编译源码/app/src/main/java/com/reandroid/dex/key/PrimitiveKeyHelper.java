package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.utils.HexUtil;

/* loaded from: classes2.dex */
class PrimitiveKeyHelper {
    private static boolean isNumbersPrefix(char c) {
        return (c >= '0' && c <= '9') || c == '-' || c == '+' || c == 'N' || c == 'I';
    }

    PrimitiveKeyHelper() {
    }

    public static PrimitiveKey parse(String str) {
        if (str == null || str.length() == 0) {
            return null;
        }
        char charAt = str.charAt(0);
        if (isNumbersPrefix(charAt)) {
            return parseNumbers(str);
        }
        if (charAt == '\'') {
            return parseChar(str);
        }
        if (charAt == 't' || charAt == 'f') {
            return parseBoolean(str);
        }
        return null;
    }

    public static PrimitiveKey readSafe(SmaliReader smaliReader) {
        if (smaliReader.finished()) {
            return null;
        }
        int position = smaliReader.position();
        char ascii = smaliReader.getASCII(position);
        if (isNumbersPrefix(ascii)) {
            return readNumbers(smaliReader);
        }
        if (ascii == '\'') {
            return readChar(smaliReader);
        }
        if (ascii == 't' || ascii == 'f') {
            return readBoolean(smaliReader);
        }
        smaliReader.position(position);
        return null;
    }

    private static PrimitiveKey readChar(SmaliReader smaliReader) {
        int position = smaliReader.position();
        if (smaliReader.read() != 39) {
            smaliReader.position(position);
            return null;
        }
        char readASCII = smaliReader.readASCII();
        if (readASCII == '\\') {
            char readASCII2 = smaliReader.readASCII();
            if (readASCII2 == 'u') {
                try {
                    readASCII = (char) HexUtil.parseHex(smaliReader.readString(4));
                } catch (NumberFormatException unused) {
                    smaliReader.position(position);
                    return null;
                }
            } else if (readASCII2 == 'b') {
                readASCII = '\b';
            } else if (readASCII2 == 'f') {
                readASCII = '\f';
            } else if (readASCII2 == 'n') {
                readASCII = '\n';
            } else if (readASCII2 == 'r') {
                readASCII = '\r';
            } else {
                if (readASCII2 != 't') {
                    smaliReader.position(position);
                    return null;
                }
                readASCII = '\t';
            }
        }
        if (smaliReader.read() != 39) {
            smaliReader.position(position);
            return null;
        }
        return PrimitiveKey.m144of(readASCII);
    }

    private static PrimitiveKey parseChar(String str) {
        char c;
        if (str.length() < 3 || str.charAt(0) != '\'') {
            return null;
        }
        int length = str.length() - 1;
        if (str.charAt(length) != '\'') {
            return null;
        }
        String substring = str.substring(1, length);
        char charAt = substring.charAt(0);
        if (substring.length() == 1) {
            return PrimitiveKey.m144of(charAt);
        }
        if (charAt != '\\') {
            return null;
        }
        char charAt2 = substring.charAt(1);
        if (charAt2 == 'u') {
            if (substring.length() == 6) {
                try {
                    return PrimitiveKey.m144of((char) HexUtil.parseHex(substring.substring(2)));
                } catch (NumberFormatException unused) {
                }
            }
        } else if (substring.length() == 2) {
            if (charAt2 == 'b') {
                c = '\b';
            } else if (charAt2 == 'f') {
                c = '\f';
            } else if (charAt2 == 'n') {
                c = '\n';
            } else if (charAt2 == 'r') {
                c = '\r';
            } else if (charAt2 == 't') {
                c = '\t';
            }
            return PrimitiveKey.m144of(c);
        }
        return null;
    }

    private static PrimitiveKey readBoolean(SmaliReader smaliReader) {
        int position = smaliReader.position();
        char readASCII = smaliReader.readASCII();
        if (readASCII == 't') {
            if (smaliReader.read() == 114 && smaliReader.read() == 117 && smaliReader.read() == 101) {
                return PrimitiveKey.m151of(true);
            }
        } else if (readASCII == 'f' && smaliReader.read() == 97 && smaliReader.read() == 108 && smaliReader.read() == 115 && smaliReader.read() == 101) {
            return PrimitiveKey.m151of(false);
        }
        smaliReader.position(position);
        return null;
    }

    private static PrimitiveKey parseBoolean(String str) {
        if (str.equals("true")) {
            return PrimitiveKey.m151of(true);
        }
        if (str.equals("false")) {
            return PrimitiveKey.m151of(false);
        }
        return null;
    }

    private static PrimitiveKey readNumbers(SmaliReader smaliReader) {
        int position = smaliReader.position();
        char readASCII = smaliReader.readASCII();
        if (readASCII == '-' || readASCII == '+') {
            readASCII = smaliReader.readASCII();
        }
        char readASCII2 = !smaliReader.finished() ? smaliReader.readASCII() : (char) 0;
        smaliReader.position(position);
        String readStringForNumber = smaliReader.readStringForNumber();
        if (readASCII == '0' && readASCII2 == 'x') {
            try {
                return readHex(readStringForNumber);
            } catch (NumberFormatException unused) {
                smaliReader.position(position);
                return null;
            }
        }
        if (readStringForNumber.charAt(0) == '+') {
            readStringForNumber = readStringForNumber.substring(1);
        }
        try {
            if (isFloatOrDouble(readStringForNumber)) {
                return parseFloatOrDouble(readStringForNumber);
            }
            return parsePlainNumber(readStringForNumber);
        } catch (NumberFormatException unused2) {
            smaliReader.position(position);
            return null;
        }
    }

    private static PrimitiveKey parseNumbers(String str) {
        int i;
        char charAt = str.charAt(0);
        int length = str.length();
        if (length <= 1 || !(charAt == '-' || charAt == '+')) {
            i = 0;
        } else {
            charAt = str.charAt(1);
            i = 1;
        }
        int i2 = i + 1;
        char charAt2 = length > i2 ? str.charAt(i2) : (char) 0;
        if (charAt == '0' && charAt2 == 'x') {
            try {
                return readHex(str);
            } catch (NumberFormatException unused) {
                return null;
            }
        }
        if (str.charAt(0) == '+') {
            str = str.substring(1);
        }
        try {
            if (isFloatOrDouble(str)) {
                return parseFloatOrDouble(str);
            }
            return parsePlainNumber(str);
        } catch (NumberFormatException unused2) {
            return null;
        }
    }

    private static PrimitiveKey parsePlainNumber(String str) {
        char charAt = str.charAt(str.length() - 1);
        if (charAt == 'L' || charAt == 'l') {
            return PrimitiveKey.m149of(Long.parseLong(str.substring(0, str.length() - 1)));
        }
        return PrimitiveKey.m147of(Integer.parseInt(str));
    }

    private static PrimitiveKey parseFloatOrDouble(String str) {
        int length = str.length() - 1;
        if (str.charAt(length) == 'f') {
            return PrimitiveKey.m146of(Float.parseFloat(str.substring(0, length)));
        }
        return PrimitiveKey.m145of(Double.parseDouble(str));
    }

    private static boolean isFloatOrDouble(String str) {
        return str.indexOf(46) >= 0 || str.contains("NaN") || str.contains("Infinity");
    }

    private static PrimitiveKey readHex(String str) {
        char charAt = str.charAt(str.length() - 1);
        if (charAt == 'L') {
            return PrimitiveKey.m149of(HexUtil.parseHexLong(str));
        }
        if (charAt == 'S' || charAt == 's') {
            return PrimitiveKey.m150of(HexUtil.parseHexShort(str));
        }
        if (charAt == 't') {
            return PrimitiveKey.m143of(HexUtil.parseHexByte(str));
        }
        return PrimitiveKey.m147of(HexUtil.parseHexInteger(str));
    }
}
