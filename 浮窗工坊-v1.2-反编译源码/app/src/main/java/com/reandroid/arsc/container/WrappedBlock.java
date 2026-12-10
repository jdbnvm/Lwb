package com.reandroid.arsc.container;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockCounter;
import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.io.OutputStream;

/* loaded from: classes2.dex */
public class WrappedBlock extends Block implements BlockRefresh {
    private final Block baseBlock;

    protected void onPreRefresh() {
    }

    protected void onRefreshed() {
    }

    public WrappedBlock(Block block) {
        block.getClass();
        this.baseBlock = block;
        block.setParent(this);
        block.setIndex(0);
    }

    public final Block getBaseBlock() {
        return this.baseBlock;
    }

    @Override // com.reandroid.arsc.base.Block
    public boolean isNull() {
        return getBaseBlock().isNull();
    }

    @Override // com.reandroid.arsc.base.Block
    public void setNull(boolean z) {
        getBaseBlock().setNull(z);
    }

    @Override // com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        return getBaseBlock().getBytes();
    }

    @Override // com.reandroid.arsc.base.Block
    public int countBytes() {
        return getBaseBlock().countBytes();
    }

    @Override // com.reandroid.arsc.base.Block
    public void onCountUpTo(BlockCounter blockCounter) {
        getBaseBlock().onCountUpTo(blockCounter);
    }

    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        getBaseBlock().readBytes(blockReader);
    }

    @Override // com.reandroid.arsc.base.Block
    protected int onWriteBytes(OutputStream outputStream) throws IOException {
        return getBaseBlock().writeBytes(outputStream);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public final void refresh() {
        Object baseBlock = getBaseBlock();
        if (baseBlock instanceof BlockRefresh) {
            onPreRefresh();
            ((BlockRefresh) baseBlock).refresh();
            onRefreshed();
        }
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        Block baseBlock = getBaseBlock();
        if (obj instanceof WrappedBlock) {
            return baseBlock.equals(((WrappedBlock) obj).getBaseBlock());
        }
        return baseBlock.equals(obj);
    }

    public int hashCode() {
        return getBaseBlock().hashCode();
    }

    public String toString() {
        return getBaseBlock().toString();
    }
}
