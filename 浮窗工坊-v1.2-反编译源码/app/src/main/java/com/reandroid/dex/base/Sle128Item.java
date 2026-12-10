package com.reandroid.dex.base;

import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.p013io.StreamUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class Sle128Item extends Le128 {
    @Override // com.reandroid.dex.base.Le128
    protected void writeValue(int i) {
        setBytesLength(5, false);
        setBytesLength(writeSleb128(getBytesInternal(), 0, i), false);
    }

    @Override // com.reandroid.dex.base.Le128
    protected int readLe128(BlockReader blockReader) throws IOException {
        int position = blockReader.getPosition();
        int readSleb128 = readSleb128(StreamUtil.createByteReader(blockReader));
        int position2 = blockReader.getPosition() - position;
        blockReader.seek(position);
        setBytesLength(position2, false);
        blockReader.readFully(getBytesInternal());
        return readSleb128;
    }
}
