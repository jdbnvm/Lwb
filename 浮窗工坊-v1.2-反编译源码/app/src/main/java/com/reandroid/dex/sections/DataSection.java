package com.reandroid.dex.sections;

import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.data.DataItem;
import com.reandroid.dex.pool.DexSectionPool;

/* loaded from: classes2.dex */
public class DataSection<T extends DataItem> extends Section<T> {
    public DataSection(IntegerPair integerPair, SectionType<T> sectionType) {
        super(sectionType, new DataSectionArray(integerPair, sectionType.getCreator()));
    }

    DataSection(SectionType<T> sectionType, DataSectionArray<T> dataSectionArray) {
        super(sectionType, dataSectionArray);
    }

    @Override // com.reandroid.dex.sections.Section
    int clearUnused() {
        return super.clearUnused();
    }

    @Override // com.reandroid.dex.sections.Section
    public T getSectionItem(int i) {
        return getItemArray().getAt(i);
    }

    @Override // com.reandroid.dex.sections.Section
    public T createItem() {
        int estimateLastOffset = estimateLastOffset();
        T t = (T) getItemArray().createNext();
        t.setPosition(estimateLastOffset);
        return t;
    }

    @Override // com.reandroid.dex.sections.Section
    public DexSectionPool<T> getPool() {
        return super.getPool();
    }

    @Override // com.reandroid.dex.sections.Section
    DexSectionPool<T> createPool() {
        return new DexSectionPool<>(this);
    }

    @Override // com.reandroid.dex.sections.Section
    public DataSectionArray<T> getItemArray() {
        return (DataSectionArray) super.getItemArray();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private int estimateLastOffset() {
        DataItem dataItem = (DataItem) getItemArray().getLast();
        if (dataItem != null) {
            return dataItem.getOffset() + dataItem.countBytes();
        }
        int offset = getOffset() + countBytes();
        return offset == 0 ? estimateMainOffset() : offset;
    }

    private int estimateMainOffset() {
        int offset = getOffset();
        if (offset != 0) {
            return offset;
        }
        Section<?> nextSection = getNextSection();
        if (nextSection == null && (nextSection = getPreviousSection()) != null) {
            offset = nextSection.countBytes();
        }
        if (nextSection != null) {
            offset += nextSection.getOffset();
        }
        if (offset == 0) {
            offset = 1;
        }
        getOffsetReference().set(offset);
        return offset;
    }

    @Override // com.reandroid.dex.sections.Section
    void onRefreshed(int i) {
        updateItemOffsets(i);
    }

    private void updateItemOffsets(int i) {
        updateNextSection(getItemArray().updatePositionedItemOffsets(i));
    }
}
