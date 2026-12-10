package com.reandroid.dex.sections;

import com.reandroid.arsc.base.OffsetSupplier;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.common.ArraySupplier;
import com.reandroid.dex.common.FullRefresh;
import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.header.DexHeader;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.smali.model.SmaliClass;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArraySupplierIterator;
import com.reandroid.utils.collection.CollectionUtil;
import java.io.IOException;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class SectionList extends FixedBlockContainer implements SectionTool, OffsetSupplier, Iterable<Section<?>>, ArraySupplier<Section<?>>, FullRefresh {
    private final IntegerReference baseOffset;
    private final DexHeader dexHeader;
    private final MapList mapList;
    private final BlockList<Section<?>> sectionArray;
    private final Map<SectionType<?>, Section<?>> typeMap;

    @Override // com.reandroid.dex.common.SectionTool
    public SectionList getSectionList() {
        return this;
    }

    public SectionList() {
        super(1);
        BlockList<Section<?>> blockList = new BlockList<>();
        this.sectionArray = blockList;
        DexHeader dexHeader = new DexHeader();
        IntegerReference offsetReference = dexHeader.getOffsetReference();
        this.baseOffset = offsetReference;
        Section<DexHeader> createSpecialSection = SectionType.HEADER.createSpecialSection(offsetReference);
        createSpecialSection.add(dexHeader);
        Section<MapList> createSpecialSection2 = SectionType.MAP_LIST.createSpecialSection(dexHeader.map);
        MapList mapList = new MapList(dexHeader.map);
        createSpecialSection2.add(mapList);
        blockList.add(createSpecialSection);
        blockList.add(createSpecialSection2);
        HashMap hashMap = new HashMap();
        this.typeMap = hashMap;
        addChild(0, blockList);
        this.dexHeader = dexHeader;
        this.mapList = mapList;
        hashMap.put(SectionType.HEADER, createSpecialSection);
        hashMap.put(SectionType.MAP_LIST, createSpecialSection2);
    }

    public int shrink() {
        int i = 0;
        while (true) {
            int clearDuplicateData = clearDuplicateData();
            if (clearDuplicateData == 0) {
                return i + clearEmptySections();
            }
            i += clearDuplicateData;
        }
    }

    public int clearDuplicateData() {
        refresh();
        int i = 0;
        for (SectionType<?> sectionType : SectionType.getRemoveOrderList()) {
            Section section = getSection(sectionType);
            if (section != null) {
                i += section.clearDuplicates();
            }
        }
        if (i != 0) {
            refresh();
        }
        return i;
    }

    public int clearUnused() {
        int i = 0;
        for (SectionType<?> sectionType : SectionType.getRemoveOrderList()) {
            Section section = getSection(sectionType);
            if (section != null) {
                i += section.clearUnused();
            }
        }
        return i;
    }

    public int clearEmptySections() {
        int i = 0;
        for (Section<?> section : CollectionUtil.toList(getSections())) {
            if (section.isEmpty()) {
                remove(section);
                i++;
            }
        }
        return i;
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        this.mapList.refresh();
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        readSections(blockReader, null);
    }

    void readSections(BlockReader blockReader, Predicate<SectionType<?>> predicate) throws IOException {
        int position = blockReader.getPosition();
        DexHeader header = getHeader();
        header.getOffsetReference().set(position);
        readSpecialSections(blockReader);
        readBody(blockReader, predicate);
        blockReader.seek(position + header.getFileSize());
    }

    private void readSpecialSections(BlockReader blockReader) throws IOException {
        getSection(SectionType.HEADER).readBytes(blockReader);
        getSection(SectionType.MAP_LIST).readBytes(blockReader);
        ensureMapList(getSection(SectionType.HEADER));
        ensureMapList(getSection(SectionType.MAP_LIST));
    }

    private void readBody(BlockReader blockReader, Predicate<SectionType<?>> predicate) throws IOException {
        for (MapItem mapItem : this.mapList.getBodyReaderSorted()) {
            SectionType<?> sectionType = mapItem.getSectionType();
            if (predicate == null || predicate.test(sectionType)) {
                loadSection(mapItem, blockReader);
            }
        }
        this.sectionArray.sort(getOffsetComparator());
        this.mapList.linkHeader(this.dexHeader);
    }

    private void loadSection(MapItem mapItem, BlockReader blockReader) throws IOException {
        Section<?> section = getSection(mapItem.getSectionType());
        if (section == null) {
            section = mapItem.createNewSection();
            add(section);
        }
        if (ownsSection(section)) {
            section.readBytes(blockReader);
        } else {
            ensureMapList(section);
        }
    }

    @Override // com.reandroid.dex.common.SectionTool
    public boolean isReading() {
        DexContainerBlock dexContainerBlock = getDexContainerBlock();
        if (dexContainerBlock != null) {
            return dexContainerBlock.isReading();
        }
        return true;
    }

    public DexContainerBlock getDexContainerBlock() {
        DexLayoutBlock layoutBlock = getLayoutBlock();
        if (layoutBlock != null) {
            return layoutBlock.getDexContainerBlock();
        }
        return (DexContainerBlock) ObjectsUtil.getNull();
    }

    public DexLayoutBlock getLayoutBlock() {
        return (DexLayoutBlock) getParentInstance(DexLayoutBlock.class);
    }

    public <T1 extends SectionItem> Section<T1> add(Section<T1> section) {
        int i;
        SectionType<T1> sectionType = section.getSectionType();
        Section<T1> section2 = getSection(sectionType);
        if (section2 == section) {
            return section2;
        }
        if (section2 != null) {
            throw new IllegalArgumentException("Already contains section type: " + sectionType + ", existing = " + section2 + ", section = " + section);
        }
        BlockList<Section<?>> blockList = this.sectionArray;
        int size = blockList.size();
        if (sectionType == SectionType.HEADER) {
            i = 0;
        } else if (sectionType == SectionType.MAP_LIST) {
            i = blockList.size();
        } else {
            int i2 = 1;
            if (section.getOffset() == 0) {
                for (int i3 = 1; i3 < size; i3++) {
                    SectionType<?> sectionType2 = blockList.get(i3).getSectionType();
                    if ((sectionType.isIdSection() && sectionType2.isIdSection()) || (sectionType.isDataSection() && sectionType2.isDataSection())) {
                        i2++;
                    }
                }
            } else {
                int offset = section.getOffset();
                for (int i4 = 1; i4 < size; i4++) {
                    if (offset > blockList.get(i4).getOffset()) {
                        i2++;
                    }
                }
            }
            i = i2;
        }
        blockList.add(i, section);
        this.typeMap.put(section.getSectionType(), section);
        return section;
    }

    public DexHeader getHeader() {
        return this.dexHeader;
    }

    public MapList getMapList() {
        return this.mapList;
    }

    public void remove(Section<?> section) {
        if (section != null) {
            if (this.typeMap.remove(section.getSectionType()) != section) {
                return;
            }
            section.onRemove(this);
            this.sectionArray.remove((BlockList<Section<?>>) section);
        }
    }

    private Section<?> cut(Section<?> section) {
        if (!this.sectionArray.remove((BlockList<Section<?>>) section)) {
            return null;
        }
        this.typeMap.remove(section.getSectionType());
        return section;
    }

    public void clear() {
        Iterator<Section<?>> sections = getSections();
        while (sections.hasNext()) {
            sections.next().onRemove(this);
        }
        this.sectionArray.clearChildes();
        this.typeMap.clear();
    }

    public void clearPoolMap(SectionType<?> sectionType) {
        Section section = getSection(sectionType);
        if (section != null) {
            section.clearPoolMap();
        }
    }

    public void clearPoolMap() {
        Iterator<Section<?>> it = iterator();
        while (it.hasNext()) {
            it.next().clearPoolMap();
        }
    }

    public void sortSection(SectionType<?>[] sectionTypeArr) {
        this.sectionArray.sort(SectionType.comparator(sectionTypeArr, new Function() { // from class: com.reandroid.dex.sections.SectionList$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((Section) obj).getSectionType();
            }
        }));
        this.mapList.sort();
    }

    @Override // com.reandroid.dex.common.FullRefresh
    public void refreshFull() {
        for (SectionType<?> sectionType : SectionType.getSortSectionsOrder()) {
            Section section = getSection(sectionType);
            if (section != null) {
                section.refreshFull();
            }
        }
        clearDuplicateData();
        if (clearEmptySections() != 0) {
            refresh();
        }
    }

    public boolean sortStrings() {
        boolean sortItems = sortItems(SectionType.STRING_DATA);
        if (sortItems(SectionType.STRING_ID)) {
            sortItems = true;
        }
        if (sortItems(SectionType.TYPE_ID)) {
            sortItems = true;
        }
        if (sortItems(SectionType.PROTO_ID)) {
            sortItems = true;
        }
        if (sortItems(SectionType.FIELD_ID)) {
            sortItems = true;
        }
        if (sortItems(SectionType.METHOD_ID)) {
            sortItems = true;
        }
        if (sortItems(SectionType.CLASS_ID)) {
            sortItems = true;
        }
        if (sortItems(SectionType.ANNOTATION_SET)) {
            return true;
        }
        return sortItems;
    }

    private boolean sortItems(SectionType<?> sectionType) {
        Section section = getSection(sectionType);
        if (section != null) {
            return section.sort();
        }
        return false;
    }

    public <T1 extends SectionItem> T1 getLoaded(SectionType<T1> sectionType, Key key) {
        Section<T1> section = getSection(sectionType);
        if (section != null) {
            return section.getSectionItem(key);
        }
        return null;
    }

    @Override // com.reandroid.dex.common.SectionTool
    public <T1 extends SectionItem> Section<T1> getSection(SectionType<T1> sectionType) {
        if (sectionType == null) {
            return null;
        }
        Section<T1> ownedSection = getOwnedSection(sectionType);
        return (ownedSection == null && sectionType.isSharedSection()) ? getForeignSection(sectionType) : ownedSection;
    }

    private <T1 extends SectionItem> Section<T1> getForeignSection(SectionType<T1> sectionType) {
        Section<T1> ownedSection;
        DexContainerBlock dexContainerBlock = getDexContainerBlock();
        if (dexContainerBlock == null) {
            return null;
        }
        Iterator<SectionList> sectionLists = dexContainerBlock.getSectionLists();
        while (sectionLists.hasNext()) {
            SectionList next = sectionLists.next();
            if (next != this && (ownedSection = next.getOwnedSection(sectionType)) != null) {
                return ownedSection;
            }
        }
        return null;
    }

    <T1 extends SectionItem> Section<T1> getOwnedSection(SectionType<T1> sectionType) {
        return (Section) ObjectsUtil.cast(this.typeMap.get(sectionType));
    }

    private boolean ownsSection(Section<?> section) {
        return section != null && section.getParent(getClass()) == this;
    }

    @Override // com.reandroid.dex.common.SectionTool
    public <T1 extends SectionItem> Section<T1> getOrCreateSection(SectionType<T1> sectionType) {
        Section<T1> section = getSection(sectionType);
        if (section != null) {
            return section;
        }
        if (sectionType == SectionType.MAP_LIST || sectionType == SectionType.HEADER) {
            return null;
        }
        MapItem orCreate = getMapList().getOrCreate(sectionType);
        Section<T1> createNewSection = orCreate.createNewSection();
        add(createNewSection);
        if (!isReading()) {
            sortSection(SectionType.getR8Order());
            orCreate.link(getHeader());
        }
        return createNewSection;
    }

    void ensureInitialized(SectionType<?>... sectionTypeArr) {
        if (isReading() || sectionTypeArr == null || sectionTypeArr.length == 0) {
            return;
        }
        for (SectionType<?> sectionType : sectionTypeArr) {
            if (sectionType != null) {
                ensureMapList(getOrCreateSection(sectionType));
            }
        }
        getMapList().linkHeader(getHeader());
    }

    private void ensureMapList(Section<?> section) {
        MapItem orCreate;
        SectionType<?> sectionType = section.getSectionType();
        MapList mapList = getMapList();
        if (isReading()) {
            orCreate = mapList.get(sectionType);
        } else {
            orCreate = mapList.getOrCreate(sectionType);
        }
        section.addCountAndOffset(orCreate.getCountAndOffset());
    }

    public int indexOf(Section<?> section) {
        return this.sectionArray.indexOf(section);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.common.ArraySupplier
    public Section<?> get(int i) {
        return this.sectionArray.get(i);
    }

    public boolean contains(Key key) {
        if (key == null) {
            return false;
        }
        SectionType<?> sectionType = SectionType.getSectionType(key);
        if (sectionType != null) {
            return contains(sectionType, key);
        }
        throw new IllegalArgumentException("Unknown key type: " + key.getClass() + ", '" + key + "'");
    }

    private boolean contains(SectionType<?> sectionType, Key key) {
        Section section = getSection(sectionType);
        if (section != null) {
            return section.contains(key);
        }
        return false;
    }

    public void keyChangedInternal(SectionItem sectionItem, SectionType<?> sectionType, Key key) {
        ClassId classId;
        Section section = getSection(sectionType);
        if (section != null) {
            section.keyChanged(sectionItem, key);
            if (sectionType != SectionType.TYPE_ID || (classId = (ClassId) getLoaded(SectionType.CLASS_ID, key)) == null) {
                return;
            }
            classId.getKey();
        }
    }

    public Iterator<Section<?>> getSections() {
        return this.sectionArray.arrayIterator();
    }

    public Iterator<IdSection<?>> getIdSections() {
        return (Iterator) ObjectsUtil.cast(this.sectionArray.iterator(IdSection.class));
    }

    @Override // com.reandroid.common.CountSupplier
    public int getCount() {
        return this.sectionArray.size();
    }

    public Iterator<Section<?>> getSharedSections() {
        return CollectionUtil.copyOf(this.sectionArray.iterator(new Predicate() { // from class: com.reandroid.dex.sections.SectionList$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean isSharedSection;
                isSharedSection = ((Section) obj).getSectionType().isSharedSection();
                return isSharedSection;
            }
        }));
    }

    @Override // java.lang.Iterable
    public Iterator<Section<?>> iterator() {
        return ArraySupplierIterator.m182of(this);
    }

    @Override // com.reandroid.arsc.base.OffsetSupplier, com.reandroid.dex.base.DexArraySupplier
    public IntegerReference getOffsetReference() {
        return this.baseOffset;
    }

    void transferSharedSectionsFrom(SectionList sectionList) {
        if (sectionList != this) {
            Iterator<Section<?>> sharedSections = sectionList.getSharedSections();
            while (sharedSections.hasNext()) {
                transferSharedSection(sectionList, sharedSections.next());
            }
        }
    }

    private void transferSharedSection(SectionList sectionList, Section<?> section) {
        Section<?> cut = sectionList.cut(section);
        if (cut != null) {
            add(cut);
            cut.addCountAndOffset(this.mapList.get(cut.getSectionType()).getCountAndOffset());
        }
    }

    private boolean canAddAll(Collection<IdItem> collection) {
        Iterator<IdSection<?>> idSections = getIdSections();
        while (idSections.hasNext()) {
            if (!idSections.next().canAddAll(collection, 200)) {
                return false;
            }
        }
        return true;
    }

    public boolean merge(MergeOptions mergeOptions, ClassId classId) {
        if (classId == null) {
            mergeOptions.onMergeError((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), classId, "Null class id");
            return false;
        }
        if (classId.getParent() == null) {
            mergeOptions.onMergeError((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), classId, "Destroyed class id");
            return false;
        }
        if (classId.getParent(SectionList.class) == this) {
            mergeOptions.onMergeError((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), classId, "Class id is on same section");
            return false;
        }
        if (mergeOptions.skipMerging(classId, classId.getKey())) {
            return false;
        }
        if (contains(SectionType.CLASS_ID, classId.getKey())) {
            mergeOptions.onDuplicate(classId);
            return false;
        }
        if (!canAddAll(classId.listUsedIds())) {
            mergeOptions.onDexFull((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), classId);
            return false;
        }
        ((ClassId) getOrCreateSection(SectionType.CLASS_ID).getOrCreate(classId.getKey())).merge(classId);
        if (mergeOptions.relocateClass()) {
            classId.removeSelf();
        }
        mergeOptions.onMergeSuccess(classId, classId.getKey());
        return true;
    }

    public boolean merge(MergeOptions mergeOptions, SectionList sectionList) {
        boolean z = false;
        if (sectionList == this) {
            mergeOptions.onMergeError((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), sectionList, "Can not merge with self");
            return false;
        }
        if (sectionList.getParent() == null) {
            mergeOptions.onMergeError((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), sectionList, "Destroyed section list");
            return false;
        }
        Section section = sectionList.getSection(SectionType.CLASS_ID);
        if (section != null && section.getCount() != 0) {
            Section orCreateSection = getOrCreateSection(SectionType.CLASS_ID);
            SectionArray itemArray = section.getItemArray();
            int size = itemArray.size() - 1;
            boolean z2 = false;
            while (true) {
                if (size < 0) {
                    z = true;
                    break;
                }
                ClassId classId = (ClassId) itemArray.get(size);
                TypeKey key = classId.getKey();
                if (!mergeOptions.skipMerging(classId, key)) {
                    if (orCreateSection.contains(key)) {
                        mergeOptions.onDuplicate(classId);
                    } else {
                        if (!canAddAll(classId.listUsedIds())) {
                            mergeOptions.onDexFull((DexLayoutBlock) getParentInstance(DexLayoutBlock.class), classId);
                            break;
                        }
                        ((ClassId) orCreateSection.getOrCreate(classId.getKey())).merge(classId);
                        mergeOptions.onMergeSuccess(classId, key);
                        if (mergeOptions.relocateClass()) {
                            classId.removeSelf();
                        }
                        z2 = true;
                    }
                }
                size--;
            }
            if (section.getCount() == 0) {
                ((DexLayoutBlock) section.getSectionList().getParentInstance(DexLayoutBlock.class)).clear();
            }
            if (z2) {
                sortStrings();
                refresh();
            }
        }
        return z;
    }

    public ClassId fromSmali(SmaliClass smaliClass) throws IOException {
        ClassId classId = (ClassId) getOrCreateSectionItem(SectionType.CLASS_ID, smaliClass.getKey());
        classId.fromSmali(smaliClass);
        return classId;
    }

    private static <T1 extends Section<?>> Comparator<T1> getOffsetComparator() {
        return new Comparator() { // from class: com.reandroid.dex.sections.SectionList$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return SectionList.lambda$getOffsetComparator$1((Section) obj, (Section) obj2);
            }
        };
    }

    static /* synthetic */ int lambda$getOffsetComparator$1(Section section, Section section2) {
        if (section == section2) {
            return 0;
        }
        if (section == null) {
            return 1;
        }
        return section.compareOffset(section2);
    }
}
