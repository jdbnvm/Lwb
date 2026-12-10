package com.reandroid.dex.base;

import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DexPositionAlign extends AlignItem {
    public DexPositionAlign() {
    }

    public DexPositionAlign(int i) {
        super(i);
    }

    @Override // com.reandroid.arsc.item.AlignItem, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.align(blockReader.getPosition());
        super.onReadBytes(blockReader);
    }
}
