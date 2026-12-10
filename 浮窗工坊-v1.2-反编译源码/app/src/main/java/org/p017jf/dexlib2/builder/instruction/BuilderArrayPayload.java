package org.p017jf.dexlib2.builder.instruction;

import java.util.List;
import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.builder.BuilderInstruction;
import org.p017jf.dexlib2.iface.instruction.formats.ArrayPayload;
import org.p017jf.util.collection.EmptyList;

/* loaded from: classes3.dex */
public class BuilderArrayPayload extends BuilderInstruction implements ArrayPayload {
    public static final Opcode OPCODE = Opcode.ARRAY_PAYLOAD;
    protected final List<Number> arrayElements;
    protected final int elementWidth;

    public BuilderArrayPayload(int i, List<Number> list) {
        super(OPCODE);
        this.elementWidth = i;
        this.arrayElements = list == null ? EmptyList.m367of() : list;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.formats.ArrayPayload
    public int getElementWidth() {
        return this.elementWidth;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.formats.ArrayPayload
    public List<Number> getArrayElements() {
        return this.arrayElements;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction, org.p017jf.dexlib2.iface.instruction.Instruction
    public int getCodeUnits() {
        return (((this.elementWidth * this.arrayElements.size()) + 1) / 2) + 4;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction
    public Format getFormat() {
        return OPCODE.format;
    }
}
