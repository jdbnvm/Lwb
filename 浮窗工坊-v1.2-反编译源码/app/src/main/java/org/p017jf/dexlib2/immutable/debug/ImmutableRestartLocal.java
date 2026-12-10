package org.p017jf.dexlib2.immutable.debug;

import org.p017jf.dexlib2.iface.debug.RestartLocal;

/* loaded from: classes3.dex */
public class ImmutableRestartLocal extends ImmutableDebugItem implements RestartLocal {
    protected final String name;
    protected final int register;
    protected final String signature;
    protected final String type;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 6;
    }

    public ImmutableRestartLocal(int i, int i2) {
        super(i);
        this.register = i2;
        this.name = null;
        this.type = null;
        this.signature = null;
    }

    public ImmutableRestartLocal(int i, int i2, String str, String str2, String str3) {
        super(i);
        this.register = i2;
        this.name = str;
        this.type = str2;
        this.signature = str3;
    }

    /* renamed from: of */
    public static ImmutableRestartLocal m284of(RestartLocal restartLocal) {
        if (restartLocal instanceof ImmutableRestartLocal) {
            return (ImmutableRestartLocal) restartLocal;
        }
        return new ImmutableRestartLocal(restartLocal.getCodeAddress(), restartLocal.getRegister(), restartLocal.getType(), restartLocal.getName(), restartLocal.getSignature());
    }

    @Override // org.p017jf.dexlib2.iface.debug.RestartLocal
    public int getRegister() {
        return this.register;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getName() {
        return this.name;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getType() {
        return this.type;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getSignature() {
        return this.signature;
    }
}
