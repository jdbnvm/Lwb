package com.reandroid.arsc.list;

import com.reandroid.arsc.base.BlockCreator;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.header.TypeHeader;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.OffsetItem;
import com.reandroid.arsc.value.Entry;
import com.reandroid.utils.collection.ArrayCollection;
import java.util.List;

/* loaded from: classes2.dex */
public class EntryItemOffsetList extends OffsetReferenceList<OffsetItem> {
    public EntryItemOffsetList(IntegerReference integerReference) {
        super(integerReference, OffsetItem.CREATOR_OFFSET32);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int getHighestIdx() {
        int size = size();
        int i = -1;
        for (int i2 = 0; i2 < size; i2++) {
            int idx = ((OffsetItem) get(i2)).getIdx();
            if (idx > i) {
                i = idx;
            }
        }
        return i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int indexOfIdx(int i) {
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            if (i == ((OffsetItem) get(i2)).getIdx()) {
                return i2;
            }
        }
        return -1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int findSortPoint(int i) {
        int size = size();
        for (int i2 = 0; i2 < size; i2++) {
            if (((OffsetItem) get(i2)).getIdx() > i) {
                return i2;
            }
        }
        return size;
    }

    public boolean isSparse() {
        return getCreator() == OffsetItem.CREATOR_SPARSE;
    }

    public int getOffsetType() {
        BlockCreator creator = getCreator();
        if (creator == OffsetItem.CREATOR_OFFSET16) {
            return TypeHeader.OFFSET_16;
        }
        if (creator == OffsetItem.CREATOR_SPARSE) {
            return TypeHeader.OFFSET_SPARSE;
        }
        return TypeHeader.OFFSET_32;
    }

    public boolean setOffsetType(int i, EntryItemList entryItemList) {
        if (i == getOffsetType()) {
            return false;
        }
        if (i == TypeHeader.OFFSET_SPARSE) {
            changeToSparse(entryItemList);
        } else if (isSparse()) {
            if (i == TypeHeader.OFFSET_16) {
                changeFromSparse(entryItemList, OffsetItem.CREATOR_OFFSET16);
            } else {
                changeFromSparse(entryItemList, OffsetItem.CREATOR_OFFSET32);
            }
        } else {
            if (i == TypeHeader.OFFSET_16) {
                setCreator(OffsetItem.CREATOR_OFFSET16);
            } else {
                setCreator(OffsetItem.CREATOR_OFFSET32);
            }
            if (!entryItemList.isEmpty()) {
                clear();
            }
        }
        return !entryItemList.isEmpty();
    }

    private void changeFromSparse(EntryItemList entryItemList, Creator<? extends OffsetItem> creator) {
        if (entryItemList.isEmpty()) {
            setCreator(creator);
            return;
        }
        entryItemList.sort();
        List<Integer> listIds = listIds(entryItemList);
        int size = listIds.size();
        int intValue = listIds.get(size - 1).intValue();
        clear();
        setCreator(creator);
        int i = 0;
        int i2 = 0;
        while (i < size) {
            int intValue2 = listIds.get(i).intValue();
            while (true) {
                i2++;
                if (i2 < intValue2) {
                    entryItemList.createAt(i2);
                }
            }
            i++;
            i2 = intValue2;
        }
        entryItemList.setSize(intValue + 1);
        setSize(entryItemList.size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void changeToSparse(EntryItemList entryItemList) {
        if (entryItemList.isEmpty()) {
            setCreator(OffsetItem.CREATOR_SPARSE);
            return;
        }
        List<Integer> listIds = listIds(entryItemList);
        int size = listIds.size();
        clear();
        setCreator(OffsetItem.CREATOR_SPARSE);
        setSize(size);
        for (int i = 0; i < size; i++) {
            ((OffsetItem) get(i)).setIdx(listIds.get(i).intValue());
        }
        entryItemList.removeIf(new EntryItemList$$ExternalSyntheticLambda1());
    }

    /* JADX WARN: Multi-variable type inference failed */
    private List<Integer> listIds(EntryItemList entryItemList) {
        int size = entryItemList.size();
        ArrayCollection arrayCollection = new ArrayCollection(size);
        for (int i = 0; i < size; i++) {
            Entry entry = (Entry) entryItemList.get(i);
            if (!entry.isNull()) {
                arrayCollection.add(Integer.valueOf(entry.getId()));
            }
        }
        return arrayCollection;
    }
}
