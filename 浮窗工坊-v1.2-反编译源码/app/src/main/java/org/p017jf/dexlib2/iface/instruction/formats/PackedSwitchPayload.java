package org.p017jf.dexlib2.iface.instruction.formats;

import java.util.List;
import org.p017jf.dexlib2.iface.instruction.SwitchElement;
import org.p017jf.dexlib2.iface.instruction.SwitchPayload;

/* loaded from: classes3.dex */
public interface PackedSwitchPayload extends SwitchPayload {
    @Override // org.p017jf.dexlib2.iface.instruction.SwitchPayload
    List<? extends SwitchElement> getSwitchElements();
}
