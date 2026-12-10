package com.reandroid.arsc.array;

import com.reandroid.arsc.base.BlockArray;
import com.reandroid.arsc.chunk.SpecBlock;

/* loaded from: classes2.dex */
public class SpecBlockArray extends BlockArray<SpecBlock> {
    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
    }

    @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
    public SpecBlock newInstance() {
        return new SpecBlock();
    }
}
