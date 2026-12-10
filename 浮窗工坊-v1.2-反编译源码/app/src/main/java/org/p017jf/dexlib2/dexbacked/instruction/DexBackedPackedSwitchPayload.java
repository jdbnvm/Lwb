package org.p017jf.dexlib2.dexbacked.instruction;

import java.util.List;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.dexbacked.DexBackedDexFile;
import org.p017jf.dexlib2.dexbacked.util.FixedSizeList;
import org.p017jf.dexlib2.iface.instruction.SwitchElement;
import org.p017jf.dexlib2.iface.instruction.formats.PackedSwitchPayload;

/* loaded from: classes3.dex */
public class DexBackedPackedSwitchPayload extends DexBackedInstruction implements PackedSwitchPayload {
    private static final int ELEMENT_COUNT_OFFSET = 2;
    private static final int FIRST_KEY_OFFSET = 4;
    private static final int TARGETS_OFFSET = 8;
    public final int elementCount;

    public DexBackedPackedSwitchPayload(DexBackedDexFile dexBackedDexFile, int i) {
        super(dexBackedDexFile, Opcode.PACKED_SWITCH_PAYLOAD, i);
        this.elementCount = dexBackedDexFile.getDataBuffer().readUshort(i + 2);
    }

    @Override // org.p017jf.dexlib2.iface.instruction.formats.PackedSwitchPayload, org.p017jf.dexlib2.iface.instruction.SwitchPayload
    public List<? extends SwitchElement> getSwitchElements() {
        final int readInt = this.dexFile.getDataBuffer().readInt(this.instructionStart + 4);
        return new FixedSizeList<SwitchElement>() { // from class: org.jf.dexlib2.dexbacked.instruction.DexBackedPackedSwitchPayload.1
            @Override // org.p017jf.dexlib2.dexbacked.util.FixedSizeList
            public SwitchElement readItem(final int i) {
                return new SwitchElement() { // from class: org.jf.dexlib2.dexbacked.instruction.DexBackedPackedSwitchPayload.1.1
                    @Override // org.p017jf.dexlib2.iface.instruction.SwitchElement
                    public int getKey() {
                        return readInt + i;
                    }

                    @Override // org.p017jf.dexlib2.iface.instruction.SwitchElement
                    public int getOffset() {
                        return DexBackedPackedSwitchPayload.this.dexFile.getDataBuffer().readInt(DexBackedPackedSwitchPayload.this.instructionStart + 8 + (i << 2));
                    }
                };
            }

            @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
            public int size() {
                return DexBackedPackedSwitchPayload.this.elementCount;
            }
        };
    }

    @Override // org.p017jf.dexlib2.dexbacked.instruction.DexBackedInstruction, org.p017jf.dexlib2.iface.instruction.Instruction
    public int getCodeUnits() {
        return (this.elementCount << 1) + 4;
    }
}
