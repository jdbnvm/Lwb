package com.reandroid.dex.value;

import com.reandroid.dex.base.DexBlockItem;
import com.reandroid.utils.HexUtil;
import kotlin.UByte;

/* loaded from: classes2.dex */
public class NumberValue extends DexBlockItem {
    private static int calculateUnsignedSize(long j) {
        if (j == 0) {
            return 1;
        }
        int i = 0;
        while (j != 0) {
            j >>>= 8;
            i++;
        }
        return i;
    }

    public NumberValue() {
        super(1);
    }

    public int getSize() {
        return countBytes();
    }

    public void setSize(int i) {
        setBytesLength(i, false);
    }

    public long getSignedNumber() {
        return getSignedNumber(getBytesInternal(), 0, getSize());
    }

    public long getUnsignedNumber() {
        return getUnsignedNumber(getBytesInternal(), 0, getSize());
    }

    public void setNumberValue(byte b) {
        setSize(1);
        getBytesInternal()[0] = b;
    }

    public void setNumberValue(short s) {
        setSignedNumberValue(s & 65535, s < 0);
    }

    public void setNumberValue(int i) {
        setSignedNumberValue(i & 4294967295L, i < 0);
    }

    public void setNumberValue(long j) {
        setSignedNumberValue(j, j < 0);
    }

    public void setUnsignedNumber(long j) {
        int calculateUnsignedSize = calculateUnsignedSize(j);
        setSize(calculateUnsignedSize);
        putNumber(getBytesInternal(), 0, calculateUnsignedSize, j);
    }

    public void setNumber(long j, int i) {
        setSize(i);
        putNumber(getBytesInternal(), 0, i, j);
    }

    private void setSignedNumberValue(long j, boolean z) {
        int calculateSignedSize = calculateSignedSize(j, z);
        setSize(calculateSignedSize);
        putNumber(getBytesInternal(), 0, calculateSignedSize, j);
    }

    public String toHex() {
        return HexUtil.toHex(getUnsignedNumber(), getSize());
    }

    public void merge(NumberValue numberValue) {
        byte[] bytes = numberValue.getBytes();
        int length = bytes.length;
        setBytesLength(length, false);
        byte[] bytesInternal = getBytesInternal();
        for (int i = 0; i < length; i++) {
            bytesInternal[i] = bytes[i];
        }
    }

    public int hashCode() {
        return Long.hashCode(getUnsignedNumber());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && getUnsignedNumber() == ((NumberValue) obj).getUnsignedNumber();
    }

    public String toString() {
        return getSize() + ":" + toHex();
    }

    private static int calculateSignedSize(long j, boolean z) {
        if (j == 0) {
            return 1;
        }
        long j2 = j;
        int i = 0;
        int i2 = 0;
        while (j2 != 0) {
            i2 = (int) j2;
            j2 >>>= 8;
            i++;
        }
        if (!z) {
            return i2 >= 128 ? i + 1 : i;
        }
        byte[] bArr = new byte[i];
        putNumber(bArr, 0, i, j);
        for (int i3 = i - 1; i3 > 0; i3--) {
            int i4 = bArr[i3] & UByte.MAX_VALUE;
            int i5 = bArr[i3 - 1] & UByte.MAX_VALUE;
            if (i4 != 255 || i5 <= 128) {
                break;
            }
            i--;
        }
        return i;
    }
}
