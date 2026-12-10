package com.reandroid.dex.debug;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.FixedDexContainer;
import com.reandroid.dex.data.DebugInfo;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.smali.model.SmaliCodeSet;
import com.reandroid.dex.smali.model.SmaliDebugElement;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DebugSequence extends FixedDexContainer implements Iterable<DebugElementBlock> {
    private BlockList<DebugElementBlock> elementList;
    private final IntegerReference lineStart;

    public DebugSequence(IntegerReference integerReference) {
        super(2);
        this.lineStart = integerReference;
        addChild(1, DebugEndSequence.INSTANCE);
    }

    public <T1 extends DebugElementBlock> T1 getOrCreateAtAddress(DebugElementType<T1> debugElementType, int i) {
        Iterator<T1> it = iterator(debugElementType);
        T1 t1 = null;
        while (it.hasNext()) {
            T1 next = it.next();
            int targetAddress = next.getTargetAddress();
            if (targetAddress != i) {
                if (targetAddress > i) {
                    break;
                }
                t1 = next;
            } else {
                return next;
            }
        }
        T1 t12 = (T1) createAtPosition(debugElementType, t1 != null ? t1.getIndex() + 1 : 0);
        t12.setTargetAddress(i);
        return t12;
    }

    static /* synthetic */ boolean lambda$getAtAddress$0(int i, DebugElementBlock debugElementBlock) {
        return i == debugElementBlock.getTargetAddress();
    }

    public Iterator<DebugElementBlock> getAtAddress(final int i) {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.debug.DebugSequence$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DebugSequence.lambda$getAtAddress$0(i, (DebugElementBlock) obj);
            }
        });
    }

    public void removeInvalid() {
        for (int size = size() - 1; size >= 0; size--) {
            DebugElementBlock debugElementBlock = get(size);
            if (!debugElementBlock.isValid()) {
                remove(debugElementBlock);
            }
        }
    }

    public int getLineStart() {
        return this.lineStart.get();
    }

    public void setLineStart(int i) {
        if (i == getLineStart()) {
            return;
        }
        setLineStartInternal(i);
        cacheValues();
    }

    void setLineStartInternal(int i) {
        this.lineStart.set(i);
    }

    public Iterator<DebugElementBlock> getExtraLines() {
        return new FilterIterator(iterator(), new Predicate() { // from class: com.reandroid.dex.debug.DebugSequence$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DebugSequence.lambda$getExtraLines$1((DebugElementBlock) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getExtraLines$1(DebugElementBlock debugElementBlock) {
        return !(debugElementBlock instanceof DebugAdvance);
    }

    public boolean removeIf(Predicate<? super DebugElementBlock> predicate) {
        Iterator m191of = FilterIterator.m191of(clonedIterator(), predicate);
        boolean z = false;
        while (m191of.hasNext()) {
            if (removeInternal((DebugElementBlock) m191of.next())) {
                z = true;
            }
        }
        if (z) {
            updateValues();
        }
        return z;
    }

    public boolean remove(DebugElementBlock debugElementBlock) {
        if (debugElementBlock == null || debugElementBlock.getParent(getClass()) != this) {
            return false;
        }
        boolean removeInternal = removeInternal(debugElementBlock);
        if (removeInternal) {
            updateValues();
        }
        return removeInternal;
    }

    private boolean removeInternal(DebugElementBlock debugElementBlock) {
        debugElementBlock.onPreRemove(this);
        boolean remove = getElementList().remove((BlockList<DebugElementBlock>) debugElementBlock);
        if (remove) {
            debugElementBlock.setParent(null);
            debugElementBlock.setIndex(-1);
        }
        return remove;
    }

    public <T1 extends DebugElementBlock> T1 createAtPosition(DebugElementType<T1> debugElementType, int i) {
        T1 newDebugBlock = debugElementType.newDebugBlock();
        add(i, newDebugBlock);
        return newDebugBlock;
    }

    public <T1 extends DebugElementBlock> T1 createNext(DebugElementType<T1> debugElementType) {
        if (debugElementType == DebugElementType.END_SEQUENCE) {
            return DebugEndSequence.INSTANCE;
        }
        T1 newDebugBlock = debugElementType.newDebugBlock();
        add(newDebugBlock);
        return newDebugBlock;
    }

    @Override // com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        int position = blockReader.getPosition();
        int i = 0;
        while (blockReader.read() != 0) {
            i++;
        }
        if (i == 0) {
            return;
        }
        blockReader.seek(position);
        BlockList<DebugElementBlock> unlockElementList = unlockElementList();
        unlockElementList().ensureCapacity(i);
        DebugElementType<?> readNext = readNext(blockReader);
        while (!readNext.m124is(DebugElementType.END_SEQUENCE)) {
            readNext = readNext(blockReader);
        }
        unlockElementList.trimToSize();
        cacheValues();
    }

    private DebugElementType<?> readNext(BlockReader blockReader) throws IOException {
        DebugElementBlock debugElementBlock;
        DebugElementType<?> readFlag = DebugElementType.readFlag(blockReader);
        if (readFlag == DebugElementType.END_SEQUENCE) {
            debugElementBlock = DebugEndSequence.INSTANCE;
        } else {
            DebugElementBlock newDebugBlock = readFlag.newDebugBlock();
            unlockElementList().add(newDebugBlock);
            debugElementBlock = newDebugBlock;
        }
        debugElementBlock.readBytes(blockReader);
        return readFlag;
    }

    private void cacheValues() {
        Iterator<DebugElementBlock> it = iterator();
        DebugElementBlock debugElementBlock = null;
        while (it.hasNext()) {
            DebugElementBlock next = it.next();
            next.cacheValues(this, debugElementBlock);
            debugElementBlock = next;
        }
    }

    private void updateValues() {
        Iterator<DebugElementBlock> clonedIterator = clonedIterator();
        DebugElementBlock debugElementBlock = null;
        while (clonedIterator.hasNext()) {
            DebugElementBlock next = clonedIterator.next();
            next.updateValues(this, debugElementBlock);
            debugElementBlock = next;
        }
    }

    public DebugElementBlock get(int i) {
        return getElementList().get(i);
    }

    public void add(int i, DebugElementBlock debugElementBlock) {
        unlockElementList().add(i, debugElementBlock);
    }

    public <T1 extends DebugElementBlock> Iterator<T1> iterator(final DebugElementType<T1> debugElementType) {
        return ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.dex.debug.DebugSequence$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DebugSequence.lambda$iterator$2(DebugElementType.this, (DebugElementBlock) obj);
            }
        });
    }

    static /* synthetic */ DebugElementBlock lambda$iterator$2(DebugElementType debugElementType, DebugElementBlock debugElementBlock) {
        if (debugElementBlock.getElementType() == debugElementType) {
            return debugElementBlock;
        }
        return null;
    }

    public int size() {
        return getElementList().size();
    }

    public boolean isEmpty() {
        return !getVisible().hasNext();
    }

    public int visibleSize() {
        return CollectionUtil.count(getVisible());
    }

    @Override // java.lang.Iterable
    public Iterator<DebugElementBlock> iterator() {
        return getElementList().iterator();
    }

    public Iterator<DebugElementBlock> getVisible() {
        return getElementList().iterator(new Predicate() { // from class: com.reandroid.dex.debug.DebugSequence$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((DebugElementBlock) obj).isVisible();
            }
        });
    }

    public Iterator<DebugElementBlock> clonedIterator() {
        return getElementList().clonedIterator();
    }

    public boolean add(DebugElementBlock debugElementBlock) {
        if (debugElementBlock == null || debugElementBlock.getClass() == DebugEndSequence.class) {
            return false;
        }
        return unlockElementList().add(debugElementBlock);
    }

    public void clear() {
        getElementList().clearChildes();
    }

    public boolean isRemoved() {
        DebugInfo debugInfo = (DebugInfo) getParentInstance(DebugInfo.class);
        if (debugInfo != null) {
            return debugInfo.isRemoved();
        }
        return true;
    }

    public Iterator<IdItem> usedIds() {
        return new IterableIterator<DebugElementBlock, IdItem>(iterator()) { // from class: com.reandroid.dex.debug.DebugSequence.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(DebugElementBlock debugElementBlock) {
                return debugElementBlock.usedIds();
            }
        };
    }

    private BlockList<DebugElementBlock> unlockElementList() {
        BlockList<DebugElementBlock> blockList = this.elementList;
        if (blockList != null && !BlockList.isImmutableEmpty(blockList)) {
            return blockList;
        }
        BlockList<DebugElementBlock> blockList2 = new BlockList<>();
        this.elementList = blockList2;
        addChild(0, blockList2);
        return blockList2;
    }

    private BlockList<DebugElementBlock> getElementList() {
        BlockList<DebugElementBlock> blockList = this.elementList;
        return (blockList == null || isRemoved()) ? BlockList.empty() : blockList;
    }

    public void merge(DebugSequence debugSequence) {
        this.lineStart.set(debugSequence.lineStart.get());
        int size = debugSequence.size();
        if (size == 0) {
            return;
        }
        unlockElementList().ensureCapacity(size);
        for (int i = 0; i < size; i++) {
            DebugElementBlock debugElementBlock = debugSequence.get(i);
            createNext(debugElementBlock.getElementType()).merge(debugElementBlock);
        }
        cacheValues();
        getElementList().trimToSize();
    }

    public void fromSmali(SmaliCodeSet smaliCodeSet) {
        Iterator<SmaliDebugElement> debugElements = smaliCodeSet.getDebugElements();
        while (debugElements.hasNext()) {
            SmaliDebugElement next = debugElements.next();
            createNext(next.getDebugElementType()).fromSmali(next);
        }
    }

    public int compareSequence(DebugSequence debugSequence) {
        if (debugSequence == null) {
            return -1;
        }
        if (debugSequence == this) {
            return 0;
        }
        Iterator<DebugElementBlock> visible = getVisible();
        Iterator<DebugElementBlock> visible2 = debugSequence.getVisible();
        while (visible.hasNext() && visible2.hasNext()) {
            int compareElement = visible.next().compareElement(visible2.next());
            if (compareElement != 0) {
                return compareElement;
            }
        }
        if (visible.hasNext()) {
            return 1;
        }
        return visible2.hasNext() ? -1 : 0;
    }

    public boolean startsWith(DebugSequence debugSequence) {
        if (debugSequence == null) {
            return false;
        }
        if (debugSequence == this) {
            return true;
        }
        Iterator<DebugElementBlock> visible = getVisible();
        Iterator<DebugElementBlock> visible2 = debugSequence.getVisible();
        while (visible.hasNext() && visible2.hasNext()) {
            if (!visible.next().equals(visible2.next())) {
                return false;
            }
        }
        return !visible2.hasNext();
    }

    public int hashCode() {
        Iterator<DebugElementBlock> visible = getVisible();
        int i = 1;
        while (visible.hasNext()) {
            i = (i * 31) + (visible.next().hashCode() * 31);
        }
        return i;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            Iterator<DebugElementBlock> visible = getVisible();
            Iterator<DebugElementBlock> visible2 = ((DebugSequence) obj).getVisible();
            while (visible.hasNext() && visible2.hasNext()) {
                if (!visible.next().equals(visible2.next())) {
                    return false;
                }
            }
            if (!visible.hasNext() && !visible2.hasNext()) {
                return true;
            }
        }
        return false;
    }

    public String toString() {
        return "start=" + this.lineStart + ", elements=" + getElementList();
    }
}
