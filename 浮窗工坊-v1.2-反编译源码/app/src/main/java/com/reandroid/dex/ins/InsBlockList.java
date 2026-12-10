package com.reandroid.dex.ins;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.item.AlignItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.debug.DebugElementBlock;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.InstructionLabelSet;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class InsBlockList extends BlockList<Ins> {
    private final AlignItem blockAlign;
    private final IntegerReference codeUnitsReference;
    private final Iterable<? extends InstructionLabel> externalLabels;
    private boolean mLinked;
    private boolean mLocked;
    private Object mLockedBy;
    private NullInstruction mNullInstruction;
    private boolean mSecondUpdateRequired;
    private final IntegerReference outSizReference;

    public InsBlockList(AlignItem alignItem, IntegerReference integerReference, IntegerReference integerReference2, Iterable<? extends InstructionLabel> iterable) {
        this.blockAlign = alignItem;
        this.codeUnitsReference = integerReference;
        this.outSizReference = integerReference2;
        this.externalLabels = iterable;
    }

    public Ins getPrevious(Ins ins) {
        return get(indexOf(ins) - 1);
    }

    public Ins getNext(Ins ins) {
        int indexOf = indexOf(ins);
        if (indexOf >= 0) {
            return get(indexOf + 1);
        }
        return null;
    }

    public Ins getAtAddress(int i) {
        int size = size();
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            Ins ins = get(i3);
            if (i2 == i) {
                return ins;
            }
            i2 += ins.getCodeUnits();
        }
        if (i == i2) {
            return getOrCreateNullInstruction();
        }
        return null;
    }

    public int addressOf(Ins ins) {
        int size = size();
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i < size) {
                Ins ins2 = get(i);
                if (ins2 == ins) {
                    break;
                }
                i2 += ins2.getCodeUnits();
                i++;
            } else {
                if (ins == getNullInstruction()) {
                    break;
                }
                return -1;
            }
        }
        return i2;
    }

    private Ins[] buildAddressMap() {
        int size = size();
        updateCodeUnits();
        Ins[] insArr = new Ins[getCodeUnits()];
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            Ins ins = get(i2);
            insArr[i] = ins;
            i += ins.getCodeUnits();
        }
        return insArr;
    }

    public Iterator<InstructionLabel> getLabels() {
        return new IterableIterator<Ins, InstructionLabel>(iterator()) { // from class: com.reandroid.dex.ins.InsBlockList.1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<InstructionLabel> iterator(Ins ins) {
                Iterator<InstructionLabel> it = ins instanceof InstructionLabelSet ? (Iterator) ObjectsUtil.cast(((InstructionLabelSet) ins).getLabels()) : null;
                if (ins instanceof InstructionLabel) {
                    InstructionLabel instructionLabel = (InstructionLabel) ins;
                    if (it == null) {
                        it = SingleIterator.m208of(instructionLabel);
                    } else {
                        it = CombiningIterator.singleOne(instructionLabel, it);
                    }
                }
                return it == null ? EmptyIterator.m187of() : it;
            }
        };
    }

    public void onEditingInternal(InsBlockList insBlockList) {
        if (!isLinked() || insBlockList.isLinked()) {
            return;
        }
        insBlockList.linkLocked();
        insBlockList.mLocked = false;
        insBlockList.mLockedBy = null;
    }

    public boolean isLinked() {
        return this.mLinked;
    }

    public boolean isLocked() {
        return this.mLocked || this.mLockedBy != null;
    }

    public Object linkLocked() {
        return link(new Object());
    }

    public Object link(Object obj) {
        if (isLocked()) {
            return null;
        }
        if (this.mLinked) {
            if (obj == null) {
                return null;
            }
            unlink();
        }
        this.mLockedBy = obj;
        this.mLocked = true;
        linkTargetIns();
        linkExtraLines();
        this.mLinked = size() != 0;
        this.mLocked = false;
        return obj;
    }

    public void link() {
        if (this.mLinked || isLocked()) {
            return;
        }
        this.mLocked = true;
        linkTargetIns();
        linkExtraLines();
        this.mLinked = true;
        this.mLocked = false;
    }

    private void linkTargetIns() {
        this.mSecondUpdateRequired = false;
        int size = size();
        for (int i = 0; i < size; i++) {
            get(i).linkTargetInstruction();
        }
    }

    private void linkExtraLines() {
        Ins ins;
        Iterator<? extends InstructionLabel> it = this.externalLabels.iterator();
        if (it.hasNext()) {
            Ins[] buildAddressMap = buildAddressMap();
            int length = buildAddressMap.length;
            while (it.hasNext()) {
                InstructionLabel next = it.next();
                if (!next.isRemoved() && next.getTargetInstruction() == null) {
                    int targetAddress = next.getTargetAddress();
                    if (!(next instanceof DebugElementBlock) || (targetAddress >= 0 && targetAddress < length && buildAddressMap[targetAddress] != null)) {
                        if (targetAddress == length) {
                            ins = getOrCreateNullInstruction();
                        } else {
                            ins = buildAddressMap[targetAddress];
                        }
                        if (ins == null) {
                            throw new NullPointerException("Invalid address " + targetAddress + ": " + next);
                        }
                        next.setTargetInstruction(ins);
                    }
                }
            }
        }
    }

    public void unlinkLocked(Object obj) {
        unlink(obj, true);
    }

    public void unlink(Object obj) {
        unlink(obj, false);
    }

    public void unlink(Object obj, boolean z) {
        if (z) {
            this.mSecondUpdateRequired = true;
        }
        if (this.mLocked || obj == null || obj != this.mLockedBy) {
            return;
        }
        this.mLocked = true;
        if (!this.mLinked) {
            if (!z) {
                this.mLocked = false;
                this.mLockedBy = null;
                return;
            } else {
                linkTargetIns();
                linkExtraLines();
            }
        }
        if (z || this.mSecondUpdateRequired) {
            update();
        }
        unlinkTargets();
        this.mLocked = false;
        this.mLockedBy = null;
    }

    public void unlink() {
        if (!this.mLinked || isLocked()) {
            this.mSecondUpdateRequired = true;
            return;
        }
        this.mLocked = true;
        update();
        unlinkTargets();
        updateCodeUnits();
        this.mLocked = false;
    }

    private void unlinkTargets() {
        int size = size();
        for (int i = 0; i < size; i++) {
            get(i).detachTargetInstructions();
        }
        removeNullInstruction();
        Iterator<? extends InstructionLabel> it = this.externalLabels.iterator();
        while (it.hasNext()) {
            it.next().setTargetInstruction(null);
        }
        this.mLinked = false;
    }

    private void update() {
        this.mSecondUpdateRequired = false;
        updateInsTarget();
        updateExtraLines();
        if (this.mSecondUpdateRequired) {
            updateInsTarget();
            updateExtraLines();
            this.mSecondUpdateRequired = false;
        }
    }

    private void updateInsTarget() {
        int size = size();
        for (int i = 0; i < size; i++) {
            get(i).updateTargetAddress();
        }
    }

    private void updateExtraLines() {
        Iterator<? extends InstructionLabel> it = this.externalLabels.iterator();
        while (it.hasNext()) {
            it.next().updateTarget();
        }
    }

    private String getCurrentMethodForDebug() {
        MethodDef methodDef;
        InstructionList instructionList = (InstructionList) getParentInstance(InstructionList.class);
        if (instructionList == null || (methodDef = instructionList.getCodeItem().getMethodDef()) == null) {
            return null;
        }
        return methodDef.getKey().toString();
    }

    public NullInstruction getNullInstruction() {
        NullInstruction nullInstruction = this.mNullInstruction;
        if (nullInstruction != null) {
            nullInstruction.setParent(this);
            nullInstruction.setIndex(getCount());
        }
        return nullInstruction;
    }

    public NullInstruction getOrCreateNullInstruction() {
        NullInstruction nullInstruction = this.mNullInstruction;
        if (nullInstruction == null) {
            nullInstruction = new NullInstruction();
            this.mNullInstruction = nullInstruction;
        }
        nullInstruction.setParent(this);
        nullInstruction.setIndex(getCount());
        return nullInstruction;
    }

    public void removeNullInstruction() {
        NullInstruction nullInstruction = this.mNullInstruction;
        if (nullInstruction != null) {
            this.mNullInstruction = null;
            nullInstruction.setParent(null);
            nullInstruction.setIndex(-1);
        }
    }

    public int getCodeUnits() {
        return this.codeUnitsReference.get();
    }

    public int getOutSize() {
        return this.outSizReference.get();
    }

    public void updateCodeUnits() {
        int size = size();
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            Ins ins = get(i3);
            i += ins.getCodeUnits();
            i2 = NumbersUtil.max(ins.getOutSize(), i2);
        }
        this.codeUnitsReference.set(i);
        this.outSizReference.set(i2);
        this.blockAlign.align(i << 1);
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        updateCodeUnits();
        this.mLocked = false;
        this.mSecondUpdateRequired = false;
        unlink();
        this.mLockedBy = null;
    }

    /* JADX WARN: Type inference failed for: r0v12, types: [com.reandroid.arsc.base.Block, com.reandroid.dex.ins.Ins] */
    @Override // com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        this.mLockedBy = new Object();
        int i = this.codeUnitsReference.get();
        int position = blockReader.getPosition() + (i << 1);
        int position2 = blockReader.getPosition();
        ensureCapacity((i + 1) / 2);
        while (blockReader.getPosition() < position) {
            ?? newInstance = Opcode.read(blockReader).newInstance();
            add(newInstance);
            newInstance.readBytes(blockReader);
        }
        trimToSize();
        if (position != blockReader.getPosition()) {
            blockReader.seek(position);
        }
        this.blockAlign.align(blockReader.getPosition() - position2);
        blockReader.offset(this.blockAlign.size());
        this.mLocked = false;
        this.mLinked = false;
        this.mLockedBy = null;
    }

    /* JADX WARN: Type inference failed for: r4v1, types: [com.reandroid.arsc.base.Block, com.reandroid.dex.ins.Ins] */
    public void merge(InsBlockList insBlockList) {
        if (insBlockList == this) {
            return;
        }
        this.mLockedBy = new Object();
        this.mLocked = true;
        clearChildes();
        int size = insBlockList.size();
        ensureCapacity(size);
        for (int i = 0; i < size; i++) {
            Ins ins = insBlockList.get(i);
            ?? newInstance = ins.getOpcode().newInstance();
            add(newInstance);
            newInstance.merge(ins);
        }
        this.mLocked = false;
        this.mLinked = false;
        this.mLockedBy = null;
        updateCodeUnits();
    }
}
