package com.reandroid.dex.ins;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockCounter;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.Sle128Item;
import com.reandroid.dex.common.IdUsageIterator;
import com.reandroid.dex.data.FixedDexContainerWithTool;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.smali.model.SmaliCodeCatch;
import com.reandroid.dex.smali.model.SmaliCodeCatchAll;
import com.reandroid.dex.smali.model.SmaliCodeTryItem;
import com.reandroid.dex.smali.model.SmaliSet;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.ExpandIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class TryItem extends FixedDexContainerWithTool implements Iterable<InstructionLabel>, IdUsageIterator {
    private CatchAllHandler catchAllHandler;
    private final BlockList<CatchTypedHandler> catchTypedHandlerList;
    private final HandlerOffsetArray handlerOffsetArray;
    final Sle128Item handlersCount;
    private HandlerOffset mHandlerOffset;

    public boolean flatten() {
        return false;
    }

    TryItem getTryItem() {
        return this;
    }

    public boolean isCompact() {
        return false;
    }

    public TryItem(HandlerOffsetArray handlerOffsetArray) {
        super(3);
        this.handlerOffsetArray = handlerOffsetArray;
        Sle128Item sle128Item = new Sle128Item();
        this.handlersCount = sle128Item;
        BlockList<CatchTypedHandler> blockList = new BlockList<>();
        this.catchTypedHandlerList = blockList;
        addChild(0, sle128Item);
        addChild(1, blockList);
    }

    private TryItem() {
        super(0);
        this.handlerOffsetArray = null;
        this.handlersCount = null;
        this.catchTypedHandlerList = null;
    }

    InstructionList getInstructionList() {
        return getTryBlock().getInstructionList();
    }

    TryBlock getTryBlock() {
        return (TryBlock) getParent(TryBlock.class);
    }

    TryItem newCompact() {
        return new Compact(this);
    }

    public boolean compactWith(TryItem tryItem) {
        if (!isSimilarTo(tryItem)) {
            return false;
        }
        int index = tryItem.getIndex();
        TryBlock tryBlock = getTryBlock();
        TryItem createNextCopy = tryBlock.createNextCopy(this);
        createNextCopy.merge(tryItem);
        tryBlock.remove(tryItem);
        tryBlock.moveTo(createNextCopy, index);
        return true;
    }

    private boolean isSimilarTo(TryItem tryItem) {
        int catchTypedHandlersCount;
        if (tryItem == this || isCompact() || tryItem.isCompact() || getParent() != tryItem.getParent() || !ExceptionHandler.areSimilar(getCatchAllHandler(), tryItem.getCatchAllHandler()) || (catchTypedHandlersCount = getCatchTypedHandlersCount()) != tryItem.getCatchTypedHandlersCount()) {
            return false;
        }
        for (int i = 0; i < catchTypedHandlersCount; i++) {
            if (!ExceptionHandler.areSimilar(getCatchTypedHandler(i), tryItem.getCatchTypedHandler(i))) {
                return false;
            }
        }
        return true;
    }

    public boolean splitHandlers() {
        if (!hasMultipleHandlers()) {
            return false;
        }
        int index = getIndex() + 1;
        int catchTypedHandlersCount = getCatchTypedHandlersCount();
        for (int i = 1; i < catchTypedHandlersCount; i++) {
            index = transferHandlerToNewTryItem(getCatchTypedHandler(1), index);
        }
        transferHandlerToNewTryItem(getCatchAllHandler(), index);
        refresh();
        return true;
    }

    private int transferHandlerToNewTryItem(ExceptionHandler exceptionHandler, int i) {
        if (exceptionHandler == null) {
            return i;
        }
        TryBlock tryBlock = getTryBlock();
        TryItem createNext = tryBlock.createNext();
        createNext.mergeOffset(this);
        createNext.mergeHandler(exceptionHandler);
        remove(exceptionHandler);
        tryBlock.moveTo(createNext, i);
        createNext.refresh();
        return i + 1;
    }

    public boolean combineWith(TryItem tryItem) {
        if (!equalsOffsetAndCodeUnit(tryItem)) {
            return false;
        }
        Iterator<ExceptionHandler> exceptionHandlers = tryItem.getExceptionHandlers();
        while (exceptionHandlers.hasNext()) {
            mergeHandler(exceptionHandlers.next());
        }
        return true;
    }

    private boolean equalsOffsetAndCodeUnit(TryItem tryItem) {
        if (tryItem == this || isCompact() || tryItem.isCompact() || getParent() != tryItem.getParent()) {
            return false;
        }
        HandlerOffset handlerOffset = getHandlerOffset();
        HandlerOffset handlerOffset2 = tryItem.getHandlerOffset();
        return handlerOffset.getStartAddress() == handlerOffset2.getStartAddress() && handlerOffset.getCatchCodeUnit() == handlerOffset2.getCatchCodeUnit();
    }

    HandlerOffset getHandlerOffset() {
        HandlerOffset handlerOffset = this.mHandlerOffset;
        if (handlerOffset != null) {
            return handlerOffset;
        }
        HandlerOffset orCreate = getHandlerOffsetArray().getOrCreate(getIndex());
        this.mHandlerOffset = orCreate;
        orCreate.setTryItem(this);
        return orCreate;
    }

    HandlerOffsetArray getHandlerOffsetArray() {
        return this.handlerOffsetArray;
    }

    BlockList<CatchTypedHandler> getCatchTypedHandlerBlockList() {
        return this.catchTypedHandlerList;
    }

    Iterator<CatchTypedHandler> getCatchTypedHandlers() {
        return this.catchTypedHandlerList.iterator();
    }

    void updateCount() {
        Sle128Item sle128Item = this.handlersCount;
        if (sle128Item == null) {
            return;
        }
        int size = this.catchTypedHandlerList.size();
        if (hasCatchAllHandler()) {
            size = -size;
        }
        sle128Item.set(size);
    }

    @Override // java.lang.Iterable
    public Iterator<InstructionLabel> iterator() {
        return new ExpandIterator(getExceptionHandlers());
    }

    public boolean isEmpty() {
        return getCatchAllHandler() == null && getCatchTypedHandlersCount() == 0;
    }

    public int getCatchTypedHandlersCount() {
        return getCatchTypedHandlerBlockList().size();
    }

    public CatchTypedHandler getCatchTypedHandler(int i) {
        return getCatchTypedHandlerBlockList().get(i);
    }

    public boolean traps(TypeKey typeKey) {
        return getExceptionHandler(typeKey) != null;
    }

    public boolean traps(TypeKey typeKey, int i) {
        return getExceptionHandler(typeKey, i) != null;
    }

    public boolean hasExceptionHandlersForAddress(int i) {
        return getExceptionHandlersForAddress(i).hasNext();
    }

    public Iterator<ExceptionHandler> getExceptionHandlersForAddress(final int i) {
        return FilterIterator.m191of(getExceptionHandlers(), new Predicate() { // from class: com.reandroid.dex.ins.TryItem$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean isAddressBounded;
                isAddressBounded = ((ExceptionHandler) obj).isAddressBounded(i);
                return isAddressBounded;
            }
        });
    }

    public Iterator<ExceptionHandler> getExceptionHandlersForCatchAddress(final int i) {
        return FilterIterator.m191of(getExceptionHandlers(), new Predicate() { // from class: com.reandroid.dex.ins.TryItem$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return TryItem.lambda$getExceptionHandlersForCatchAddress$1(i, (ExceptionHandler) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getExceptionHandlersForCatchAddress$1(int i, ExceptionHandler exceptionHandler) {
        return exceptionHandler.getCatchAddress() == i;
    }

    public Iterator<ExceptionHandler> getExceptionHandlers() {
        Iterator m187of = EmptyIterator.m187of();
        CatchAllHandler catchAllHandler = getCatchAllHandler();
        if (catchAllHandler != null) {
            m187of = SingleIterator.m208of(catchAllHandler);
        }
        return new CombiningIterator(getCatchTypedHandlers(), m187of);
    }

    public ExceptionHandler getExceptionHandler(TypeKey typeKey) {
        Iterator<ExceptionHandler> exceptionHandlers = getExceptionHandlers();
        while (exceptionHandlers.hasNext()) {
            ExceptionHandler next = exceptionHandlers.next();
            if (next.traps(typeKey)) {
                return next;
            }
        }
        return null;
    }

    public ExceptionHandler getExceptionHandler(TypeKey typeKey, int i) {
        Iterator<ExceptionHandler> exceptionHandlers = getExceptionHandlers();
        while (exceptionHandlers.hasNext()) {
            ExceptionHandler next = exceptionHandlers.next();
            if (next.traps(typeKey) && next.isAddressBounded(i)) {
                return next;
            }
        }
        return null;
    }

    public int getStartAddress() {
        return getHandlerOffset().getStartAddress();
    }

    public void setStartAddress(int i) {
        getHandlerOffset().setStartAddress(i);
    }

    public int getCatchCodeUnit() {
        return getHandlerOffset().getCatchCodeUnit();
    }

    public void setCatchCodeUnit(int i) {
        getHandlerOffset().setCatchCodeUnit(i);
    }

    public boolean hasMultipleHandlers() {
        int catchTypedHandlersCount = getCatchTypedHandlersCount();
        return catchTypedHandlersCount == 1 ? getCatchAllHandler() != null : catchTypedHandlersCount != 0;
    }

    public boolean hasCatchAllHandler() {
        return getCatchAllHandler() != null;
    }

    public CatchAllHandler getCatchAllHandler() {
        return this.catchAllHandler;
    }

    public CatchAllHandler getOrCreateCatchAll() {
        CatchAllHandler catchAllHandler = getCatchAllHandler();
        if (catchAllHandler != null) {
            return catchAllHandler;
        }
        initCatchAllHandler();
        return getCatchAllHandler();
    }

    private CatchAllHandler initCatchAllHandler() {
        CatchAllHandler catchAllHandler = getCatchAllHandler();
        if (catchAllHandler != null) {
            return catchAllHandler;
        }
        CatchAllHandler catchAllHandler2 = new CatchAllHandler();
        addChild(2, catchAllHandler2);
        this.catchAllHandler = catchAllHandler2;
        return catchAllHandler2;
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        updateCount();
    }

    @Override // com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        boolean z;
        int position = blockReader.getPosition();
        blockReader.seek(getHandlerOffsetArray().getItemsStart() + getHandlerOffset().getOffset());
        this.handlersCount.readBytes(blockReader);
        int i = this.handlersCount.get();
        if (i <= 0) {
            i = -i;
            z = true;
        } else {
            z = false;
        }
        BlockList<CatchTypedHandler> catchTypedHandlerBlockList = getCatchTypedHandlerBlockList();
        catchTypedHandlerBlockList.ensureCapacity(i);
        for (int i2 = 0; i2 < i; i2++) {
            CatchTypedHandler catchTypedHandler = new CatchTypedHandler();
            catchTypedHandlerBlockList.add(catchTypedHandler);
            catchTypedHandler.readBytes(blockReader);
        }
        if (z) {
            initCatchAllHandler().readBytes(blockReader);
        }
        if (position > blockReader.getPosition()) {
            blockReader.seek(position);
        }
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onCountUpTo(BlockCounter blockCounter) {
        if (blockCounter.FOUND) {
            return;
        }
        Block block = blockCounter.END;
        if ((block instanceof Compact) && ((Compact) block).getTryItem() == this) {
            blockCounter.FOUND = true;
        } else {
            super.onCountUpTo(blockCounter);
        }
    }

    public void removeSelf() {
        TryBlock tryBlock = getTryBlock();
        if (tryBlock != null) {
            tryBlock.remove(this);
        }
    }

    public boolean isRemoved() {
        TryBlock tryBlock;
        return getParent() == null || (tryBlock = getTryBlock()) == null || tryBlock.getParent() == null;
    }

    public void remove(ExceptionHandler exceptionHandler) {
        BlockList<CatchTypedHandler> blockList;
        if (exceptionHandler != null) {
            if (exceptionHandler == this.catchAllHandler) {
                exceptionHandler.onRemove();
                this.catchAllHandler = null;
            } else if ((exceptionHandler instanceof CatchTypedHandler) && (blockList = this.catchTypedHandlerList) != null && blockList.contains(exceptionHandler)) {
                this.catchTypedHandlerList.remove((BlockList<CatchTypedHandler>) exceptionHandler);
                exceptionHandler.onRemove();
            }
        }
    }

    public void onRemove() {
        HandlerOffset handlerOffset = this.mHandlerOffset;
        BlockList<CatchTypedHandler> blockList = this.catchTypedHandlerList;
        if (blockList != null) {
            int size = blockList.size();
            for (int i = 0; i < size; i++) {
                CatchTypedHandler catchTypedHandler = blockList.get(i);
                catchTypedHandler.onRemove();
                catchTypedHandler.setParent(null);
            }
            blockList.destroy();
        }
        remove(this.catchAllHandler);
        if (handlerOffset != null) {
            this.mHandlerOffset = null;
            handlerOffset.removeSelf();
        }
        setParent(null);
    }

    public void merge(TryItem tryItem) {
        mergeOffset(tryItem);
        mergeHandlers(tryItem);
    }

    public CatchTypedHandler createNext() {
        BlockList<CatchTypedHandler> catchTypedHandlerBlockList = getCatchTypedHandlerBlockList();
        CatchTypedHandler catchTypedHandler = new CatchTypedHandler();
        catchTypedHandlerBlockList.add(catchTypedHandler);
        updateCount();
        return catchTypedHandler;
    }

    void mergeHandlers(TryItem tryItem) {
        BlockList<CatchTypedHandler> catchTypedHandlerBlockList = tryItem.getCatchTypedHandlerBlockList();
        int size = catchTypedHandlerBlockList.size();
        BlockList<CatchTypedHandler> catchTypedHandlerBlockList2 = getCatchTypedHandlerBlockList();
        catchTypedHandlerBlockList2.ensureCapacity(size);
        for (int i = 0; i < size; i++) {
            CatchTypedHandler catchTypedHandler = catchTypedHandlerBlockList.get(i);
            CatchTypedHandler catchTypedHandler2 = new CatchTypedHandler();
            catchTypedHandlerBlockList2.add(catchTypedHandler2);
            catchTypedHandler2.merge(catchTypedHandler);
        }
        if (tryItem.hasCatchAllHandler()) {
            initCatchAllHandler().merge(tryItem.getCatchAllHandler());
        }
        updateCount();
    }

    void mergeHandler(ExceptionHandler exceptionHandler) {
        ExceptionHandler orCreateCatchAll;
        if (exceptionHandler instanceof CatchTypedHandler) {
            orCreateCatchAll = createNext();
        } else {
            orCreateCatchAll = getOrCreateCatchAll();
        }
        orCreateCatchAll.merge(exceptionHandler);
    }

    void mergeOffset(TryItem tryItem) {
        HandlerOffset handlerOffset = tryItem.getHandlerOffset();
        HandlerOffset handlerOffset2 = getHandlerOffset();
        handlerOffset2.setCatchCodeUnit(handlerOffset.getCatchCodeUnit());
        handlerOffset2.setStartAddress(handlerOffset.getStartAddress());
    }

    public void fromSmali(SmaliCodeTryItem smaliCodeTryItem) {
        setStartAddress(smaliCodeTryItem.getStartAddress());
        SmaliSet<SmaliCodeCatch> catchSet = smaliCodeTryItem.getCatchSet();
        BlockList<CatchTypedHandler> catchTypedHandlerBlockList = getCatchTypedHandlerBlockList();
        int size = catchSet.size();
        for (int i = 0; i < size; i++) {
            SmaliCodeCatch smaliCodeCatch = catchSet.get(i);
            CatchTypedHandler catchTypedHandler = new CatchTypedHandler();
            catchTypedHandlerBlockList.add(catchTypedHandler);
            catchTypedHandler.fromSmali(smaliCodeCatch);
        }
        SmaliCodeCatchAll catchAll = smaliCodeTryItem.getCatchAll();
        if (catchAll != null) {
            initCatchAllHandler().fromSmali(catchAll);
        }
        updateCount();
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public boolean uses(Key key) {
        Iterator<CatchTypedHandler> catchTypedHandlers = getCatchTypedHandlers();
        while (catchTypedHandlers.hasNext()) {
            TypeKey key2 = catchTypedHandlers.next().getKey();
            if (key2 != null && key2.uses(key)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return ComputeIterator.m186of(getCatchTypedHandlers(), new Function() { // from class: com.reandroid.dex.ins.TryItem$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((CatchTypedHandler) obj).getTypeId();
            }
        });
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            TryItem tryItem = (TryItem) obj;
            if (ObjectsUtil.equals(getCatchTypedHandlerBlockList(), tryItem.getCatchTypedHandlerBlockList()) && ObjectsUtil.equals(getCatchAllHandler(), tryItem.getCatchAllHandler())) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ObjectsUtil.hash(getCatchTypedHandlerBlockList(), getCatchAllHandler());
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        Iterator<ExceptionHandler> exceptionHandlers = getExceptionHandlers();
        while (exceptionHandlers.hasNext()) {
            if (sb.length() != 0) {
                sb.append('\n');
            }
            sb.append(exceptionHandlers.next());
        }
        return sb.toString();
    }

    static class Compact extends TryItem {
        private final TryItem tryItem;

        @Override // com.reandroid.dex.ins.TryItem
        public boolean compactWith(TryItem tryItem) {
            return false;
        }

        @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
        public int countBytes() {
            return 0;
        }

        @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
        public byte[] getBytes() {
            return null;
        }

        @Override // com.reandroid.dex.ins.TryItem
        public boolean isCompact() {
            return true;
        }

        @Override // com.reandroid.dex.ins.TryItem
        void mergeHandler(ExceptionHandler exceptionHandler) {
        }

        @Override // com.reandroid.dex.ins.TryItem
        void mergeHandlers(TryItem tryItem) {
        }

        @Override // com.reandroid.arsc.base.BlockContainer
        protected void onPreRefresh() {
        }

        @Override // com.reandroid.dex.ins.TryItem, com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
        public void onReadBytes(BlockReader blockReader) throws IOException {
        }

        @Override // com.reandroid.dex.ins.TryItem, com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
        protected void onRefreshed() {
        }

        @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
        public int onWriteBytes(OutputStream outputStream) throws IOException {
            return 0;
        }

        @Override // com.reandroid.dex.ins.TryItem
        void updateCount() {
        }

        public Compact(TryItem tryItem) {
            super();
            this.tryItem = tryItem;
        }

        @Override // com.reandroid.dex.ins.TryItem
        TryBlock getTryBlock() {
            return this.tryItem.getTryBlock();
        }

        @Override // com.reandroid.dex.ins.TryItem
        TryItem newCompact() {
            return this.tryItem.newCompact();
        }

        @Override // com.reandroid.dex.ins.TryItem
        public boolean flatten() {
            TryBlock tryBlock = getTryBlock();
            if (tryBlock == null) {
                return false;
            }
            int index = getIndex();
            TryItem createNext = tryBlock.createNext();
            createNext.merge(this);
            tryBlock.remove(this);
            tryBlock.moveTo(createNext, index);
            createNext.refresh();
            return true;
        }

        @Override // com.reandroid.dex.ins.TryItem
        HandlerOffsetArray getHandlerOffsetArray() {
            return this.tryItem.getHandlerOffsetArray();
        }

        @Override // com.reandroid.dex.ins.TryItem
        Iterator<CatchTypedHandler> getCatchTypedHandlers() {
            return ComputeIterator.m186of(getCatchTypedHandlerBlockList().iterator(), new Function() { // from class: com.reandroid.dex.ins.TryItem$Compact$$ExternalSyntheticLambda0
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    CatchTypedHandler newCompact;
                    newCompact = ((CatchTypedHandler) obj).newCompact(TryItem.this);
                    return newCompact;
                }
            });
        }

        @Override // com.reandroid.dex.ins.TryItem
        public CatchTypedHandler getCatchTypedHandler(int i) {
            return super.getCatchTypedHandler(i).newCompact(this);
        }

        @Override // com.reandroid.dex.ins.TryItem
        BlockList<CatchTypedHandler> getCatchTypedHandlerBlockList() {
            return this.tryItem.getCatchTypedHandlerBlockList();
        }

        @Override // com.reandroid.dex.ins.TryItem
        TryItem getTryItem() {
            return this.tryItem.getTryItem();
        }

        @Override // com.reandroid.dex.ins.TryItem
        public CatchAllHandler getCatchAllHandler() {
            CatchAllHandler catchAllHandler = this.tryItem.getCatchAllHandler();
            return catchAllHandler != null ? catchAllHandler.newCompact(this) : catchAllHandler;
        }

        @Override // com.reandroid.dex.ins.TryItem
        public CatchAllHandler getOrCreateCatchAll() {
            this.tryItem.getOrCreateCatchAll();
            return getCatchAllHandler();
        }

        @Override // com.reandroid.dex.ins.TryItem
        public int hashCode() {
            return ObjectsUtil.hash(getClass(), Integer.valueOf(super.hashCode()));
        }

        @Override // com.reandroid.dex.ins.TryItem
        public String toString() {
            if (getParent() == null) {
                return "NULL";
            }
            return super.toString();
        }
    }
}
