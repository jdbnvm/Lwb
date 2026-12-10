package com.reandroid.dex.sections;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.base.DexPositionAlign;
import com.reandroid.dex.base.ParallelIntegerPair;
import com.reandroid.dex.base.ParallelReference;
import com.reandroid.dex.base.PositionAlignedItem;
import com.reandroid.dex.header.DexHeader;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.collection.CollectionUtil;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class MapList extends SpecialItem implements Iterable<MapItem>, PositionAlignedItem {
    private static final Creator<MapItem> CREATOR = new Creator() { // from class: com.reandroid.dex.sections.MapList$$ExternalSyntheticLambda2
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new MapItem();
        }
    };
    private final ParallelReference dataSize;
    private final ParallelReference dataStart;
    private final ParallelReference fileSize;
    private final CountedBlockList<MapItem> itemArray;
    private final DexPositionAlign positionAlign;

    public MapList(IntegerReference integerReference) {
        super(3);
        IntegerItem integerItem = new IntegerItem();
        CountedBlockList<MapItem> countedBlockList = new CountedBlockList<>(CREATOR, integerItem);
        this.itemArray = countedBlockList;
        DexPositionAlign dexPositionAlign = new DexPositionAlign();
        this.positionAlign = dexPositionAlign;
        addChildBlock(0, dexPositionAlign);
        addChildBlock(1, integerItem);
        addChildBlock(2, countedBlockList);
        setOffsetReference(integerReference);
        this.fileSize = new ParallelReference(new FileSizeReference());
        this.dataStart = new ParallelReference(new DataStartReference());
        this.dataSize = new ParallelReference(new DataSizeReference());
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<MapList> getSectionType() {
        return SectionType.MAP_LIST;
    }

    public ParallelReference getFileSize() {
        return this.fileSize;
    }

    public ParallelReference getDataStart() {
        return this.dataStart;
    }

    public ParallelReference getDataSize() {
        return this.dataSize;
    }

    public void sort() {
        this.itemArray.sort(CompareUtil.getComparableComparator());
    }

    public void linkHeader(DexHeader dexHeader) {
        linkSpecialReference(SectionType.HEADER);
        linkSpecialReference(SectionType.MAP_LIST);
        linkIdTypesHeader(dexHeader);
        getFileSize().add(dexHeader.fileSize);
        getDataSize().add(dexHeader.data.getFirst());
        getDataStart().add(dexHeader.data.getSecond());
    }

    private void linkSpecialReference(SectionType<?> sectionType) {
        getSection(sectionType).addCountAndOffset(get(sectionType).getCountAndOffset());
    }

    private void linkIdTypesHeader(DexHeader dexHeader) {
        Iterator<SectionType<?>> idSectionTypes = SectionType.getIdSectionTypes();
        while (idSectionTypes.hasNext()) {
            MapItem mapItem = get(idSectionTypes.next());
            if (mapItem != null) {
                mapItem.link(dexHeader);
            }
        }
    }

    public MapItem getDataStartItem() {
        Iterator<MapItem> it = iterator();
        while (true) {
            boolean z = false;
            while (it.hasNext()) {
                MapItem next = it.next();
                SectionType<DexHeader> sectionType = next.getSectionType();
                if (!z) {
                    if (sectionType == SectionType.HEADER) {
                        z = true;
                    }
                } else if (sectionType.isDataSection()) {
                    return next;
                }
            }
            return null;
        }
    }

    boolean hasMultiLayoutVersion() {
        DexContainerBlock dexContainerBlock = (DexContainerBlock) getParentInstance(DexContainerBlock.class);
        return dexContainerBlock != null && dexContainerBlock.hasMultiLayoutVersion();
    }

    public void remove(SectionType<?> sectionType) {
        remove(get(sectionType));
    }

    public void remove(MapItem mapItem) {
        if (mapItem == null) {
            return;
        }
        ParallelIntegerPair countAndOffset = mapItem.getCountAndOffset();
        countAndOffset.getFirst().set(0);
        countAndOffset.getSecond().set(0);
        this.itemArray.remove((CountedBlockList<MapItem>) mapItem);
        mapItem.setParent(null);
        mapItem.setIndex(-1);
    }

    public MapItem get(SectionType<?> sectionType) {
        Iterator<MapItem> it = iterator();
        while (it.hasNext()) {
            MapItem next = it.next();
            if (sectionType == next.getSectionType()) {
                return next;
            }
        }
        return null;
    }

    public MapItem getOrCreate(SectionType<?> sectionType) {
        MapItem mapItem = get(sectionType);
        if (mapItem != null) {
            return mapItem;
        }
        MapItem createNext = this.itemArray.createNext();
        createNext.setType(sectionType);
        return createNext;
    }

    @Override // java.lang.Iterable
    public Iterator<MapItem> iterator() {
        return this.itemArray.iterator();
    }

    MapItem[] getBodyReaderSorted() {
        List list = CollectionUtil.toList(this.itemArray.iterator(new Predicate() { // from class: com.reandroid.dex.sections.MapList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((MapItem) obj).isNormalItem();
            }
        }));
        list.sort(SectionType.getReadComparator(new Function() { // from class: com.reandroid.dex.sections.MapList$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((MapItem) obj).getSectionType();
            }
        }));
        return (MapItem[]) list.toArray(new MapItem[list.size()]);
    }

    @Override // com.reandroid.dex.common.SectionItemContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        this.itemArray.removeIf(new Predicate() { // from class: com.reandroid.dex.sections.MapList$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((MapItem) obj).hasNoSection();
            }
        });
        sort();
    }

    @Override // com.reandroid.dex.common.SectionItemContainer
    protected void onRefreshed() {
        super.onRefreshed();
        getFileSize().refresh();
        getDataStart().refresh();
        getDataSize().refresh();
    }

    public String toString() {
        Iterator<MapItem> it = this.itemArray.iterator();
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (it.hasNext()) {
            MapItem next = it.next();
            if (i != 0) {
                sb.append('\n');
            }
            if (i < 9) {
                sb.append(' ');
            }
            i++;
            sb.append(i);
            sb.append(") ");
            sb.append(next);
        }
        return sb.toString();
    }

    @Override // com.reandroid.dex.base.PositionAlignedItem
    public DexPositionAlign getPositionAlign() {
        return this.positionAlign;
    }

    static class DataStartReference implements IntegerReference {
        private final MapList mapList;

        @Override // com.reandroid.arsc.item.IntegerReference
        public void set(int i) {
        }

        private DataStartReference(MapList mapList) {
            this.mapList = mapList;
        }

        @Override // com.reandroid.arsc.item.IntegerReference
        public int get() {
            MapItem dataStartItem;
            MapList mapList = this.mapList;
            if (mapList.hasMultiLayoutVersion() || (dataStartItem = mapList.getDataStartItem()) == null) {
                return 0;
            }
            return dataStartItem.getOffset().get();
        }

        public String toString() {
            return Integer.toString(get());
        }
    }

    static class DataSizeReference implements IntegerReference {
        private final MapList mapList;

        @Override // com.reandroid.arsc.item.IntegerReference
        public void set(int i) {
        }

        private DataSizeReference(MapList mapList) {
            this.mapList = mapList;
        }

        @Override // com.reandroid.arsc.item.IntegerReference
        public int get() {
            MapItem dataStartItem;
            MapList mapList = this.mapList;
            if (mapList.hasMultiLayoutVersion() || (dataStartItem = mapList.getDataStartItem()) == null) {
                return 0;
            }
            return mapList.getFileSize().get() - dataStartItem.getOffset().get();
        }

        public String toString() {
            return Integer.toString(get());
        }
    }

    static class FileSizeReference implements IntegerReference {
        private final MapList mapList;

        @Override // com.reandroid.arsc.item.IntegerReference
        public void set(int i) {
        }

        private FileSizeReference(MapList mapList) {
            this.mapList = mapList;
        }

        @Override // com.reandroid.arsc.item.IntegerReference
        public int get() {
            return (this.mapList.getOffset() + this.mapList.countBytes()) - getHeaderBaseOffset();
        }

        private int getHeaderBaseOffset() {
            SectionList sectionList = this.mapList.getSectionList();
            if (sectionList != null) {
                return sectionList.getHeader().getOffsetReference().get();
            }
            return 0;
        }
    }
}
