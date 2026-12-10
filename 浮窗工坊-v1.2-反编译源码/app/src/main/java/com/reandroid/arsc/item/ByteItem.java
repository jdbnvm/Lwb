package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.utils.HexUtil;
import kotlin.UByte;

/* loaded from: classes2.dex */
public class ByteItem extends BlockItem implements IntegerReference, DirectStreamReader {
    public static final Creator<ByteItem> CREATOR = new Creator() { // from class: com.reandroid.arsc.item.ByteItem$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new ByteItem();
        }
    };

    public ByteItem() {
        super(1);
    }

    public boolean getBit(int i) {
        return ((getByte() >> i) & 1) == 1;
    }

    public void putBit(int i, boolean z) {
        byte b = getByte();
        int i2 = b >> i;
        set((byte) (((z ? i2 | 1 : i2 & 254) << i) | ((255 >> (8 - i)) & b)));
    }

    public void set(byte b) {
        getBytesInternal()[0] = b;
    }

    public byte getByte() {
        return getBytesInternal()[0];
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return getByte() & UByte.MAX_VALUE;
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        set((byte) i);
    }

    public String toHex() {
        return HexUtil.toHex2(getByte());
    }

    public String toString() {
        return String.valueOf((int) getByte());
    }
}
