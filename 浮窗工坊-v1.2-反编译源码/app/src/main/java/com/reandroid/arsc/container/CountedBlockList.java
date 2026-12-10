package com.reandroid.arsc.container;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes2.dex */
public class CountedBlockList<T extends Block> extends BlockList<T> implements DirectStreamReader {
    private final IntegerReference countReference;

    public CountedBlockList(Creator<? extends T> creator, IntegerReference integerReference) {
        super(creator);
        this.countReference = integerReference;
    }

    public IntegerReference getCountReference() {
        return this.countReference;
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        updateCountReference();
        super.onRefreshed();
    }

    protected void updateCountReference() {
        getCountReference().set(size());
    }

    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        setSize(getCountReference().get());
        readChildes(blockReader);
    }

    @Override // com.reandroid.arsc.base.DirectStreamReader
    public int readBytes(InputStream inputStream) throws IOException, ClassCastException {
        int i = getCountReference().get();
        setSize(i);
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            i2 += ((DirectStreamReader) get(i3)).readBytes(inputStream);
        }
        return i2;
    }
}
