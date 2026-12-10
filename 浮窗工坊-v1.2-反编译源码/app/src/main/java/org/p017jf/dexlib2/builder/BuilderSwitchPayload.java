package org.p017jf.dexlib2.builder;

import java.util.List;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.builder.instruction.BuilderSwitchElement;
import org.p017jf.dexlib2.iface.instruction.SwitchPayload;

/* loaded from: classes3.dex */
public abstract class BuilderSwitchPayload extends BuilderInstruction implements SwitchPayload {
    MethodLocation referrer;

    @Override // org.p017jf.dexlib2.iface.instruction.SwitchPayload
    public abstract List<? extends BuilderSwitchElement> getSwitchElements();

    protected BuilderSwitchPayload(Opcode opcode) {
        super(opcode);
    }

    public MethodLocation getReferrer() {
        MethodLocation methodLocation = this.referrer;
        if (methodLocation != null) {
            return methodLocation;
        }
        throw new IllegalStateException("The referrer has not been set yet");
    }
}
