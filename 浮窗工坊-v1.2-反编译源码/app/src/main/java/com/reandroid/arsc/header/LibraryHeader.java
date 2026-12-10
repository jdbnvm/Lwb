package com.reandroid.arsc.header;

import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.item.IntegerItem;

/* loaded from: classes2.dex */
public class LibraryHeader extends HeaderBlock {
    private final IntegerItem count;

    public LibraryHeader() {
        super(ChunkType.LIBRARY.f312ID);
        IntegerItem integerItem = new IntegerItem();
        this.count = integerItem;
        addChild(integerItem);
    }

    public IntegerItem getCountItem() {
        return this.count;
    }

    @Override // com.reandroid.arsc.header.HeaderBlock
    public String toString() {
        if (getChunkType() != ChunkType.LIBRARY) {
            return super.toString();
        }
        return getClass().getSimpleName() + " {count=" + getCountItem() + '}';
    }
}
