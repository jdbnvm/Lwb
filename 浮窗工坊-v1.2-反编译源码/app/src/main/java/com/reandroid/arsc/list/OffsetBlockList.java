package com.reandroid.arsc.list;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.OffsetItem;
import com.reandroid.arsc.p011io.BlockReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class OffsetBlockList<T extends Block> extends BlockList<T> {
    private final OffsetReferenceList<?> offsetReferenceList;
    private final IntegerReference start;

    public AlignItem getAlignment() {
        return null;
    }

    public OffsetBlockList(IntegerReference integerReference, OffsetReferenceList<?> offsetReferenceList, Creator<? extends T> creator) {
        super(creator);
        this.start = integerReference;
        this.offsetReferenceList = offsetReferenceList;
    }

    public OffsetBlockList(IntegerReference integerReference, OffsetReferenceList<?> offsetReferenceList) {
        this.start = integerReference;
        this.offsetReferenceList = offsetReferenceList;
    }

    public IntegerReference getStart() {
        return this.start;
    }

    public IntegerReference getCountReference() {
        return getOffsetReferenceList().getCountReference();
    }

    public OffsetReferenceList<?> getOffsetReferenceList() {
        return this.offsetReferenceList;
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    public void clear() {
        clearChildes();
    }

    private void updateCountReference() {
        getOffsetReferenceList().setSize(size());
    }

    private void updateStartReference() {
        updateCountReference();
        Block parent = getParent();
        getStart().set((parent == null || isEmpty()) ? 0 : parent.countUpTo(this));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int buildOffsetList() {
        updateStartReference();
        OffsetReferenceList<?> offsetReferenceList = getOffsetReferenceList();
        int size = size();
        offsetReferenceList.setSize(size);
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            i = ((OffsetItem) offsetReferenceList.get(i2)).updateOffset(get(i2), i);
        }
        AlignItem alignment = getAlignment();
        return alignment != null ? i + alignment.align(i) : i;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void setSize(int i, boolean z) {
        super.setSize(i, true);
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onPreRefresh() {
        super.onPreRefresh();
        updateCountReference();
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void refreshChildes() {
        int size = size();
        if (size != 0) {
            if (get(0) instanceof BlockRefresh) {
                for (int i = 0; i < size; i++) {
                    ((BlockRefresh) get(i)).refresh();
                }
            }
        }
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        buildOffsetList();
    }

    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        if (getOffsetReferenceList().size() != 0) {
            int i = getStart().get();
            blockReader.seek(i);
            BlockReader create = blockReader.create(blockReader.available());
            readChildes(create);
            int position = i + create.getPosition();
            create.close();
            blockReader.seek(position);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.arsc.container.BlockList
    public void readChildes(BlockReader blockReader) throws IOException {
        OffsetReferenceList<?> offsetReferenceList = getOffsetReferenceList();
        int size = offsetReferenceList.size();
        setSize(size);
        for (int i = 0; i < size; i++) {
            ((OffsetItem) offsetReferenceList.get(i)).readTarget(blockReader, get(i));
        }
    }
}
