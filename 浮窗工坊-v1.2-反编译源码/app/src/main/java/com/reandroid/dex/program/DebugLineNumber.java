package com.reandroid.dex.program;

import com.reandroid.dex.debug.DebugElement;

/* loaded from: classes2.dex */
public interface DebugLineNumber extends DebugElement {
    int getLineNumber();

    static DebugLineNumber immutableOf(int i, int i2) {
        return new ImmutableLineNumber(i, i2);
    }

    static DebugLineNumber immutableOf(DebugLineNumber debugLineNumber) {
        return debugLineNumber instanceof ImmutableLineNumber ? debugLineNumber : new ImmutableLineNumber(debugLineNumber.getLineNumber(), debugLineNumber.getTargetAddress());
    }

    static String formatToString(DebugLineNumber debugLineNumber) {
        if (debugLineNumber == null) {
            return "# null line number";
        }
        return ".line " + debugLineNumber.getLineNumber();
    }

    static boolean equalsDebugLineNumber(DebugLineNumber debugLineNumber, Object obj) {
        if (debugLineNumber == obj) {
            return true;
        }
        if ((obj instanceof DebugLineNumber) && debugLineNumber != null) {
            DebugLineNumber debugLineNumber2 = (DebugLineNumber) obj;
            if (debugLineNumber.getLineNumber() == debugLineNumber2.getLineNumber() && debugLineNumber.getTargetAddress() == debugLineNumber2.getTargetAddress()) {
                return true;
            }
        }
        return false;
    }

    static int hashCodeOfDebugLineNumber(DebugLineNumber debugLineNumber) {
        if (debugLineNumber == null) {
            return 0;
        }
        return ((debugLineNumber.getLineNumber() + 31) * 31) + debugLineNumber.getTargetAddress();
    }

    public static class ImmutableLineNumber implements DebugLineNumber {
        private final int lineNumber;
        private final int targetAddress;

        @Override // com.reandroid.dex.program.InstructionLabel
        public int getOwnerAddress() {
            return -1;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public Instruction getTargetInstruction() {
            return null;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetAddress(int i) {
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public void setTargetInstruction(Instruction instruction) {
        }

        public ImmutableLineNumber(int i, int i2) {
            this.lineNumber = i;
            this.targetAddress = i2;
        }

        @Override // com.reandroid.dex.program.DebugLineNumber
        public int getLineNumber() {
            return this.lineNumber;
        }

        @Override // com.reandroid.dex.debug.DebugElement, com.reandroid.dex.program.InstructionLabel
        public int getTargetAddress() {
            return this.targetAddress;
        }

        @Override // com.reandroid.dex.program.InstructionLabel
        public InstructionLabelType getLabelType() {
            return InstructionLabelType.LINE;
        }

        public int hashCode() {
            return DebugLineNumber.hashCodeOfDebugLineNumber(this);
        }

        public boolean equals(Object obj) {
            return DebugLineNumber.equalsDebugLineNumber(this, obj);
        }

        public String toString() {
            return DebugLineNumber.formatToString(this);
        }
    }
}
