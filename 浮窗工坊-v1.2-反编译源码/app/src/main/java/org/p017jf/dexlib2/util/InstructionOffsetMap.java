package org.p017jf.dexlib2.util;

import java.util.Arrays;
import java.util.List;
import org.p017jf.dexlib2.iface.instruction.Instruction;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class InstructionOffsetMap {
    private final int[] instructionCodeOffsets;

    public InstructionOffsetMap(List<? extends Instruction> list) {
        this.instructionCodeOffsets = new int[list.size()];
        int i = 0;
        for (int i2 = 0; i2 < list.size(); i2++) {
            this.instructionCodeOffsets[i2] = i;
            i += list.get(i2).getCodeUnits();
        }
    }

    public int getInstructionIndexAtCodeOffset(int i) {
        return getInstructionIndexAtCodeOffset(i, true);
    }

    public int getInstructionIndexAtCodeOffset(int i, boolean z) {
        int binarySearch = Arrays.binarySearch(this.instructionCodeOffsets, i);
        if (binarySearch >= 0) {
            return binarySearch;
        }
        if (z) {
            throw new InvalidInstructionOffset(i);
        }
        return (~binarySearch) - 1;
    }

    public int getInstructionCodeOffset(int i) {
        if (i >= 0) {
            int[] iArr = this.instructionCodeOffsets;
            if (i < iArr.length) {
                return iArr[i];
            }
        }
        throw new InvalidInstructionIndex(i);
    }

    public static class InvalidInstructionOffset extends ExceptionWithContext {
        private final int instructionOffset;

        public InvalidInstructionOffset(int i) {
            super("No instruction at offset %d", Integer.valueOf(i));
            this.instructionOffset = i;
        }

        public int getInstructionOffset() {
            return this.instructionOffset;
        }
    }

    public static class InvalidInstructionIndex extends ExceptionWithContext {
        private final int instructionIndex;

        public InvalidInstructionIndex(int i) {
            super("Instruction index out of bounds: %d", Integer.valueOf(i));
            this.instructionIndex = i;
        }

        public int getInstructionIndex() {
            return this.instructionIndex;
        }
    }
}
