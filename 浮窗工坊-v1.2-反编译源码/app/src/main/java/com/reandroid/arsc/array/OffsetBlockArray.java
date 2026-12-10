package com.reandroid.arsc.array;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockArray;
import com.reandroid.arsc.base.BlockCounter;
import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockLoad;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.io.OutputStream;

/* loaded from: classes2.dex */
public abstract class OffsetBlockArray<T extends Block> extends BlockArray<T> implements BlockLoad {
    private final AlignItem alignItem = new AlignItem();
    private final IntegerReference countReference;
    private final OffsetArray mOffsetArray;
    private final IntegerReference startReference;

    /* JADX WARN: Multi-variable type inference failed */
    public OffsetBlockArray(OffsetArray offsetArray, IntegerReference integerReference, IntegerReference integerReference2) {
        this.mOffsetArray = offsetArray;
        this.countReference = integerReference;
        this.startReference = integerReference2;
        if (integerReference instanceof Block) {
            ((Block) integerReference).setBlockLoad(this);
        }
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    @Override // com.reandroid.arsc.base.BlockArray
    public void clear() {
        super.clear();
        this.mOffsetArray.clear();
        this.startReference.set(0);
        this.countReference.set(0);
        this.alignItem.clear();
    }

    OffsetArray getOffsetArray() {
        return this.mOffsetArray;
    }

    protected AlignItem getAlignItem() {
        return this.alignItem;
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public int countBytes() {
        return super.countBytes() + getAlignItem().countBytes();
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public void onCountUpTo(BlockCounter blockCounter) {
        super.onCountUpTo(blockCounter);
        if (blockCounter.FOUND) {
            return;
        }
        getAlignItem().onCountUpTo(blockCounter);
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        byte[] bytes = super.getBytes();
        if (bytes == null) {
            return null;
        }
        return addBytes(bytes, this.alignItem.getBytes());
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public int onWriteBytes(OutputStream outputStream) throws IOException {
        int onWriteBytes = super.onWriteBytes(outputStream);
        if (onWriteBytes == 0) {
            return 0;
        }
        return onWriteBytes + this.alignItem.writeBytes(outputStream);
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        calculateOffsets();
        refreshCount();
        refreshStart();
        refreshAlignment(getAlignItem());
    }

    private void calculateOffsets() {
        int i;
        int size = size();
        OffsetArray offsetArray = getOffsetArray();
        offsetArray.setSize(size);
        if (size != 0) {
            int i2 = 0;
            int i3 = 0;
            while (i2 < size) {
                Block block = get(i2);
                if (block == null || block.isNull()) {
                    i = i3;
                    i3 = -1;
                } else {
                    i = block.countBytes() + i3;
                }
                offsetArray.setOffset(i2, i3);
                i2++;
                i3 = i;
            }
        }
    }

    public void refreshCountAndStart() {
        refreshCount();
        refreshStart();
    }

    public void refreshCount() {
        this.countReference.set(size());
    }

    private void refreshStart() {
        if (size() == 0) {
            this.startReference.set(0);
            this.alignItem.clear();
            return;
        }
        Block parent = getParent();
        if (parent == null) {
            return;
        }
        this.startReference.set(parent.countUpTo(this));
    }

    void refreshAlignment(BlockReader blockReader, AlignItem alignItem) throws IOException {
        refreshAlignment(alignItem);
    }

    void refreshAlignment(AlignItem alignItem) {
        if (size() == 0) {
            alignItem.clear();
        } else {
            alignItem.align(this);
        }
    }

    @Override // com.reandroid.arsc.base.BlockArray, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        int size = size();
        if (size != 0) {
            int[] offsets = this.mOffsetArray.getOffsets();
            int zeroPosition = getZeroPosition();
            blockReader.seek(zeroPosition);
            int i = zeroPosition;
            for (int i2 = 0; i2 < size; i2++) {
                Block block = get(i2);
                int i3 = offsets[i2];
                if (i3 == -1) {
                    block.setNull(true);
                } else {
                    blockReader.seek(i3 + zeroPosition);
                    block.readBytes(blockReader);
                    int position = blockReader.getPosition();
                    if (position > i) {
                        i = position;
                    }
                }
            }
            if (i > 0) {
                blockReader.seek(i);
                refreshAlignment(blockReader, getAlignItem());
            }
        }
    }

    private int getZeroPosition() {
        int i = this.startReference.get();
        if (i < 0) {
            return 0;
        }
        return i;
    }

    @Override // com.reandroid.arsc.p011io.BlockLoad
    public void onBlockLoaded(BlockReader blockReader, Block block) throws IOException {
        IntegerReference integerReference = this.countReference;
        if (block == integerReference) {
            int i = integerReference.get();
            setSize(i);
            getOffsetArray().setSize(i);
        }
    }

    @Override // com.reandroid.arsc.container.BlockList
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(": size = ");
        int size = size();
        sb.append(size);
        int i = this.countReference.get();
        if (size != i) {
            sb.append(", sizeValue = ");
            sb.append(i);
        }
        sb.append(", start = ");
        sb.append(this.startReference.get());
        return sb.toString();
    }
}
