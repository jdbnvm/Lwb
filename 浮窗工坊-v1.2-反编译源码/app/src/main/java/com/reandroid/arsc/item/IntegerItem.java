package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.utils.HexUtil;

/* loaded from: classes2.dex */
public class IntegerItem extends BlockItem implements ReferenceItem, DirectStreamReader {
    public static final Creator<IntegerItem> CREATOR = new Creator() { // from class: com.reandroid.arsc.item.IntegerItem$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return IntegerItem.lambda$static$0();
        }
    };
    public static final Creator<IntegerItem> CREATOR_BIG_ENDIAN = new Creator() { // from class: com.reandroid.arsc.item.IntegerItem$$ExternalSyntheticLambda1
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return IntegerItem.lambda$static$1();
        }
    };
    private final boolean bigEndian;
    private int mCache;

    public IntegerItem(boolean z) {
        super(4);
        this.bigEndian = z;
    }

    public IntegerItem() {
        this(false);
    }

    public IntegerItem(int i) {
        this(false);
        set(i);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        if (i == this.mCache) {
            return;
        }
        this.mCache = i;
        byte[] bytesInternal = getBytesInternal();
        if (this.bigEndian) {
            putBigEndianInteger(bytesInternal, 0, i);
        } else {
            putInteger(bytesInternal, 0, i);
        }
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return this.mCache;
    }

    @Override // com.reandroid.arsc.item.ReferenceItem
    public <T1 extends Block> T1 getReferredParent(Class<T1> cls) {
        return (T1) getParentInstance(cls);
    }

    public long unsignedLong() {
        return get() & 4294967295L;
    }

    public String toHex() {
        return HexUtil.toHex8(get());
    }

    @Override // com.reandroid.arsc.item.BlockItem
    protected void onBytesChanged() {
        int integer;
        byte[] bytesInternal = getBytesInternal();
        if (this.bigEndian) {
            integer = getBigEndianInteger(bytesInternal, 0);
        } else {
            integer = getInteger(bytesInternal, 0);
        }
        this.mCache = integer;
    }

    public String toString() {
        return String.valueOf(get());
    }

    static /* synthetic */ IntegerItem lambda$static$0() {
        return new IntegerItem(false);
    }

    static /* synthetic */ IntegerItem lambda$static$1() {
        return new IntegerItem(true);
    }
}
