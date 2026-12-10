package com.reandroid.dex.model;

import com.reandroid.dex.base.DexException;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.ins.ExceptionHandler;
import com.reandroid.dex.ins.ExceptionLabel;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.ins.TryItem;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DexTry extends DexCode {
    private final int address;
    private final DexMethod dexMethod;
    private final TryItem tryItem;

    public DexTry(DexMethod dexMethod, TryItem tryItem, int i) {
        this.dexMethod = dexMethod;
        this.tryItem = tryItem;
        this.address = i;
    }

    public DexTry(DexMethod dexMethod, TryItem tryItem) {
        this(dexMethod, tryItem, -1);
    }

    public DexInstruction getFirst() {
        return (DexInstruction) CollectionUtil.getFirst(getInstructions());
    }

    public void setFirst(DexInstruction dexInstruction) {
        setStartAddress(dexInstruction.getAddress());
    }

    public DexInstruction getLast() {
        return (DexInstruction) CollectionUtil.getLast(getInstructions());
    }

    public void setLast(DexInstruction dexInstruction) {
        setEndAddress(dexInstruction.getAddress() + dexInstruction.getCodeUnits());
    }

    public Iterator<DexInstruction> getInstructions() {
        InstructionList instructionList = getDexMethod().getDefinition().getInstructionList();
        if (instructionList == null) {
            return EmptyIterator.m187of();
        }
        return DexInstruction.createAll(getDexMethod(), FilterIterator.m191of(instructionList.iterator(), new Predicate() { // from class: com.reandroid.dex.model.DexTry$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexTry.this.m7819lambda$getInstructions$0$comreandroiddexmodelDexTry((Ins) obj);
            }
        }));
    }

    /* renamed from: lambda$getInstructions$0$com-reandroid-dex-model-DexTry, reason: not valid java name */
    /* synthetic */ boolean m7819lambda$getInstructions$0$comreandroiddexmodelDexTry(Ins ins) {
        int address = ins.getAddress();
        return address >= getStartAddress() && address < getEndAddress();
    }

    public int getStartAddress() {
        return getTryItem().getStartAddress();
    }

    public void setStartAddress(int i) {
        getTryItem().setStartAddress(i);
    }

    public int getEndAddress() {
        TryItem tryItem = getTryItem();
        return tryItem.getStartAddress() + tryItem.getCatchCodeUnit();
    }

    public void setEndAddress(int i) {
        int startAddress = getTryItem().getStartAddress();
        if (i < startAddress) {
            throw new DexException("Invalid try end address " + i + "<" + startAddress);
        }
        getTryItem().setCatchCodeUnit(i - startAddress);
    }

    public DexCatch getCatchAll() {
        return create(getTryItem().getCatchAllHandler());
    }

    public DexCatch getOrCreateCatchAll() {
        boolean hasCatchAllHandler = getTryItem().hasCatchAllHandler();
        DexCatch create = create(getTryItem().getOrCreateCatchAll());
        if (!hasCatchAllHandler) {
            create.setCatchAddress(getEndAddress());
        }
        return create;
    }

    public DexCatch getCatch(TypeKey typeKey) {
        return create(getTryItem().getExceptionHandler(typeKey));
    }

    public int getCatchCount() {
        TryItem tryItem = getTryItem();
        boolean hasCatchAllHandler = tryItem.hasCatchAllHandler();
        return (hasCatchAllHandler ? 1 : 0) + tryItem.getCatchTypedHandlersCount();
    }

    public Iterator<DexCatch> getCatches() {
        return getCatches(this.address);
    }

    public Iterator<DexCatch> getCatches(int i) {
        return ComputeIterator.m186of(getTryItem().getExceptionHandlersForAddress(i), new DexTry$$ExternalSyntheticLambda1(this));
    }

    public Iterator<DexCatch> getCatchesAt(int i) {
        return ComputeIterator.m186of(getTryItem().getExceptionHandlersForCatchAddress(i), new DexTry$$ExternalSyntheticLambda1(this));
    }

    public boolean trapsCatchAll() {
        return traps(null, this.address);
    }

    public boolean trapsCatchAll(int i) {
        return traps(null, i);
    }

    public boolean traps(TypeKey typeKey) {
        return traps(typeKey, this.address);
    }

    public boolean traps(TypeKey typeKey, int i) {
        return getTryItem().traps(typeKey, i);
    }

    DexCatch create(ExceptionHandler exceptionHandler) {
        if (exceptionHandler != null) {
            return new DexCatch(this, exceptionHandler);
        }
        return null;
    }

    @Override // com.reandroid.dex.model.Dex
    public void removeSelf() {
        getTryItem().removeSelf();
    }

    @Override // com.reandroid.dex.model.Dex
    public boolean isRemoved() {
        return getDexMethod().isRemoved() || getTryItem().isRemoved();
    }

    public TryItem getTryItem() {
        return this.tryItem;
    }

    @Override // com.reandroid.dex.model.Dex
    public boolean uses(Key key) {
        Iterator<DexCatch> catches = getCatches();
        while (catches.hasNext()) {
            if (catches.next().uses(key)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.model.DexCode
    public DexMethod getDexMethod() {
        return this.dexMethod;
    }

    @Override // com.reandroid.dex.model.Dex, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        TryItem tryItem = getTryItem();
        Iterator<ExceptionHandler> exceptionHandlers = tryItem.getExceptionHandlers();
        if (!exceptionHandlers.hasNext()) {
            smaliWriter.appendComment("Empty try-catch");
            smaliWriter.newLine();
            return;
        }
        ExceptionLabel exceptionLabel = null;
        ExceptionLabel exceptionLabel2 = null;
        while (exceptionHandlers.hasNext()) {
            ExceptionLabel startLabel = exceptionHandlers.next().getStartLabel();
            if (!startLabel.equalsLabel(exceptionLabel2)) {
                smaliWriter.newLine();
                startLabel.appendLabelName(smaliWriter);
                exceptionLabel2 = startLabel;
            }
        }
        smaliWriter.indentPlus();
        smaliWriter.appendAll(getInstructions(), true);
        smaliWriter.indentMinus();
        Iterator<ExceptionHandler> exceptionHandlers2 = tryItem.getExceptionHandlers();
        while (exceptionHandlers2.hasNext()) {
            ExceptionLabel endLabel = exceptionHandlers2.next().getEndLabel();
            if (!endLabel.equalsLabel(exceptionLabel)) {
                smaliWriter.newLine();
                endLabel.appendLabelName(smaliWriter);
                exceptionLabel = endLabel;
            }
        }
        Iterator<ExceptionHandler> exceptionHandlers3 = tryItem.getExceptionHandlers();
        while (exceptionHandlers3.hasNext()) {
            ExceptionLabel handlerLabel = exceptionHandlers3.next().getHandlerLabel();
            smaliWriter.newLine();
            handlerLabel.appendLabelName(smaliWriter);
        }
    }

    public static Iterator<DexTry> create(DexMethod dexMethod, Iterator<TryItem> it) {
        return create(dexMethod, -1, it);
    }

    public static Iterator<DexTry> create(final DexMethod dexMethod, final int i, Iterator<TryItem> it) {
        if (dexMethod == null) {
            return EmptyIterator.m187of();
        }
        return ComputeIterator.m186of(it, new Function() { // from class: com.reandroid.dex.model.DexTry$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                DexTry create;
                create = DexTry.create(DexMethod.this, (TryItem) obj, i);
                return create;
            }
        });
    }

    public static DexTry create(DexMethod dexMethod, TryItem tryItem) {
        return create(dexMethod, tryItem, -1);
    }

    public static DexTry create(DexMethod dexMethod, TryItem tryItem, int i) {
        if (dexMethod == null || tryItem == null) {
            return null;
        }
        return new DexTry(dexMethod, tryItem, i);
    }
}
