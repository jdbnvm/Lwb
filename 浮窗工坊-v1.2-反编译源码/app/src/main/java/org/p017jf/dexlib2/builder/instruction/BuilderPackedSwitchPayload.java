package org.p017jf.dexlib2.builder.instruction;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.builder.BuilderSwitchPayload;
import org.p017jf.dexlib2.builder.Label;
import org.p017jf.dexlib2.iface.instruction.formats.PackedSwitchPayload;
import org.p017jf.util.collection.EmptyList;

/* loaded from: classes3.dex */
public class BuilderPackedSwitchPayload extends BuilderSwitchPayload implements PackedSwitchPayload {
    public static final Opcode OPCODE = Opcode.PACKED_SWITCH_PAYLOAD;
    protected final List<BuilderSwitchElement> switchElements;

    public BuilderPackedSwitchPayload(int i, List<? extends Label> list) {
        super(OPCODE);
        if (list == null) {
            this.switchElements = EmptyList.m367of();
            return;
        }
        this.switchElements = new ArrayList(list.size());
        Iterator<? extends Label> it = list.iterator();
        while (it.hasNext()) {
            this.switchElements.add(new BuilderSwitchElement(this, i, it.next()));
            i++;
        }
    }

    @Override // org.p017jf.dexlib2.builder.BuilderSwitchPayload, org.p017jf.dexlib2.iface.instruction.SwitchPayload
    public List<BuilderSwitchElement> getSwitchElements() {
        return this.switchElements;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction, org.p017jf.dexlib2.iface.instruction.Instruction
    public int getCodeUnits() {
        return (this.switchElements.size() << 1) + 4;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction
    public Format getFormat() {
        return OPCODE.format;
    }
}
