package org.p017jf.dexlib2.builder.instruction;

import java.util.List;
import java.util.function.Function;
import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.builder.BuilderSwitchPayload;
import org.p017jf.dexlib2.builder.SwitchLabelElement;
import org.p017jf.dexlib2.iface.instruction.formats.SparseSwitchPayload;
import org.p017jf.util.collection.EmptyList;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class BuilderSparseSwitchPayload extends BuilderSwitchPayload implements SparseSwitchPayload {
    public static final Opcode OPCODE = Opcode.SPARSE_SWITCH_PAYLOAD;
    protected final List<BuilderSwitchElement> switchElements;

    public BuilderSparseSwitchPayload(List<? extends SwitchLabelElement> list) {
        super(OPCODE);
        if (list == null) {
            this.switchElements = EmptyList.m367of();
        } else {
            this.switchElements = ListUtil.transform(list, new Function<SwitchLabelElement, BuilderSwitchElement>() { // from class: org.jf.dexlib2.builder.instruction.BuilderSparseSwitchPayload.1
                static final /* synthetic */ boolean $assertionsDisabled = false;

                @Override // java.util.function.Function
                public BuilderSwitchElement apply(SwitchLabelElement switchLabelElement) {
                    return new BuilderSwitchElement(BuilderSparseSwitchPayload.this, switchLabelElement.key, switchLabelElement.target);
                }
            });
        }
    }

    @Override // org.p017jf.dexlib2.builder.BuilderSwitchPayload, org.p017jf.dexlib2.iface.instruction.SwitchPayload
    public List<BuilderSwitchElement> getSwitchElements() {
        return this.switchElements;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction, org.p017jf.dexlib2.iface.instruction.Instruction
    public int getCodeUnits() {
        return (this.switchElements.size() << 2) + 2;
    }

    @Override // org.p017jf.dexlib2.builder.BuilderInstruction
    public Format getFormat() {
        return OPCODE.format;
    }
}
