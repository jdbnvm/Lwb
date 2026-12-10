package org.p017jf.dexlib2.immutable.instruction;

import java.util.List;
import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.iface.instruction.SwitchElement;
import org.p017jf.dexlib2.iface.instruction.formats.PackedSwitchPayload;
import org.p017jf.dexlib2.util.Preconditions;

/* loaded from: classes3.dex */
public class ImmutablePackedSwitchPayload extends ImmutableInstruction implements PackedSwitchPayload {
    public static final Opcode OPCODE = Opcode.PACKED_SWITCH_PAYLOAD;
    protected final List<? extends ImmutableSwitchElement> switchElements;

    public ImmutablePackedSwitchPayload(List<? extends SwitchElement> list) {
        super(OPCODE);
        this.switchElements = (List) Preconditions.checkSequentialOrderedKeys(ImmutableSwitchElement.immutableListOf(list));
    }

    /* renamed from: of */
    public static ImmutablePackedSwitchPayload m322of(PackedSwitchPayload packedSwitchPayload) {
        if (packedSwitchPayload instanceof ImmutablePackedSwitchPayload) {
            return (ImmutablePackedSwitchPayload) packedSwitchPayload;
        }
        return new ImmutablePackedSwitchPayload(packedSwitchPayload.getSwitchElements());
    }

    @Override // org.p017jf.dexlib2.iface.instruction.formats.PackedSwitchPayload, org.p017jf.dexlib2.iface.instruction.SwitchPayload
    public List<? extends SwitchElement> getSwitchElements() {
        return this.switchElements;
    }

    @Override // org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction, org.p017jf.dexlib2.iface.instruction.Instruction
    public int getCodeUnits() {
        return (this.switchElements.size() << 1) + 4;
    }

    @Override // org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction
    public Format getFormat() {
        return OPCODE.format;
    }
}
