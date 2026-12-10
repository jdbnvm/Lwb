package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockCounter;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.io.OutputStream;

/* loaded from: classes2.dex */
public class BooleanList extends CountedBlockList<BooleanBit> {
    public BooleanList(IntegerReference integerReference) {
        super(BooleanBit.CREATOR, integerReference);
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public int countBytes() {
        return BitItem.bitsToBytes(size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        int size = size();
        if (size == 0) {
            return new byte[0];
        }
        BitItem bitItem = new BitItem(size);
        for (int i = 0; i < size; i++) {
            bitItem.set(i, ((BooleanBit) get(i)).get());
        }
        return bitItem.getBytes();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int readFrom(BitItem bitItem, int i) {
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            ((BooleanBit) get(i2)).set(bitItem.get(i));
            i++;
        }
        return i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int writeTo(BitItem bitItem, int i) {
        int size = size();
        bitItem.ensureBitsLength(i + size);
        for (int i2 = 0; i2 < size; i2++) {
            bitItem.set(i, ((BooleanBit) get(i2)).get());
            i++;
        }
        return i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.container.CountedBlockList, com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        int i = getCountReference().get();
        setSize(i);
        BitItem bitItem = new BitItem(i);
        bitItem.onReadBytes(blockReader);
        for (int i2 = 0; i2 < i; i2++) {
            ((BooleanBit) get(i2)).set(bitItem.get(i2));
        }
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    protected int onWriteBytes(OutputStream outputStream) throws IOException {
        byte[] bytes = getBytes();
        int length = bytes.length;
        outputStream.write(bytes, 0, length);
        return length;
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public void onCountUpTo(BlockCounter blockCounter) {
        if (blockCounter.FOUND) {
            return;
        }
        blockCounter.setCurrent(this);
        if (blockCounter.END == this) {
            blockCounter.FOUND = true;
            return;
        }
        Block block = blockCounter.END;
        if (block != null && get(block.getIndex()) == block) {
            blockCounter.addCount(BitItem.bitsToBytes(block.getIndex()));
            blockCounter.setCurrent(block);
            blockCounter.FOUND = true;
            return;
        }
        blockCounter.addCount(countBytes());
    }
}
