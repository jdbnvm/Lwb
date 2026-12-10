package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.utils.HexUtil;
import kotlin.UShort;

/* loaded from: classes2.dex */
public class ShortItem extends BlockItem implements IntegerReference, DirectStreamReader {
    public static final Creator<ShortItem> CREATOR = new Creator() { // from class: com.reandroid.arsc.item.ShortItem$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return ShortItem.lambda$static$0();
        }
    };
    public static final Creator<ShortItem> CREATOR_BIG_ENDIAN = new Creator() { // from class: com.reandroid.arsc.item.ShortItem$$ExternalSyntheticLambda1
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return ShortItem.lambda$static$1();
        }
    };
    private final boolean bigEndian;
    private int mCache;

    public ShortItem(boolean z) {
        super(2);
        this.bigEndian = z;
    }

    public ShortItem() {
        this(false);
    }

    public ShortItem(short s) {
        this(false);
        set(s);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        if (i == this.mCache) {
            return;
        }
        this.mCache = i;
        byte[] bytesInternal = getBytesInternal();
        if (this.bigEndian) {
            putBigEndianShort(bytesInternal, 0, i);
        } else {
            putShort(bytesInternal, 0, i);
        }
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return this.mCache;
    }

    public void set(short s) {
        set(s & UShort.MAX_VALUE);
    }

    public int unsignedInt() {
        return get();
    }

    public short getShort() {
        return (short) this.mCache;
    }

    public String toHex() {
        return HexUtil.toHex4(getShort());
    }

    @Override // com.reandroid.arsc.item.BlockItem
    protected void onBytesChanged() {
        int shortUnsigned;
        byte[] bytesInternal = getBytesInternal();
        if (this.bigEndian) {
            shortUnsigned = getBigEndianShort(bytesInternal, 0);
        } else {
            shortUnsigned = getShortUnsigned(bytesInternal, 0);
        }
        this.mCache = shortUnsigned;
    }

    public String toString() {
        return String.valueOf(get());
    }

    static /* synthetic */ ShortItem lambda$static$0() {
        return new ShortItem(false);
    }

    static /* synthetic */ ShortItem lambda$static$1() {
        return new ShortItem(true);
    }
}
