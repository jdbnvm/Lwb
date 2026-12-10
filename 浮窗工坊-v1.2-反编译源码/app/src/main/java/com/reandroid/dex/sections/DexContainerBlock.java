package com.reandroid.dex.sections;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.common.BytesOutputStream;
import com.reandroid.dex.common.FullRefresh;
import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.header.DexHeader;
import com.reandroid.utils.collection.ArrayUtil;
import com.reandroid.utils.collection.ComputeIterator;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DexContainerBlock extends BlockList<DexLayoutBlock> implements FullRefresh, Iterable<DexLayoutBlock> {
    private LayoutBlockChangedListener layoutBlockChangedListener;
    private boolean mReading;
    private String mSimpleName;
    private Object mTag;

    public interface LayoutBlockChangedListener {
        void onLayoutAdded(DexLayoutBlock dexLayoutBlock);

        void onLayoutRemoved(DexLayoutBlock dexLayoutBlock);

        void onLayoutsCleared();
    }

    public boolean isMultiLayout() {
        return size() > 1;
    }

    public boolean hasMultiLayoutVersion() {
        return getVersion() >= 41;
    }

    public boolean isEmpty() {
        Iterator<DexLayoutBlock> it = iterator();
        while (it.hasNext()) {
            if (!it.next().isEmpty()) {
                return false;
            }
        }
        return true;
    }

    public int clearUnused() {
        int i = 0;
        while (true) {
            clearUsageTypes();
            refresh();
            int clearUnusedItems = clearUnusedItems();
            if (clearUnusedItems == 0) {
                return i;
            }
            i += clearUnusedItems;
        }
    }

    private int clearUnusedItems() {
        Iterator<DexLayoutBlock> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().getSectionList().clearUnused();
        }
        return i;
    }

    private void clearUsageTypes() {
        Iterator<DexLayoutBlock> it = iterator();
        while (it.hasNext()) {
            Iterator<Section<?>> it2 = it.next().getSectionList().iterator();
            while (it2.hasNext()) {
                it2.next().clearUsageTypes();
            }
        }
    }

    public void clearEmptyLayouts() {
        removeIf(new Predicate() { // from class: com.reandroid.dex.sections.DexContainerBlock$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((DexLayoutBlock) obj).isEmpty();
            }
        });
    }

    public void clearEmptySections() {
        Iterator<DexLayoutBlock> it = iterator();
        while (it.hasNext()) {
            it.next().clearEmptySections();
        }
    }

    public void clear() {
        clearChildes();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public boolean add(DexLayoutBlock dexLayoutBlock) {
        boolean add = super.add((DexContainerBlock) dexLayoutBlock);
        notifyAdded(dexLayoutBlock);
        return add;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void add(int i, DexLayoutBlock dexLayoutBlock) {
        super.add(i, (int) dexLayoutBlock);
        notifyAdded(dexLayoutBlock);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void clearChildes() {
        super.clearChildes();
        notifyLayoutsCleared();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public DexLayoutBlock createNext() {
        DexLayoutBlock dexLayoutBlock = new DexLayoutBlock();
        add(dexLayoutBlock);
        onCreatedNew(dexLayoutBlock);
        return dexLayoutBlock;
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void ensureSize(int i) {
        while (size() < i) {
            createNextDefault();
        }
    }

    public DexLayoutBlock createNextDefault() {
        DexLayoutBlock dexLayoutBlock = new DexLayoutBlock();
        add(dexLayoutBlock);
        onCreatedNew(dexLayoutBlock);
        dexLayoutBlock.initialize(SectionType.getR8Order());
        transferSharedToLast();
        return dexLayoutBlock;
    }

    private void onCreatedNew(DexLayoutBlock dexLayoutBlock) {
        if (dexLayoutBlock.getIndex() == 0) {
            return;
        }
        fixMinimumVersion();
        dexLayoutBlock.setVersion(get(0).getVersion());
    }

    private void fixMinimumVersion() {
        if (isMultiLayout()) {
            Iterator<DexLayoutBlock> it = iterator();
            while (it.hasNext()) {
                DexLayoutBlock next = it.next();
                if (next.getVersion() < 41) {
                    next.setVersion(41);
                }
            }
        }
    }

    @Override // com.reandroid.dex.common.FullRefresh
    public void refreshFull() {
        int[] checkSums = getCheckSums();
        boolean z = checkSums.length > 1;
        int size = size();
        for (int i = 0; i < size; i++) {
            refreshFullLayouts();
            if (z) {
                int[] checkSums2 = getCheckSums();
                if (ArrayUtil.areEqual(checkSums, checkSums2)) {
                    return;
                }
                refresh();
                checkSums = getCheckSums();
                if (ArrayUtil.areEqual(checkSums2, checkSums)) {
                    return;
                }
            }
        }
    }

    private int[] getCheckSums() {
        int size = size();
        int[] iArr = new int[size];
        for (int i = 0; i < size; i++) {
            iArr[i] = get(i).getHeader().checksum.getValue();
        }
        return iArr;
    }

    private void refreshFullLayouts() {
        clearUnused();
        clearEmptyLayouts();
        Iterator<DexLayoutBlock> it = iterator();
        while (it.hasNext()) {
            it.next().refreshFull();
        }
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onPreRefresh() {
        super.onPreRefresh();
        fixMinimumVersion();
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void onPreRemove(DexLayoutBlock dexLayoutBlock) {
        super.onPreRemove((DexContainerBlock) dexLayoutBlock);
        notifyRemoved(dexLayoutBlock);
    }

    private void notifyAdded(DexLayoutBlock dexLayoutBlock) {
        LayoutBlockChangedListener layoutBlockChangedListener = this.layoutBlockChangedListener;
        if (layoutBlockChangedListener != null) {
            layoutBlockChangedListener.onLayoutAdded(dexLayoutBlock);
        }
    }

    private void notifyRemoved(DexLayoutBlock dexLayoutBlock) {
        LayoutBlockChangedListener layoutBlockChangedListener = this.layoutBlockChangedListener;
        if (layoutBlockChangedListener != null) {
            layoutBlockChangedListener.onLayoutRemoved(dexLayoutBlock);
        }
    }

    private void notifyLayoutsCleared() {
        LayoutBlockChangedListener layoutBlockChangedListener = this.layoutBlockChangedListener;
        if (layoutBlockChangedListener != null) {
            layoutBlockChangedListener.onLayoutsCleared();
        }
    }

    @Override // com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        readChildes(blockReader);
    }

    @Override // com.reandroid.arsc.container.BlockList
    public void readChildes(BlockReader blockReader) throws IOException {
        readBytes(blockReader, null);
    }

    public void readBytes(BlockReader blockReader, Predicate<SectionType<?>> predicate) throws IOException {
        this.mReading = true;
        int size = size();
        for (int i = 0; i < size; i++) {
            get(i).readBytes(blockReader, predicate);
        }
        while (blockReader.isAvailable()) {
            createNext().readBytes(blockReader, predicate);
        }
        transferSharedToLast();
        this.mReading = false;
    }

    private void transferSharedToLast() {
        int size = size() - 1;
        if (size >= 1) {
            DexLayoutBlock dexLayoutBlock = get(size);
            for (int i = 0; i < size; i++) {
                dexLayoutBlock.transferSharedSectionsFrom(get(i));
            }
        }
    }

    public int getFileSize() {
        Iterator<DexLayoutBlock> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().getFileSize();
        }
        return i;
    }

    @Override // com.reandroid.arsc.container.BlockList, com.reandroid.arsc.base.Block
    public byte[] getBytes() {
        BytesOutputStream bytesOutputStream = new BytesOutputStream(getFileSize());
        try {
            writeBytes(bytesOutputStream);
            bytesOutputStream.close();
        } catch (IOException unused) {
        }
        return bytesOutputStream.toByteArray();
    }

    public <T1 extends SectionItem> Iterator<Section<T1>> getSections(final SectionType<T1> sectionType) {
        return ComputeIterator.m186of(getSectionLists(), new Function() { // from class: com.reandroid.dex.sections.DexContainerBlock$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                Section section;
                section = ((SectionList) obj).getSection(SectionType.this);
                return section;
            }
        });
    }

    public Iterator<SectionList> getSectionLists() {
        return ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.dex.sections.DexContainerBlock$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((DexLayoutBlock) obj).getSectionList();
            }
        });
    }

    public boolean isReading() {
        return this.mReading;
    }

    public int getVersion() {
        DexLayoutBlock first = getFirst();
        if (first != null) {
            return first.getVersion();
        }
        return 0;
    }

    public void setVersion(int i) {
        Iterator<DexLayoutBlock> it = iterator();
        while (it.hasNext()) {
            it.next().setVersion(i);
        }
    }

    public void combineFrom(DexLayoutBlock dexLayoutBlock) {
        combineFrom(MergeOptions.DEFAULT, dexLayoutBlock);
    }

    public void combineFrom(MergeOptions mergeOptions, DexLayoutBlock dexLayoutBlock) {
        if (containsExact(dexLayoutBlock) || dexLayoutBlock.isEmpty()) {
            return;
        }
        DexLayoutBlock last = getLast();
        if (last == null || !last.isEmpty()) {
            last = createNextDefault();
        }
        last.merge(mergeOptions, dexLayoutBlock);
        fixMinimumVersion();
    }

    public void combineFrom(DexContainerBlock dexContainerBlock) {
        Iterator<DexLayoutBlock> it = dexContainerBlock.iterator();
        while (it.hasNext()) {
            combineFrom(it.next());
        }
    }

    public void combineFrom(MergeOptions mergeOptions, DexContainerBlock dexContainerBlock) {
        Iterator<DexLayoutBlock> it = dexContainerBlock.iterator();
        while (it.hasNext()) {
            combineFrom(mergeOptions, it.next());
        }
    }

    public String getSimpleName() {
        return this.mSimpleName;
    }

    public void setSimpleName(String str) {
        this.mSimpleName = str;
    }

    public Object getTag() {
        return this.mTag;
    }

    public void setTag(Object obj) {
        this.mTag = obj;
    }

    public void setLayoutBlockChangedListener(LayoutBlockChangedListener layoutBlockChangedListener) {
        this.layoutBlockChangedListener = layoutBlockChangedListener;
    }

    public static DexContainerBlock createDefault() {
        DexContainerBlock dexContainerBlock = new DexContainerBlock();
        dexContainerBlock.createNextDefault();
        return dexContainerBlock;
    }

    public static boolean isDexFile(InputStream inputStream) {
        try {
            return isDexFile(DexHeader.readHeader(inputStream));
        } catch (IOException unused) {
            return false;
        }
    }

    public static boolean isDexFile(File file) {
        if (file != null && file.isFile()) {
            try {
                return isDexFile(DexHeader.readHeader(file));
            } catch (IOException unused) {
            }
        }
        return false;
    }

    private static boolean isDexFile(DexHeader dexHeader) {
        int version;
        return dexHeader != null && dexHeader.magic.isValid() && (version = dexHeader.getVersion()) > 0 && version < 1000;
    }
}
