package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SizedBlockList<T extends Block> extends BlockList<T> {
    private final IntegerReference bytesSize;

    public SizedBlockList(IntegerReference integerReference, Creator<? extends T> creator) {
        super(creator);
        this.bytesSize = integerReference;
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        this.bytesSize.set(countBytes());
    }

    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        int i = this.bytesSize.get();
        BlockReader create = blockReader.create(i);
        while (create.isAvailable()) {
            createNext().readBytes(create);
        }
        blockReader.offset(i);
    }
}
