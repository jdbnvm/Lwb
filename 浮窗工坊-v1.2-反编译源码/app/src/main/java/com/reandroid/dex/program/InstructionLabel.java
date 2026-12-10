package com.reandroid.dex.program;

import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import java.util.Comparator;

/* loaded from: classes2.dex */
public interface InstructionLabel extends InstructionStatement {
    public static final Comparator<InstructionLabel> LABEL_COMPARATOR = new Comparator() { // from class: com.reandroid.dex.program.InstructionLabel$$ExternalSyntheticLambda0
        @Override // java.util.Comparator
        public final int compare(Object obj, Object obj2) {
            return ((InstructionLabel) obj).compareLabel((InstructionLabel) obj2);
        }
    };

    default void appendLabelComment(SmaliWriter smaliWriter) throws IOException {
    }

    default String getLabelName() {
        return null;
    }

    InstructionLabelType getLabelType();

    int getTargetAddress();

    Instruction getTargetInstruction();

    default boolean isRemoved() {
        return false;
    }

    void setTargetAddress(int i);

    default void setTargetInstruction(Instruction instruction) {
    }

    /* renamed from: getOwnerInstruction */
    default Instruction mo7810getOwnerInstruction() {
        if (this instanceof Instruction) {
            return (Instruction) this;
        }
        return null;
    }

    default int getOwnerAddress() {
        Instruction mo7810getOwnerInstruction = mo7810getOwnerInstruction();
        if (mo7810getOwnerInstruction != null) {
            return mo7810getOwnerInstruction.getAddress();
        }
        return -1;
    }

    default boolean equalsLabel(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null) {
            return false;
        }
        return ObjectsUtil.equals(getLabelName(), ((InstructionLabel) obj).getLabelName());
    }

    default void updateTarget() {
        Instruction targetInstruction = getTargetInstruction();
        if (targetInstruction == null || targetInstruction.isRemoved()) {
            return;
        }
        setTargetAddress(targetInstruction.getAddress());
    }

    @Override // com.reandroid.dex.program.ProgramTypeDescriptor
    default ProgramType programType() {
        return ProgramType.UNKNOWN;
    }

    default void appendLabelName(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendLabelName(getLabelName());
    }

    default int compareLabel(InstructionLabel instructionLabel) {
        return compareLabels(this, instructionLabel);
    }

    static int compareLabels(InstructionLabel instructionLabel, InstructionLabel instructionLabel2) {
        if (instructionLabel == instructionLabel2) {
            return 0;
        }
        int compare = CompareUtil.compare(instructionLabel.getLabelType(), instructionLabel2.getLabelType());
        return compare == 0 ? CompareUtil.compare(instructionLabel.getTargetAddress(), instructionLabel2.getTargetAddress()) : compare;
    }

    public static class LabelWrapper implements InstructionLabel {
        private final InstructionLabel baseLabel;

        @Override // com.reandroid.dex.program.InstructionLabel
        public boolean equalsLabel(Object obj) {
            return false;
        }

        public LabelWrapper(InstructionLabel instructionLabel) {
            this.baseLabel = instructionLabel;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getTargetAddress() {
            return getBaseLabel().getTargetAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetAddress(int i) {
            getBaseLabel().setTargetAddress(i);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public Instruction getTargetInstruction() {
            return this.baseLabel.getTargetInstruction();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetInstruction(Instruction instruction) {
            this.baseLabel.setTargetInstruction(instruction);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getOwnerAddress() {
            return this.baseLabel.getOwnerAddress();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        /* renamed from: getOwnerInstruction */
        public Instruction mo7810getOwnerInstruction() {
            return this.baseLabel.mo7810getOwnerInstruction();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public String getLabelName() {
            return getBaseLabel().getLabelName();
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public InstructionLabelType getLabelType() {
            return getBaseLabel().getLabelType();
        }

        @Override // com.reandroid.dex.program.InstructionLabel, com.reandroid.dex.program.ProgramTypeDescriptor
        public ProgramType programType() {
            return getBaseLabel().programType();
        }

        public InstructionLabel getBaseLabel() {
            return this.baseLabel;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public int compareLabel(InstructionLabel instructionLabel) {
            if (instructionLabel == this) {
                return 0;
            }
            if (instructionLabel instanceof LabelWrapper) {
                instructionLabel = ((LabelWrapper) instructionLabel).getBaseLabel();
            }
            return getBaseLabel().compareLabel(instructionLabel);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void appendLabelName(SmaliWriter smaliWriter) throws IOException {
            getBaseLabel().appendLabelName(smaliWriter);
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void appendLabelComment(SmaliWriter smaliWriter) throws IOException {
            getBaseLabel().appendLabelComment(smaliWriter);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof InstructionLabel)) {
                return false;
            }
            if ((obj instanceof LabelWrapper) && getBaseLabel() == ((LabelWrapper) obj).getBaseLabel()) {
                return true;
            }
            InstructionLabel instructionLabel = (InstructionLabel) obj;
            return getTargetAddress() == instructionLabel.getTargetAddress() && ObjectsUtil.equals(getLabelType(), instructionLabel.getLabelType()) && ObjectsUtil.equals(getLabelName(), instructionLabel.getLabelName());
        }

        public int hashCode() {
            return getTargetAddress() + 31 + (ObjectsUtil.hash(getLabelType()) * 31);
        }

        public String toString() {
            return getLabelName();
        }
    }
}
