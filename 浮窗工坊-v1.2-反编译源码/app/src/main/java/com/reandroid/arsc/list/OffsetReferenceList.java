package com.reandroid.arsc.list;

import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.base.DirectStreamReader;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.OffsetItem;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes2.dex */
public class OffsetReferenceList<T extends OffsetItem> extends BlockList<T> implements DirectStreamReader {
    private final IntegerReference countReference;

    @Override // com.reandroid.arsc.container.BlockList
    protected boolean hasSimilarEntries() {
        return true;
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void refreshChildes() {
    }

    public OffsetReferenceList(IntegerReference integerReference, Creator<? extends T> creator) {
        super(creator);
        this.countReference = integerReference;
    }

    public IntegerReference getCountReference() {
        return this.countReference;
    }

    public void clear() {
        clearChildes();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void setSize(int i) {
        super.setSize(i);
        getCountReference().set(i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        int i = getCountReference().get();
        setSize(i);
        for (int i2 = 0; i2 < i; i2++) {
            ((OffsetItem) get(i2)).readBytes(blockReader);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.base.DirectStreamReader
    public int readBytes(InputStream inputStream) throws IOException {
        int i = getCountReference().get();
        setSize(i);
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            i2 += ((OffsetItem) get(i3)).readBytes(inputStream);
        }
        return i2;
    }
}
