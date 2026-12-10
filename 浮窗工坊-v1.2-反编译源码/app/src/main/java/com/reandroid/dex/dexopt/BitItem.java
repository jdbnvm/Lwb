package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.item.BlockItem;
import com.reandroid.utils.NumbersUtil;
import kotlin.UByte;

/* loaded from: classes2.dex */
public class BitItem extends BlockItem {
    private int bitsLength;

    public static int bitIndex(int i) {
        return i & 7;
    }

    public static int byteIndex(int i) {
        return i >>> 3;
    }

    public static int wordIndex(int i) {
        return i >>> 6;
    }

    public BitItem(int i) {
        super(bitsToBytes(i));
        this.bitsLength = i;
    }

    public boolean get(int i) {
        return ((readByte(byteIndex(i)) >> bitIndex(i)) & 1) == 1;
    }

    public void set(int i, boolean z) {
        int byteIndex = byteIndex(i);
        ensureSize(byteIndex + 1);
        writeByte(byteIndex, NumbersUtil.setUInt(readByte(byteIndex), z ? 1 : 0, bitIndex(i), 1));
    }

    public int append(int i, BitItem bitItem) {
        int bitsLength = bitItem.bitsLength();
        for (int i2 = 0; i2 < bitsLength; i2++) {
            i += i2;
            set(i, bitItem.get(i2));
        }
        return i;
    }

    public long getValueUnsigned() {
        byte[] bytesInternal = getBytesInternal();
        int length = bytesInternal.length - 1;
        return (NumbersUtil.getUInt(bytesInternal[length] & UByte.MAX_VALUE, 0, bitIndex(bitsLength())) << (length << 3)) | Block.getUnsignedNumber(bytesInternal, 0, length);
    }

    public int readByte(int i) {
        return getBytesInternal()[i] & UByte.MAX_VALUE;
    }

    public void writeByte(int i, int i2) {
        getBytesInternal()[i] = (byte) i2;
    }

    public void ensureSize(int i) {
        if (i > size()) {
            setSize(i);
        }
    }

    public void setSize(int i) {
        setBytesLength(i, false);
    }

    public int size() {
        return countBytes();
    }

    public void ensureBitsLength(int i) {
        if (i > bitsLength()) {
            bitsLength(i);
        }
    }

    public int bitsLength() {
        return this.bitsLength;
    }

    public void bitsLength(int i) {
        setBytesLength(bitsToBytes(i), true);
        this.bitsLength = i;
    }

    public String toString() {
        return "bits=" + this.bitsLength;
    }

    public static int bitsToBytes(int i) {
        return ((i + 7) & (-8)) / 8;
    }
}
