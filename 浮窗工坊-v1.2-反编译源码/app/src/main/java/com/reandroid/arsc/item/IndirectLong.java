package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;

/* loaded from: classes2.dex */
public class IndirectLong extends IndirectItem<BlockItem> implements LongReference {
    public IndirectLong(BlockItem blockItem, int i) {
        super(blockItem, i);
    }

    @Override // com.reandroid.arsc.item.LongReference
    public long getLong() {
        return Block.getLong(getBytesInternal(), getOffset());
    }

    @Override // com.reandroid.arsc.item.LongReference
    public void set(long j) {
        Block.putLong(getBytesInternal(), getOffset(), j);
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public int get() {
        return (int) getLong();
    }

    @Override // com.reandroid.arsc.item.IntegerReference
    public void set(int i) {
        set(i);
    }

    public boolean isNull() {
        return getBytesInternal().length - getOffset() < 8;
    }

    public String toString() {
        if (isNull()) {
            return "NULL";
        }
        return Long.toString(getLong());
    }
}
