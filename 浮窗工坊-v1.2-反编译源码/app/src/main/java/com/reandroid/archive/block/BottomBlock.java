package com.reandroid.archive.block;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class BottomBlock extends BlockList<LengthPrefixedBytes> {
    @Override // com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        while (blockReader.isAvailable()) {
            LengthPrefixedBytes lengthPrefixedBytes = new LengthPrefixedBytes(false);
            lengthPrefixedBytes.readBytes(blockReader);
            add(lengthPrefixedBytes);
        }
    }
}
