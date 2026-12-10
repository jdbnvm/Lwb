package com.reandroid.dex.base;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.p013io.StreamUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Ule128Item extends Le128 implements IntegerReference {
    private final boolean large;

    public Ule128Item(boolean z) {
        this.large = z;
    }

    public Ule128Item() {
        this(false);
    }

    @Override // com.reandroid.dex.base.Le128
    protected void writeValue(int i) {
        setBytesLength(this.large ? 5 : 4, false);
        setBytesLength(writeUleb128(getBytesInternal(), 0, i), false);
    }

    @Override // com.reandroid.dex.base.Le128
    protected int readLe128(BlockReader blockReader) throws IOException {
        int position = blockReader.getPosition();
        int readUleb128 = readUleb128(StreamUtil.createByteReader(blockReader), this.large ? 5 : 4);
        int position2 = blockReader.getPosition() - position;
        blockReader.seek(position);
        setBytesLength(position2, false);
        blockReader.readFully(getBytesInternal());
        return readUleb128;
    }
}
