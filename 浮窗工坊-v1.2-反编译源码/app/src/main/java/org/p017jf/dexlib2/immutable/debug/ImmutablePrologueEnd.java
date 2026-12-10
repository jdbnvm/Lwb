package org.p017jf.dexlib2.immutable.debug;

import org.p017jf.dexlib2.iface.debug.PrologueEnd;

/* loaded from: classes3.dex */
public class ImmutablePrologueEnd extends ImmutableDebugItem implements PrologueEnd {
    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 7;
    }

    public ImmutablePrologueEnd(int i) {
        super(i);
    }

    /* renamed from: of */
    public static ImmutablePrologueEnd m283of(PrologueEnd prologueEnd) {
        if (prologueEnd instanceof ImmutablePrologueEnd) {
            return (ImmutablePrologueEnd) prologueEnd;
        }
        return new ImmutablePrologueEnd(prologueEnd.getCodeAddress());
    }
}
