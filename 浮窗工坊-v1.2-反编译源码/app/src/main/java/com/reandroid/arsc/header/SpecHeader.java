package com.reandroid.arsc.header;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.item.ByteItem;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.item.ShortItem;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SpecHeader extends HeaderBlock {
    private final IntegerItem entryCount;

    /* renamed from: id */
    private final ByteItem f320id;

    public SpecHeader() {
        super(ChunkType.SPEC.f312ID);
        ByteItem byteItem = new ByteItem();
        this.f320id = byteItem;
        Block byteItem2 = new ByteItem();
        Block shortItem = new ShortItem();
        IntegerItem integerItem = new IntegerItem();
        this.entryCount = integerItem;
        addChild(byteItem);
        addChild(byteItem2);
        addChild(shortItem);
        addChild(integerItem);
    }

    public ByteItem getId() {
        return this.f320id;
    }

    public IntegerItem getEntryCount() {
        return this.entryCount;
    }

    @Override // com.reandroid.arsc.header.HeaderBlock
    public String toString() {
        if (getChunkType() != ChunkType.SPEC) {
            return super.toString();
        }
        return getClass().getSimpleName() + " {id=" + getId().toHex() + ", entryCount=" + getEntryCount() + '}';
    }

    public static SpecHeader read(BlockReader blockReader) throws IOException {
        SpecHeader specHeader = new SpecHeader();
        if (blockReader.available() < specHeader.countBytes()) {
            throw new IOException("Too few bytes to read spec header, available = " + blockReader.available());
        }
        int position = blockReader.getPosition();
        specHeader.readBytes(blockReader);
        blockReader.seek(position);
        return specHeader;
    }
}
