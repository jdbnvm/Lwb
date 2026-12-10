package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.utils.HexUtil;

/* loaded from: classes2.dex */
public class LongItem extends BlockItem implements LongReference, DirectStreamReader {
    public static final Creator<LongItem> CREATOR = new Creator() { // from class: com.reandroid.arsc.item.LongItem$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return LongItem.lambda$static$0();
        }
    };
    public static final Creator<LongItem> CREATOR_BIG_ENDIAN = new Creator() { // from class: com.reandroid.arsc.item.LongItem$$ExternalSyntheticLambda1
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return LongItem.lambda$static$1();
        }
    };
    private final boolean bigEndian;
    private long mCache;

    public LongItem(boolean z) {
        super(8);
        this.bigEndian = z;
    }

    public LongItem() {
        this(false);
    }

    @Override // com.reandroid.arsc.item.LongReference
    public void set(long j) {
        if (j == this.mCache) {
            return;
        }
        this.mCache = j;
        byte[] bytesInternal = getBytesInternal();
        if (this.bigEndian) {
            putBigEndianLong(bytesInternal, 0, j);
        } else {
            putLong(bytesInternal, 0, j);
        }
    }

    @Override // com.reandroid.arsc.item.LongReference
    public long getLong() {
        return this.mCache;
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return (int) getLong();
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        set(i & 4294967295L);
    }

    public String toHex() {
        return HexUtil.toHex(getLong(), 16);
    }

    @Override // com.reandroid.arsc.item.BlockItem
    protected void onBytesChanged() {
        long j;
        byte[] bytesInternal = getBytesInternal();
        if (this.bigEndian) {
            j = getBigEndianLong(bytesInternal, 0);
        } else {
            j = getLong(bytesInternal, 0);
        }
        this.mCache = j;
    }

    public String toString() {
        return String.valueOf(getLong());
    }

    static /* synthetic */ LongItem lambda$static$0() {
        return new LongItem(false);
    }

    static /* synthetic */ LongItem lambda$static$1() {
        return new LongItem(true);
    }
}
