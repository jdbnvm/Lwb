package org.p017jf.util;

import java.text.DecimalFormat;

/* loaded from: classes3.dex */
public class NumberUtils {
    private static final int canonicalFloatNaN = Float.floatToRawIntBits(Float.NaN);
    private static final int maxFloat = Float.floatToRawIntBits(Float.MAX_VALUE);
    private static final int piFloat = Float.floatToRawIntBits(3.1415927f);
    private static final int eFloat = Float.floatToRawIntBits(2.7182817f);
    private static final long canonicalDoubleNaN = Double.doubleToRawLongBits(Double.NaN);
    private static final long maxDouble = Double.doubleToLongBits(Double.MAX_VALUE);
    private static final long piDouble = Double.doubleToLongBits(3.141592653589793d);
    private static final long eDouble = Double.doubleToLongBits(2.718281828459045d);
    private static final DecimalFormat format = new DecimalFormat("0.####################E0");

    public static boolean isLikelyFloat(int i) {
        if (i == canonicalFloatNaN || i == maxFloat || i == piFloat || i == eFloat) {
            return true;
        }
        if (i != Integer.MAX_VALUE && i != Integer.MIN_VALUE) {
            int i2 = i >> 24;
            int i3 = (i >> 16) & 255;
            int i4 = 65535 & i;
            if ((i2 == 127 || i2 == 1) && i3 < 31 && i4 < 4095) {
                return false;
            }
            float intBitsToFloat = Float.intBitsToFloat(i);
            if (Float.isNaN(intBitsToFloat)) {
                return false;
            }
            DecimalFormat decimalFormat = format;
            String format2 = decimalFormat.format(i);
            String format3 = decimalFormat.format(intBitsToFloat);
            int indexOf = format3.indexOf(46);
            int indexOf2 = format3.indexOf("E");
            int indexOf3 = format3.indexOf("000");
            if (indexOf3 > indexOf && indexOf3 < indexOf2) {
                format3 = format3.substring(0, indexOf3) + format3.substring(indexOf2);
            } else {
                int indexOf4 = format3.indexOf("999");
                if (indexOf4 > indexOf && indexOf4 < indexOf2) {
                    format3 = format3.substring(0, indexOf4) + format3.substring(indexOf2);
                }
            }
            if (format3.length() < format2.length()) {
                return true;
            }
        }
        return false;
    }

    public static boolean isLikelyDouble(long j) {
        if (j == canonicalDoubleNaN || j == maxDouble || j == piDouble || j == eDouble) {
            return true;
        }
        if (j != Long.MAX_VALUE && j != Long.MIN_VALUE) {
            double longBitsToDouble = Double.longBitsToDouble(j);
            if (Double.isNaN(longBitsToDouble)) {
                return false;
            }
            DecimalFormat decimalFormat = format;
            String format2 = decimalFormat.format(j);
            String format3 = decimalFormat.format(longBitsToDouble);
            int indexOf = format3.indexOf(46);
            int indexOf2 = format3.indexOf("E");
            int indexOf3 = format3.indexOf("000");
            if (indexOf3 > indexOf && indexOf3 < indexOf2) {
                format3 = format3.substring(0, indexOf3) + format3.substring(indexOf2);
            } else {
                int indexOf4 = format3.indexOf("999");
                if (indexOf4 > indexOf && indexOf4 < indexOf2) {
                    format3 = format3.substring(0, indexOf4) + format3.substring(indexOf2);
                }
            }
            if (format3.length() < format2.length()) {
                return true;
            }
        }
        return false;
    }
}
