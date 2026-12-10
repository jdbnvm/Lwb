package com.reandroid.dex.base;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DexBlockAlign extends AlignItem {
    private final Block block;

    public DexBlockAlign(Block block) {
        this.block = block;
    }

    public void align() {
        super.align(this.block);
    }

    @Override // com.reandroid.arsc.item.AlignItem, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.align(this.block);
        super.onReadBytes(blockReader);
    }
}
