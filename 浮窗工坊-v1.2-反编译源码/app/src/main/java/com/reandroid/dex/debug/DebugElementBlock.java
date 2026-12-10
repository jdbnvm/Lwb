package com.reandroid.dex.debug;

import com.reandroid.arsc.item.ByteItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.DexException;
import com.reandroid.dex.data.FixedDexContainerWithTool;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDebugElement;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class DebugElementBlock extends FixedDexContainerWithTool implements DebugElement {
    private int address;
    private final ByteItem elementType;
    private int lineNumber;
    private Instruction targetIns;

    int compareDetailElement(DebugElementBlock debugElementBlock) {
        return 0;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public boolean equalsLabel(Object obj) {
        return obj == this;
    }

    int getAddressDiff() {
        return 0;
    }

    public abstract DebugElementType<?> getElementType();

    int getLineDiff() {
        return 0;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int getOwnerAddress() {
        return -1;
    }

    void setLineDiff(int i) {
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void updateTarget() {
    }

    DebugElementBlock(int i, int i2) {
        super(i + 1);
        ByteItem byteItem = new ByteItem();
        this.elementType = byteItem;
        byteItem.set((byte) i2);
        addChild(0, byteItem);
    }

    DebugElementBlock(int i, DebugElementType<?> debugElementType) {
        this(i, debugElementType.getFlag());
    }

    DebugElementBlock(DebugElementType<?> debugElementType) {
        this(0, debugElementType.getFlag());
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public Instruction getTargetInstruction() {
        return this.targetIns;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetInstruction(Instruction instruction) {
        if (instruction != this.targetIns) {
            this.targetIns = instruction;
            if (instruction != null) {
                instruction.addReferencingLabel(this);
            }
        }
    }

    public void removeSelf() {
        DebugSequence debugSequence = getDebugSequence();
        if (debugSequence != null) {
            debugSequence.remove(this);
        }
    }

    public boolean isValid() {
        return !isRemoved();
    }

    public boolean isVisible() {
        return isValid();
    }

    void setAddressDiff(int i) {
        DebugAdvancePc orCreateDebugAdvancePc;
        if (i == 0 || (orCreateDebugAdvancePc = getOrCreateDebugAdvancePc()) == null) {
            return;
        }
        orCreateDebugAdvancePc.setAddressDiff(i);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public boolean isRemoved() {
        return getDebugSequence() == null;
    }

    DebugSequence getDebugSequence() {
        DebugSequence debugSequence = (DebugSequence) getParent(DebugSequence.class);
        if (debugSequence == null || !debugSequence.isRemoved()) {
            return debugSequence;
        }
        return null;
    }

    @Override // com.reandroid.dex.debug.DebugElement, com.reandroid.dex.program.InstructionLabel
    public int getTargetAddress() {
        return this.address;
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public void setTargetAddress(int i) {
        while (this.updateTargetAddress(i) && (this = this.getNext()) != null) {
            i += this.getAddressDiff();
        }
    }

    private boolean updateTargetAddress(int i) {
        int i2 = 0;
        if (i == getTargetAddress()) {
            return false;
        }
        DebugElementBlock previous = getPrevious();
        if (previous == null) {
            i2 = i;
        } else {
            int targetAddress = i - previous.getTargetAddress();
            if (targetAddress >= 0) {
                i2 = targetAddress;
            }
        }
        setAddressDiff(i2);
        this.address = i;
        return true;
    }

    private DebugElementBlock getPrevious() {
        DebugSequence debugSequence;
        int index = getIndex();
        if (index > 0 && (debugSequence = getDebugSequence()) != null) {
            return debugSequence.get(index - 1);
        }
        return null;
    }

    private DebugElementBlock getNext() {
        DebugSequence debugSequence;
        int index = getIndex();
        if (index >= 0 && (debugSequence = getDebugSequence()) != null) {
            return debugSequence.get(index + 1);
        }
        return null;
    }

    private DebugAdvancePc getOrCreateDebugAdvancePc() {
        DebugSequence debugSequence;
        DebugAdvancePc debugAdvancePc = getDebugAdvancePc();
        return (debugAdvancePc != null || (debugSequence = getDebugSequence()) == null) ? debugAdvancePc : (DebugAdvancePc) debugSequence.createAtPosition(DebugElementType.ADVANCE_PC, getIndex());
    }

    private DebugAdvancePc getDebugAdvancePc() {
        DebugSequence debugSequence = getDebugSequence();
        if (debugSequence == null) {
            return null;
        }
        DebugElementBlock debugElementBlock = debugSequence.get(getIndex() - 1);
        if (debugElementBlock instanceof DebugAdvanceLine) {
            debugElementBlock = debugSequence.get(debugElementBlock.getIndex() - 1);
        }
        if (debugElementBlock instanceof DebugAdvancePc) {
            return (DebugAdvancePc) debugElementBlock;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int getLineNumber() {
        return this.lineNumber;
    }

    void setLineNumber(int i) {
        this.lineNumber = i;
    }

    int getFlag() {
        int i = this.elementType.get();
        if (i > 10) {
            return 10;
        }
        return i;
    }

    int getFlagOffset() {
        int i = this.elementType.get();
        if (i < 10) {
            return 0;
        }
        return i - 10;
    }

    void setFlagOffset(int i) {
        int flag = getFlag();
        if (flag < 10) {
            if (i != 0) {
                throw new IllegalArgumentException("Can not set offset for: " + getElementType());
            }
        } else {
            if (i < 0 || i > 245) {
                throw new DexException("Value out of range should be [0 - 245]: " + i + ", prev = " + getFlagOffset());
            }
            this.elementType.set((byte) (flag + i));
        }
    }

    public SmaliDirective getSmaliDirective() {
        return getElementType().getSmaliDirective();
    }

    void cacheValues(DebugSequence debugSequence, DebugElementBlock debugElementBlock) {
        int i;
        int i2;
        if (debugElementBlock == null) {
            i2 = debugSequence.getLineStart();
            i = 0;
        } else {
            int targetAddress = debugElementBlock.getTargetAddress();
            int lineNumber = debugElementBlock.getLineNumber();
            i = targetAddress;
            i2 = lineNumber;
        }
        int addressDiff = i + getAddressDiff();
        int lineDiff = i2 + getLineDiff();
        this.address = addressDiff;
        this.lineNumber = lineDiff;
    }

    void updateValues(DebugSequence debugSequence, DebugElementBlock debugElementBlock) {
        int lineStart;
        int i;
        if (debugElementBlock != this) {
            if (debugElementBlock != null) {
                if (debugElementBlock.getParent() == null) {
                    return;
                }
                i = debugElementBlock.getTargetAddress();
                lineStart = debugElementBlock.getLineNumber();
            } else {
                lineStart = debugSequence.getLineStart();
                i = 0;
            }
            int targetAddress = getTargetAddress() - i;
            int lineNumber = getLineNumber() - lineStart;
            setAddressDiff(targetAddress);
            setLineDiff(lineNumber);
        }
    }

    void onPreRemove(DebugSequence debugSequence) {
        transferLineOffset(debugSequence);
    }

    private void transferLineOffset(DebugSequence debugSequence) {
        DebugElementBlock debugElementBlock;
        int lineDiff;
        int lineDiff2 = getLineDiff();
        if (lineDiff2 != 0) {
            DebugElementBlock debugElementBlock2 = debugSequence.get(getIndex() - 1);
            if (debugElementBlock2 == null) {
                debugSequence.setLineStart(debugSequence.getLineStart() + lineDiff2);
                return;
            }
            int lineDiff3 = 245 - debugElementBlock2.getLineDiff();
            if (lineDiff3 > 0) {
                if (lineDiff2 > lineDiff3) {
                    debugElementBlock2.setLineDiff(debugElementBlock2.getLineDiff() + lineDiff3);
                    lineDiff2 -= lineDiff3;
                } else {
                    debugElementBlock2.setLineDiff(debugElementBlock2.getLineDiff() + lineDiff2);
                    lineDiff2 = 0;
                }
            }
            if (lineDiff2 == 0 || (debugElementBlock = debugSequence.get(getIndex() + 1)) == null || (lineDiff = 245 - debugElementBlock.getLineDiff()) <= 0) {
                return;
            }
            if (lineDiff2 > lineDiff) {
                debugElementBlock.setLineDiff(debugElementBlock2.getLineDiff() + lineDiff);
            } else {
                debugElementBlock.setLineDiff(debugElementBlock2.getLineDiff() + lineDiff2);
            }
        }
    }

    @Override // com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.nonCheckRead(blockReader);
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.DEBUG;
    }

    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        if (isValid()) {
            getSmaliDirective().append(smaliWriter);
        }
    }

    @Override // com.reandroid.dex.program.InstructionLabel
    public int compareLabel(InstructionLabel instructionLabel) {
        if (instructionLabel == this) {
            return 0;
        }
        if (!(instructionLabel instanceof DebugElementBlock)) {
            return InstructionLabel.compareLabels(this, instructionLabel);
        }
        return CompareUtil.compare(getIndex(), ((DebugElementBlock) instructionLabel).getIndex());
    }

    public Iterator<IdItem> usedIds() {
        return EmptyIterator.m187of();
    }

    public void merge(DebugElementBlock debugElementBlock) {
        this.elementType.set(debugElementBlock.elementType.getByte());
    }

    public void fromSmali(Smali smali) {
        setTargetAddress(((SmaliDebugElement) smali).getTargetAddress());
    }

    public int compareElement(DebugElementBlock debugElementBlock) {
        int compare = CompareUtil.compare(getFlag(), debugElementBlock.getFlag());
        if (compare != 0) {
            return compare;
        }
        int compare2 = CompareUtil.compare(getTargetAddress(), debugElementBlock.getTargetAddress());
        return compare2 != 0 ? compare2 : compareDetailElement(debugElementBlock);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && this.elementType.getByte() == ((DebugElementBlock) obj).elementType.getByte();
    }

    public int hashCode() {
        return this.elementType.getByte();
    }

    public String toString() {
        return "Type = " + getElementType();
    }
}
