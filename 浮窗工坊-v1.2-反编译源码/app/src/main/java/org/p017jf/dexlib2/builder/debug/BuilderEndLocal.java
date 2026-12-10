package org.p017jf.dexlib2.builder.debug;

import org.p017jf.dexlib2.builder.BuilderDebugItem;
import org.p017jf.dexlib2.iface.debug.EndLocal;

/* loaded from: classes3.dex */
public class BuilderEndLocal extends BuilderDebugItem implements EndLocal {
    private final int register;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 5;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getName() {
        return null;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getSignature() {
        return null;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getType() {
        return null;
    }

    public BuilderEndLocal(int i) {
        this.register = i;
    }

    @Override // org.p017jf.dexlib2.iface.debug.EndLocal
    public int getRegister() {
        return this.register;
    }
}
