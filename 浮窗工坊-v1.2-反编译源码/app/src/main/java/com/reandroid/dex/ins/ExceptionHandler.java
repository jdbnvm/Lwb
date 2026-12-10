package com.reandroid.dex.ins;

import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.data.FixedDexContainerWithTool;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.InstructionLabelSet;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliCodeExceptionHandler;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayIterator;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class ExceptionHandler extends FixedDexContainerWithTool implements SmaliRegion, Iterable<InstructionLabel>, InstructionLabelSet {
    private final Ule128Item catchAddress;
    private final ExceptionLabel catchLabel;
    private final ExceptionLabel endLabel;
    private final ExceptionLabel handlerLabel;
    private InstructionLabel[] mLabels;
    private final ExceptionLabel startLabel;

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
    }

    public TypeKey getKey() {
        return null;
    }

    public abstract SmaliDirective getSmaliDirective();

    abstract TypeId getTypeId();

    public abstract boolean isCatchAll();

    public void setKey(TypeKey typeKey) {
    }

    public abstract boolean traps(TypeKey typeKey);

    private ExceptionHandler(int i, Ule128Item ule128Item, int i2) {
        super(i);
        this.catchAddress = ule128Item;
        if (ule128Item != null) {
            addChild(i2, ule128Item);
        }
        TryStartLabel tryStartLabel = new TryStartLabel(this);
        this.startLabel = tryStartLabel;
        TryEndLabel tryEndLabel = new TryEndLabel(this);
        this.endLabel = tryEndLabel;
        HandlerLabel handlerLabel = new HandlerLabel(this);
        this.handlerLabel = handlerLabel;
        CatchLabel catchLabel = new CatchLabel(this);
        this.catchLabel = catchLabel;
        this.mLabels = new InstructionLabel[]{tryStartLabel, tryEndLabel, handlerLabel, catchLabel};
    }

    ExceptionHandler(int i) {
        this(i + 1, new Ule128Item(), i);
    }

    ExceptionHandler() {
        this(0, null, 0);
    }

    public boolean isAddressBounded(int i) {
        if (i == -1) {
            return true;
        }
        return i >= getStartAddress() && i <= getAddress();
    }

    public int getInstructionCount() {
        return CollectionUtil.count(getTryInstructions());
    }

    public Iterator<Ins> getTryInstructions() {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return EmptyIterator.m187of();
        }
        return instructionList.iteratorByAddress(getStartLabel().getTargetAddress(), getCodeUnit());
    }

    private InstructionList getInstructionList() {
        TryItem tryItem = getTryItem();
        if (tryItem != null) {
            return tryItem.getInstructionList();
        }
        return null;
    }

    Ule128Item getCatchAddressUle128() {
        return this.catchAddress;
    }

    @Override // com.reandroid.dex.program.InstructionLabelSet
    public Iterator<InstructionLabel> getLabels() {
        return iterator();
    }

    @Override // java.lang.Iterable
    public Iterator<InstructionLabel> iterator() {
        return ArrayIterator.m179of(this.mLabels);
    }

    public ExceptionLabel getHandlerLabel() {
        return this.handlerLabel;
    }

    public ExceptionLabel getStartLabel() {
        return this.startLabel;
    }

    public ExceptionLabel getEndLabel() {
        return this.endLabel;
    }

    public ExceptionLabel getCatchLabel() {
        return this.catchLabel;
    }

    public void refreshAddresses() {
        Instruction targetInstruction = getHandlerLabel().getTargetInstruction();
        Instruction targetInstruction2 = getStartLabel().getTargetInstruction();
        Instruction targetInstruction3 = getEndLabel().getTargetInstruction();
        Instruction targetInstruction4 = getCatchLabel().getTargetInstruction();
        if (targetInstruction == null || targetInstruction2 == null || targetInstruction3 == null || targetInstruction4 == null) {
            return;
        }
        int address = targetInstruction.getAddress();
        int address2 = targetInstruction2.getAddress();
        int address3 = targetInstruction4.getAddress();
        setStartAddress(targetInstruction2.getAddress());
        setCatchAddress(address3);
        setCodeUnit(address - address2);
    }

    public int getCatchAddress() {
        return getCatchAddressUle128().get();
    }

    public void setCatchAddress(int i) {
        getCatchAddressUle128().set(i);
    }

    public int getAddress() {
        return getStartAddress() + getCodeUnit();
    }

    public void setAddress(int i) {
        setCodeUnit(i - getStartAddress());
    }

    public int getStartAddress() {
        TryItem tryItem = getTryItem();
        if (tryItem != null) {
            return tryItem.getStartAddress();
        }
        return 0;
    }

    public void setStartAddress(int i) {
        TryItem tryItem = getTryItem();
        if (tryItem != null) {
            tryItem.setStartAddress(i);
        }
    }

    public int getCodeUnit() {
        TryItem tryItem = getTryItem();
        if (tryItem != null) {
            return tryItem.getCatchCodeUnit();
        }
        return 0;
    }

    public void setCodeUnit(int i) {
        TryItem tryItem = getTryItem();
        if (tryItem != null) {
            tryItem.getHandlerOffset().setCatchCodeUnit(i);
        }
    }

    TryItem getTryItem() {
        return (TryItem) getParentInstance(TryItem.class);
    }

    public void onRemove() {
        this.mLabels = null;
        setParent(null);
    }

    public void removeSelf() {
        TryItem tryItem = getTryItem();
        if (tryItem != null) {
            tryItem.remove(this);
        }
    }

    public boolean isRemoved() {
        return getParent() == null;
    }

    int compareHandler(ExceptionHandler exceptionHandler) {
        if (exceptionHandler == this) {
            return 0;
        }
        int compare = CompareUtil.compare(getAddress(), exceptionHandler.getAddress());
        if (compare != 0) {
            return compare;
        }
        int compare2 = CompareUtil.compare(getTryItem().getIndex(), exceptionHandler.getTryItem().getIndex());
        if (compare2 != 0) {
            return compare2;
        }
        int compare3 = CompareUtil.compare(isCatchAll(), exceptionHandler.isCatchAll());
        return compare3 != 0 ? compare3 : CompareUtil.compare(getIndex(), exceptionHandler.getIndex());
    }

    public void merge(ExceptionHandler exceptionHandler) {
        this.catchAddress.set(exceptionHandler.getCatchAddress());
    }

    public void fromSmali(SmaliCodeExceptionHandler smaliCodeExceptionHandler) {
        getHandlerLabel().setTargetAddress(smaliCodeExceptionHandler.getAddress());
        getStartLabel().setTargetAddress(smaliCodeExceptionHandler.getStart().getAddress());
        getEndLabel().setTargetAddress(smaliCodeExceptionHandler.getEnd().getAddress());
        getCatchLabel().setTargetAddress(smaliCodeExceptionHandler.getCatchLabel().getAddress());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            ExceptionHandler exceptionHandler = (ExceptionHandler) obj;
            if (getStartAddress() == exceptionHandler.getStartAddress() && getAddress() == exceptionHandler.getAddress() && getCatchAddress() == exceptionHandler.getCatchAddress() && ObjectsUtil.equals(getKey(), exceptionHandler.getKey())) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        int startAddress = (((((getStartAddress() + 31) * 31) + getAddress()) * 31) + getCatchAddress()) * 31;
        TypeKey key = getKey();
        return key != null ? startAddress + key.hashCode() : startAddress;
    }

    public String toString() {
        return getHandlerLabel().toString();
    }

    static abstract class AbstractExceptionLabel implements ExceptionLabel {
        private final ExceptionHandler handler;
        private Instruction targetInstruction;

        @Override // com.reandroid.dex.program.InstructionLabel
        /* renamed from: getOwnerInstruction */
        public Instruction mo7810getOwnerInstruction() {
            return null;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void updateTarget() {
        }

        AbstractExceptionLabel(ExceptionHandler exceptionHandler) {
            this.handler = exceptionHandler;
        }

        @Override // com.reandroid.dex.ins.ExceptionLabel
        public ExceptionHandler getHandler() {
            return this.handler;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public Instruction getTargetInstruction() {
            Instruction instruction = this.targetInstruction;
            if (instruction == null || !instruction.isRemoved()) {
                return instruction;
            }
            this.targetInstruction = null;
            return null;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetInstruction(Instruction instruction) {
            if (instruction != this.targetInstruction) {
                this.targetInstruction = instruction;
                if (instruction != null) {
                    instruction.addReferencingLabel(this);
                }
            }
        }
    }

    public static class HandlerLabel extends AbstractExceptionLabel {
        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.ins.ExceptionLabel
        public /* bridge */ /* synthetic */ ExceptionHandler getHandler() {
            return super.getHandler();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        /* renamed from: getOwnerInstruction */
        public /* bridge */ /* synthetic */ Instruction mo7810getOwnerInstruction() {
            return super.mo7810getOwnerInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ Instruction getTargetInstruction() {
            return super.getTargetInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void setTargetInstruction(Instruction instruction) {
            super.setTargetInstruction(instruction);
        }

        HandlerLabel(ExceptionHandler exceptionHandler) {
            super(exceptionHandler);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getOwnerAddress() {
            return getHandler().getAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getTargetAddress() {
            return getHandler().getAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetAddress(int i) {
            getHandler().setAddress(i);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public InstructionLabelType getLabelType() {
            if (getHandler().isCatchAll()) {
                return InstructionLabelType.CATCH_ALL_HANDLER;
            }
            return InstructionLabelType.CATCH_HANDLER;
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public void updateTarget() {
            getHandler().refreshAddresses();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public String getLabelName() {
            ExceptionHandler handler = getHandler();
            StringBuilder sb = new StringBuilder(".");
            sb.append(handler.getSmaliDirective().getName());
            sb.append(' ');
            TypeId typeId = handler.getTypeId();
            if (typeId != null) {
                sb.append(typeId.getKey());
                sb.append(' ');
            }
            sb.append("{");
            sb.append(handler.getStartLabel().getLabelName());
            sb.append(" .. ");
            sb.append(handler.getEndLabel().getLabelName());
            sb.append("} ");
            sb.append(handler.getCatchLabel().getLabelName());
            return sb.toString();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public boolean equalsLabel(Object obj) {
            if (obj == this) {
                return true;
            }
            return obj != null && getClass() == obj.getClass() && getHandler() == ((HandlerLabel) obj).getHandler();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int compareLabel(InstructionLabel instructionLabel) {
            if (instructionLabel == this) {
                return 0;
            }
            int compareLabels = InstructionLabel.compareLabels(this, instructionLabel);
            return compareLabels == 0 ? getHandler().compareHandler(((HandlerLabel) instructionLabel).getHandler()) : compareLabels;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
            ExceptionHandler handler = getHandler();
            handler.getSmaliDirective().append(smaliWriter);
            TypeId typeId = handler.getTypeId();
            if (typeId != null) {
                typeId.append(smaliWriter);
                smaliWriter.append(' ');
            }
            smaliWriter.append("{");
            smaliWriter.appendLabelName(handler.getStartLabel().getLabelName());
            smaliWriter.append(" .. ");
            smaliWriter.appendLabelName(handler.getEndLabel().getLabelName());
            smaliWriter.append("} ");
            smaliWriter.appendLabelName(handler.getCatchLabel().getLabelName());
        }

        public String toString() {
            return getLabelName();
        }
    }

    public static class TryStartLabel extends AbstractExceptionLabel {
        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.ins.ExceptionLabel
        public /* bridge */ /* synthetic */ ExceptionHandler getHandler() {
            return super.getHandler();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        /* renamed from: getOwnerInstruction */
        public /* bridge */ /* synthetic */ Instruction mo7810getOwnerInstruction() {
            return super.mo7810getOwnerInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ Instruction getTargetInstruction() {
            return super.getTargetInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void setTargetInstruction(Instruction instruction) {
            super.setTargetInstruction(instruction);
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void updateTarget() {
            super.updateTarget();
        }

        TryStartLabel(ExceptionHandler exceptionHandler) {
            super(exceptionHandler);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getOwnerAddress() {
            return getHandler().getAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getTargetAddress() {
            return getHandler().getStartAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetAddress(int i) {
            getHandler().setStartAddress(i);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public InstructionLabelType getLabelType() {
            return InstructionLabelType.TRY_START;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public String getLabelName() {
            return HexUtil.toHex(":try_start_", getTargetAddress(), 1);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public boolean equalsLabel(Object obj) {
            if (obj == this) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                TryStartLabel tryStartLabel = (TryStartLabel) obj;
                if (getHandler() == tryStartLabel.getHandler() || getTargetAddress() == tryStartLabel.getTargetAddress()) {
                    return true;
                }
            }
            return false;
        }

        public String toString() {
            return getLabelName();
        }
    }

    public static class TryEndLabel extends AbstractExceptionLabel {
        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.ins.ExceptionLabel
        public /* bridge */ /* synthetic */ ExceptionHandler getHandler() {
            return super.getHandler();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        /* renamed from: getOwnerInstruction */
        public /* bridge */ /* synthetic */ Instruction mo7810getOwnerInstruction() {
            return super.mo7810getOwnerInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ Instruction getTargetInstruction() {
            return super.getTargetInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void setTargetInstruction(Instruction instruction) {
            super.setTargetInstruction(instruction);
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void updateTarget() {
            super.updateTarget();
        }

        TryEndLabel(ExceptionHandler exceptionHandler) {
            super(exceptionHandler);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getOwnerAddress() {
            return getHandler().getAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getTargetAddress() {
            return getHandler().getAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetAddress(int i) {
            getHandler().setAddress(i);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public InstructionLabelType getLabelType() {
            return InstructionLabelType.TRY_END;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public String getLabelName() {
            return HexUtil.toHex(":try_end_", getHandler().getStartLabel().getTargetAddress(), 1);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public boolean equalsLabel(Object obj) {
            if (obj == this) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                TryEndLabel tryEndLabel = (TryEndLabel) obj;
                if (getHandler() == tryEndLabel.getHandler() || getTargetAddress() == tryEndLabel.getTargetAddress()) {
                    return true;
                }
            }
            return false;
        }

        public String toString() {
            return getLabelName();
        }
    }

    public static class CatchLabel extends AbstractExceptionLabel {
        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.ins.ExceptionLabel
        public /* bridge */ /* synthetic */ ExceptionHandler getHandler() {
            return super.getHandler();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        /* renamed from: getOwnerInstruction */
        public /* bridge */ /* synthetic */ Instruction mo7810getOwnerInstruction() {
            return super.mo7810getOwnerInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ Instruction getTargetInstruction() {
            return super.getTargetInstruction();
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void setTargetInstruction(Instruction instruction) {
            super.setTargetInstruction(instruction);
        }

        @Override // com.reandroid.dex.ins.ExceptionHandler.AbstractExceptionLabel, com.reandroid.dex.program.InstructionLabel
        public /* bridge */ /* synthetic */ void updateTarget() {
            super.updateTarget();
        }

        CatchLabel(ExceptionHandler exceptionHandler) {
            super(exceptionHandler);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getOwnerAddress() {
            return getHandler().getStartLabel().getOwnerAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getTargetAddress() {
            return getHandler().getCatchAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetAddress(int i) {
            getHandler().setCatchAddress(i);
        }

        public boolean isCatchAll() {
            return getHandler().isCatchAll();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public String getLabelName() {
            return HexUtil.toHex(":" + getHandler().getSmaliDirective().getName() + "_", getTargetAddress(), 1);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public InstructionLabelType getLabelType() {
            if (getHandler().isCatchAll()) {
                return InstructionLabelType.CATCH_ALL;
            }
            return InstructionLabelType.CATCH;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public boolean equalsLabel(Object obj) {
            if (obj == this) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                CatchLabel catchLabel = (CatchLabel) obj;
                if (getHandler() == catchLabel.getHandler()) {
                    return true;
                }
                if (getTargetAddress() == catchLabel.getTargetAddress() && isCatchAll() == catchLabel.isCatchAll()) {
                    return true;
                }
            }
            return false;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int compareLabel(InstructionLabel instructionLabel) {
            if (instructionLabel == this) {
                return 0;
            }
            int compareLabels = InstructionLabel.compareLabels(this, instructionLabel);
            return compareLabels == 0 ? CompareUtil.compare(isCatchAll(), ((CatchLabel) instructionLabel).isCatchAll()) : compareLabels;
        }

        public String toString() {
            return getLabelName();
        }
    }

    static boolean areSimilar(ExceptionHandler exceptionHandler, ExceptionHandler exceptionHandler2) {
        return (exceptionHandler == null || exceptionHandler2 == null) ? exceptionHandler == exceptionHandler2 : exceptionHandler.getCatchAddress() == exceptionHandler2.getCatchAddress() && ObjectsUtil.equals(exceptionHandler.getKey(), exceptionHandler2.getKey());
    }
}
