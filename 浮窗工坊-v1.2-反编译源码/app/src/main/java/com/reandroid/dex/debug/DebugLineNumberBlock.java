package com.reandroid.dex.debug;

import com.reandroid.dex.program.DebugLineNumber;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliLineNumber;
import com.reandroid.utils.CompareUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DebugLineNumberBlock extends DebugElementBlock implements DebugLineNumber {
    public DebugLineNumberBlock() {
        super(DebugElementType.LINE_NUMBER);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    int getAddressDiff() {
        return getFlagOffset() / 15;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    void setAddressDiff(int i) {
        int lineDiff = getLineDiff();
        int i2 = (i * 15) + lineDiff + 4;
        if (i2 > 245) {
            super.setAddressDiff(i);
            i2 = lineDiff + 4;
        }
        if (i2 < 0) {
            i2 = 0;
        }
        setFlagOffset(i2);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    int getLineDiff() {
        return (getFlagOffset() % 15) - 4;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    void setLineDiff(int i) {
        int addressDiff = getAddressDiff() * 15;
        int i2 = addressDiff + i + 4;
        if (i2 > 245) {
            getOrCreateAdvanceLine().setLineDiff(i - 4);
        } else {
            addressDiff = i2;
        }
        setFlagOffset(addressDiff);
    }

    private int getMaxLineDiff() {
        return getAddressDiff() == 16 ? 1 : 10;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.DebugLineNumber
    public int getLineNumber() {
        return super.getLineNumber();
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public InstructionLabelType getLabelType() {
        return InstructionLabelType.LINE;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void setLineNumber(int i) {
        setUpLineNumber(i);
        super.setLineNumber(i);
    }

    private int getPreviousLineNumber() {
        DebugSequence debugSequence = getDebugSequence();
        int index = getIndex();
        if (debugSequence != null && index != 0) {
            for (int i = index - 1; i >= 0; i--) {
                DebugElementBlock debugElementBlock = debugSequence.get(i);
                if (debugElementBlock instanceof DebugLineNumberBlock) {
                    return ((DebugLineNumberBlock) debugElementBlock).getLineNumber();
                }
            }
        }
        return 0;
    }

    private void setUpLineNumber(int i) {
        int previousLineNumber = i - getPreviousLineNumber();
        int maxLineDiff = getMaxLineDiff();
        if (previousLineNumber >= -4 && previousLineNumber <= maxLineDiff) {
            setLineDiff(previousLineNumber);
            return;
        }
        DebugSequence debugSequence = getDebugSequence();
        if (debugSequence != null) {
            if (getIndex() == 0) {
                debugSequence.setLineStartInternal(i);
                setLineDiff(0);
                return;
            }
            DebugAdvanceLine orCreateAdvanceLine = getOrCreateAdvanceLine();
            if (orCreateAdvanceLine == null) {
                return;
            }
            setLineDiff(0);
            orCreateAdvanceLine.setLineDiff(previousLineNumber);
        }
    }

    private DebugAdvanceLine getOrCreateAdvanceLine() {
        DebugSequence debugSequence;
        DebugAdvanceLine advanceLine = getAdvanceLine();
        return (advanceLine != null || (debugSequence = getDebugSequence()) == null) ? advanceLine : (DebugAdvanceLine) debugSequence.createAtPosition(DebugElementType.ADVANCE_LINE, getIndex());
    }

    private DebugAdvanceLine getAdvanceLine() {
        DebugSequence debugSequence = getDebugSequence();
        if (debugSequence == null) {
            return null;
        }
        DebugElementBlock debugElementBlock = debugSequence.get(getIndex() - 1);
        if (debugElementBlock instanceof DebugAdvancePc) {
            debugElementBlock = debugSequence.get(debugElementBlock.getIndex() - 1);
        }
        if (debugElementBlock instanceof DebugAdvanceLine) {
            return (DebugAdvanceLine) debugElementBlock;
        }
        return null;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public boolean equalsLabel(Object obj) {
        if (obj == this) {
            return true;
        }
        return (obj instanceof DebugLineNumberBlock) && getTargetAddress() == ((DebugLineNumberBlock) obj).getTargetAddress();
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public void fromSmali(Smali smali) {
        super.fromSmali(smali);
        setLineNumber(((SmaliLineNumber) smali).getLineNumber());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        int lineNumber;
        if (!isValid() || (lineNumber = getLineNumber()) == -1) {
            return;
        }
        getSmaliDirective().append(smaliWriter);
        smaliWriter.appendInteger(lineNumber);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugLineNumberBlock> getElementType() {
        return DebugElementType.LINE_NUMBER;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    int compareDetailElement(DebugElementBlock debugElementBlock) {
        return CompareUtil.compare(getLineNumber(), debugElementBlock.getLineNumber());
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock, com.reandroid.dex.program.InstructionLabel
    public int compareLabel(InstructionLabel instructionLabel) {
        if (instructionLabel == this) {
            return 0;
        }
        int compareLabel = super.compareLabel(instructionLabel);
        return compareLabel == 0 ? CompareUtil.compare(getLineNumber(), ((DebugLineNumber) instructionLabel).getLineNumber()) : compareLabel;
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public int hashCode() {
        return DebugLineNumber.hashCodeOfDebugLineNumber(this);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public boolean equals(Object obj) {
        return DebugLineNumber.equalsDebugLineNumber(this, obj);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public String toString() {
        return DebugLineNumber.formatToString(this);
    }
}
