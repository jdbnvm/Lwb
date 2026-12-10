package org.p017jf.dexlib2.builder.instruction;

import org.p017jf.dexlib2.builder.BuilderSwitchPayload;
import org.p017jf.dexlib2.builder.Label;
import org.p017jf.dexlib2.iface.instruction.SwitchElement;

/* loaded from: classes3.dex */
public class BuilderSwitchElement implements SwitchElement {
    private final int key;
    BuilderSwitchPayload parent;
    private final Label target;

    public BuilderSwitchElement(BuilderSwitchPayload builderSwitchPayload, int i, Label label) {
        this.parent = builderSwitchPayload;
        this.key = i;
        this.target = label;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.SwitchElement
    public int getKey() {
        return this.key;
    }

    @Override // org.p017jf.dexlib2.iface.instruction.SwitchElement
    public int getOffset() {
        return this.target.getCodeAddress() - this.parent.getReferrer().getCodeAddress();
    }

    public Label getTarget() {
        return this.target;
    }
}
