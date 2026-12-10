package com.reandroid.arsc.header;

import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.item.IntegerItem;

/* loaded from: classes2.dex */
public class OverlayablePolicyHeader extends HeaderBlock {
    private final IntegerItem entryCount;
    private final IntegerItem flags;

    public OverlayablePolicyHeader() {
        super(ChunkType.OVERLAYABLE_POLICY.f312ID);
        IntegerItem integerItem = new IntegerItem();
        this.flags = integerItem;
        IntegerItem integerItem2 = new IntegerItem();
        this.entryCount = integerItem2;
        addChild(integerItem);
        addChild(integerItem2);
    }

    public IntegerItem getFlags() {
        return this.flags;
    }

    public IntegerItem getEntryCount() {
        return this.entryCount;
    }

    @Override // com.reandroid.arsc.header.HeaderBlock
    public String toString() {
        if (getChunkType() != ChunkType.OVERLAYABLE_POLICY) {
            return super.toString();
        }
        return getClass().getSimpleName() + " {flags=" + getFlags().toHex() + ", entryCount=" + getEntryCount() + '}';
    }
}
