package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.debug.DebugElementBlock;
import com.reandroid.dex.debug.DebugParameterBlock;
import com.reandroid.dex.debug.DebugSequence;
import com.reandroid.dex.key.DataKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class DebugInfo extends DataItem implements KeyReference, Comparable<DebugInfo> {
    private static final Creator<DebugParameterBlock> CREATOR = new Creator() { // from class: com.reandroid.dex.data.DebugInfo$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new DebugParameterBlock();
        }
    };
    private final DataKey<DebugInfo> debugKey;
    private final Ule128Item debugParameterCount;
    private BlockList<DebugParameterBlock> debugParametersArray;
    private final DebugSequence debugSequence;
    private final Ule128Item lineStart;

    public DebugInfo() {
        super(4);
        Ule128Item ule128Item = new Ule128Item(true);
        this.lineStart = ule128Item;
        Ule128Item ule128Item2 = new Ule128Item();
        this.debugParameterCount = ule128Item2;
        DebugSequence debugSequence = new DebugSequence(ule128Item);
        this.debugSequence = debugSequence;
        addChildBlock(0, ule128Item);
        addChildBlock(1, ule128Item2);
        addChildBlock(3, debugSequence);
        this.debugKey = new DataKey<>(this);
    }

    @Override // com.reandroid.dex.common.SectionItem
    public boolean isBlank() {
        return isEmpty();
    }

    public boolean isEmpty() {
        return (hasParameters() || hasSequence()) ? false : true;
    }

    public void removeInvalidElements() {
        DebugSequence debugSequence = getDebugSequence();
        if (debugSequence != null) {
            debugSequence.removeInvalid();
        }
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public DataKey<DebugInfo> getKey() {
        return this.debugKey;
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        merge((DebugInfo) ((DataKey) key).getItem());
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<DebugInfo> getSectionType() {
        return SectionType.DEBUG_INFO;
    }

    public int getParameterCount() {
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        if (blockList != null) {
            return blockList.size();
        }
        return 0;
    }

    public DebugParameterBlock getDebugParameter(int i) {
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        if (blockList != null) {
            return blockList.get(i);
        }
        return null;
    }

    public DebugParameterBlock getOrCreateDebugParameter(int i) {
        BlockList<DebugParameterBlock> initParametersArray = initParametersArray();
        initParametersArray.ensureSize(i + 1);
        return initParametersArray.get(i);
    }

    public void removeDebugParameter(int i) {
        DebugParameterBlock debugParameterBlock;
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        if (blockList == null || (debugParameterBlock = blockList.get(i)) == null) {
            return;
        }
        if (i == blockList.getCount() - 1) {
            blockList.remove((BlockList<DebugParameterBlock>) debugParameterBlock);
        } else {
            debugParameterBlock.set(0);
        }
        blockList.refresh();
    }

    public boolean hasSequence() {
        return !getDebugSequence().isEmpty();
    }

    public boolean hasParameters() {
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        return (blockList == null || blockList.size() == 0) ? false : true;
    }

    public Iterator<DebugParameterBlock> getParameters() {
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        if (blockList != null) {
            return blockList.iterator();
        }
        return EmptyIterator.m187of();
    }

    public Iterator<DebugElementBlock> getExtraLines() {
        return getDebugSequence().getExtraLines();
    }

    public DebugSequence getDebugSequence() {
        return this.debugSequence;
    }

    @Override // com.reandroid.dex.common.SectionItemContainer, com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        this.lineStart.onReadBytes(blockReader);
        this.debugParameterCount.onReadBytes(blockReader);
        if (this.debugParameterCount.get() > 0) {
            BlockList<DebugParameterBlock> initParametersArray = initParametersArray();
            initParametersArray.setSize(this.debugParameterCount.get());
            initParametersArray.readChildes(blockReader);
        }
        this.debugSequence.onReadBytes(blockReader);
    }

    private BlockList<DebugParameterBlock> initParametersArray() {
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        if (blockList != null) {
            return blockList;
        }
        BlockList<DebugParameterBlock> blockList2 = new BlockList<>();
        this.debugParametersArray = blockList2;
        addChildBlock(2, blockList2);
        blockList2.setCreator(CREATOR);
        return blockList2;
    }

    public void onRemove() {
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        if (blockList != null) {
            this.debugParametersArray = null;
            blockList.clearChildes();
        }
        this.debugSequence.clear();
    }

    @Override // com.reandroid.dex.common.SectionItemContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        removeInvalidElements();
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItemContainer
    protected void onRefreshed() {
        super.onRefreshed();
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        this.debugParameterCount.set(blockList != null ? blockList.size() : 0);
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return CombiningIterator.two(new IterableIterator<DebugParameterBlock, IdItem>(getParameters()) { // from class: com.reandroid.dex.data.DebugInfo.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(DebugParameterBlock debugParameterBlock) {
                return debugParameterBlock.usedIds();
            }
        }, getDebugSequence().usedIds());
    }

    public void merge(DebugInfo debugInfo) {
        if (debugInfo == this) {
            return;
        }
        this.lineStart.set(debugInfo.lineStart.get());
        int parameterCount = debugInfo.getParameterCount();
        this.debugParameterCount.set(parameterCount);
        if (parameterCount != 0) {
            BlockList<DebugParameterBlock> initParametersArray = initParametersArray();
            initParametersArray.setSize(parameterCount);
            for (int i = 0; i < parameterCount; i++) {
                initParametersArray.get(i).merge(debugInfo.getDebugParameter(i));
            }
        }
        getDebugSequence().merge(debugInfo.getDebugSequence());
    }

    public boolean startsWith(DebugInfo debugInfo) {
        if (this == debugInfo) {
            return true;
        }
        if (debugInfo == null || this.lineStart.get() != debugInfo.lineStart.get()) {
            return false;
        }
        if (debugInfo.isEmpty()) {
            return true;
        }
        if (!isEmpty() && ObjectsUtil.equals(this.debugParametersArray, debugInfo.debugParametersArray)) {
            return getDebugSequence().startsWith(debugInfo.getDebugSequence());
        }
        return false;
    }

    @Override // java.lang.Comparable
    public int compareTo(DebugInfo debugInfo) {
        if (debugInfo == null) {
            return -1;
        }
        int compare = CompareUtil.compare(getParameterCount(), debugInfo.getParameterCount());
        if (compare != 0) {
            return compare;
        }
        CompareUtil.compare(this.lineStart.get(), debugInfo.lineStart.get());
        return getDebugSequence().compareSequence(debugInfo.getDebugSequence());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DebugInfo debugInfo = (DebugInfo) obj;
            boolean isEmpty = isEmpty();
            if (isEmpty != debugInfo.isEmpty()) {
                return false;
            }
            if (isEmpty) {
                return true;
            }
            if (this.lineStart.get() == debugInfo.lineStart.get() && ObjectsUtil.equals(this.debugParametersArray, debugInfo.debugParametersArray) && ObjectsUtil.equals(this.debugSequence, debugInfo.debugSequence)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        if (isEmpty()) {
            return 1;
        }
        int i = this.lineStart.get() + 31;
        BlockList<DebugParameterBlock> blockList = this.debugParametersArray;
        int i2 = i * 31;
        if (blockList != null) {
            i2 += blockList.hashCode();
        }
        return (i2 * 31) + this.debugSequence.hashCode();
    }

    public String toString() {
        return "DebugInfo{lineStart=" + this.lineStart.get() + ", parameterCount=" + this.debugParameterCount.get() + ", sequence=(" + this.debugSequence + ")}";
    }
}
