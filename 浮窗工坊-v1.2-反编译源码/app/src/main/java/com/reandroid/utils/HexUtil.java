package com.reandroid.utils;

import kotlin.UByte;
import org.p017jf.dexlib2.analysis.RegisterType;

/* loaded from: classes2.dex */
public class HexUtil {
    public static int decodeHexChar(char c) {
        if (c <= '9' && c >= '0') {
            return c - '0';
        }
        if (c <= 'f' && c >= 'a') {
            return c - 'W';
        }
        if (c > 'F' || c < 'A') {
            return -1;
        }
        return c - '7';
    }

    public static boolean isHexChar(char c) {
        if (c <= '9' && c >= '0') {
            return true;
        }
        if (c > 'f' || c < 'a') {
            return c <= 'F' && c >= 'A';
        }
        return true;
    }

    public static char toHexChar(int i) {
        int i2;
        if (i < 0) {
            return (char) 0;
        }
        if (i < 10) {
            i2 = i + 48;
        } else {
            if (i > 16) {
                return (char) 0;
            }
            i2 = i + 87;
        }
        return (char) i2;
    }

    public static char toHexCharUpper(int i) {
        int i2;
        if (i < 0) {
            return (char) 0;
        }
        if (i < 10) {
            i2 = i + 48;
        } else {
            if (i > 16) {
                return (char) 0;
            }
            i2 = i + 55;
        }
        return (char) i2;
    }

    public static String toSignedHex(long j) {
        String str;
        if (!(j < 0)) {
            str = "0x";
        } else {
            j = -j;
            str = "-0x";
        }
        return toHex(str, j, 1);
    }

    public static String toSignedHex(int i) {
        String str;
        if (!(i < 0)) {
            str = "0x";
        } else {
            i = -i;
            str = "-0x";
        }
        return toHex(str, i, 1);
    }

    public static String toHex2(byte b) {
        return toHex(b & 255, 2);
    }

    public static String toHex2(String str, byte b) {
        return toHex(str, b & 255, 2);
    }

    public static String toHex4(short s) {
        return toHex(s & 65535, 4);
    }

    public static String toHex8(int i) {
        return toHex(i, 8);
    }

    public static String toHex8(long j) {
        return toHex(j, 8);
    }

    public static String toHex(int i, int i2) {
        return toHex(i & 4294967295L, i2);
    }

    public static String toHex(long j, int i) {
        String hexString = Long.toHexString(j);
        StringBuilder sb = new StringBuilder("0x");
        int length = i - hexString.length();
        for (int i2 = 0; i2 < length; i2++) {
            sb.append('0');
        }
        sb.append(hexString);
        return sb.toString();
    }

    public static String toHexNoPrefix8(int i) {
        return toHex((String) null, i & 4294967295L, 8);
    }

    public static String toHex8(String str, int i) {
        return toHex(str, i & 4294967295L, 8);
    }

    public static String toHex(String str, int i, int i2) {
        return toHex(str, i & 4294967295L, i2);
    }

    public static String toHex(String str, long j, int i) {
        String hexString = Long.toHexString(j);
        StringBuilder sb = new StringBuilder();
        if (str != null) {
            sb.append(str);
        }
        int length = i - hexString.length();
        for (int i2 = 0; i2 < length; i2++) {
            sb.append('0');
        }
        sb.append(hexString);
        return sb.toString();
    }

    public static String toHexString(byte[] bArr) {
        return toHexString(bArr, 0, bArr.length);
    }

    public static String toHexString(byte[] bArr, int i) {
        return toHexString(bArr, 0, i);
    }

    public static String toHexString(byte[] bArr, int i, int i2) {
        int min = NumbersUtil.min(i2, bArr.length - i);
        StringBuilder sb = new StringBuilder(min << 1);
        int i3 = min + i;
        while (i < i3) {
            byte b = bArr[i];
            sb.append(toHexChar((b >> 4) & 15));
            sb.append(toHexChar(b & RegisterType.DOUBLE_HI));
            i++;
        }
        return sb.toString();
    }

    public static String toHexStringUpper(byte[] bArr) {
        return toHexStringUpper(bArr, 0, bArr.length);
    }

    public static String toHexStringUpper(byte[] bArr, int i) {
        return toHexStringUpper(bArr, 0, i);
    }

    public static String toHexStringUpper(byte[] bArr, int i, int i2) {
        int min = NumbersUtil.min(i2, bArr.length - i);
        StringBuilder sb = new StringBuilder(min << 1);
        int i3 = min + i;
        while (i < i3) {
            byte b = bArr[i];
            sb.append(toHexCharUpper((b >> 4) & 15));
            sb.append(toHexCharUpper(b & RegisterType.DOUBLE_HI));
            i++;
        }
        return sb.toString();
    }

    public static byte[] fromHexSting(String str) {
        int length = str.length();
        if (length % 2 != 0) {
            throw new NumberFormatException("Odd hex string length: " + length);
        }
        byte[] bArr = new byte[length / 2];
        for (int i = 0; i < length; i += 2) {
            int i2 = i + 1;
            bArr[i2 / 2] = (byte) (((decodeHexChar(str.charAt(i)) << 4) | decodeHexChar(str.charAt(i2))) & 255);
        }
        return bArr;
    }

    public static int parseHex(String str) {
        return (int) parseHexLong(str);
    }

    public static byte parseHexByte(String str) {
        String str2;
        boolean z;
        if (str.charAt(0) == '-') {
            str2 = str.substring(1);
            z = true;
        } else {
            str2 = str;
            z = false;
        }
        if (str2.charAt(0) == '+') {
            str2 = str2.substring(1);
        }
        int length = str2.length() - 1;
        if (str2.charAt(length) == 't') {
            str2 = str2.substring(0, length);
        }
        int parseInt = Integer.parseInt(trim0x(str2), 16);
        if ((parseInt & 255) != parseInt) {
            throw new NumberFormatException("Invalid byte hex '" + str + "'");
        }
        if (z) {
            parseInt = -parseInt;
        }
        return (byte) parseInt;
    }

    public static short parseHexShort(String str) {
        String str2;
        boolean z;
        if (str.charAt(0) == '-') {
            str2 = str.substring(1);
            z = true;
        } else {
            str2 = str;
            z = false;
        }
        if (str2.charAt(0) == '+') {
            str2 = str2.substring(1);
        }
        int length = str2.length() - 1;
        char charAt = str2.charAt(length);
        if (charAt == 'S' || charAt == 's') {
            str2 = str2.substring(0, length);
        }
        int parseInt = Integer.parseInt(trim0x(str2), 16);
        if ((65535 & parseInt) != parseInt) {
            throw new NumberFormatException("Invalid short hex '" + str + "'");
        }
        if (z) {
            parseInt = -parseInt;
        }
        return (short) parseInt;
    }

    public static int parseHexInteger(String str) {
        return (int) parseHexLong(str);
    }

    public static long parseHexLong(String str) {
        boolean z;
        if (str.charAt(0) == '-') {
            str = str.substring(1);
            z = true;
        } else {
            z = false;
        }
        if (str.charAt(0) == '+') {
            str = str.substring(1);
        }
        int length = str.length() - 1;
        if (str.charAt(length) == 'L') {
            str = str.substring(0, length);
        }
        String trim0x = trim0x(str);
        int length2 = trim0x.length();
        long j = 0;
        for (int i = 0; i < length2; i++) {
            long j2 = j << 4;
            int decodeHexChar = decodeHexChar(trim0x.charAt(i));
            if (decodeHexChar == -1) {
                throw new NumberFormatException("Invalid hex char for string '" + trim0x + "'");
            }
            j = j2 | decodeHexChar;
        }
        return z ? -j : j;
    }

    public static int decodeHex(String str, int i) {
        boolean z;
        if (str.charAt(0) == '-') {
            str = str.substring(1);
            z = true;
        } else {
            z = false;
        }
        if (str.charAt(0) == '+') {
            str = str.substring(1);
        }
        int length = str.length() - 1;
        if (str.charAt(length) == 'L') {
            str = str.substring(0, length);
        }
        String trim0x = trim0x(str);
        int length2 = trim0x.length();
        int i2 = 0;
        for (int i3 = 0; i3 < length2; i3++) {
            int i4 = i2 << 4;
            int decodeHexChar = decodeHexChar(trim0x.charAt(i3));
            if (decodeHexChar == -1) {
                return i;
            }
            i2 = i4 | decodeHexChar;
        }
        return z ? -i2 : i2;
    }

    public static int decodeHexChar(byte b) {
        return decodeHexChar((char) (b & UByte.MAX_VALUE));
    }

    private static String trim0x(String str) {
        return (str == null || str.length() < 3 || str.charAt(0) != '0' || str.charAt(1) != 'x') ? str : str.substring(2);
    }
}
