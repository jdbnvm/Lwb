package org.p017jf.dexlib2.immutable.debug;

import org.p017jf.dexlib2.iface.debug.EpilogueBegin;

/* loaded from: classes3.dex */
public class ImmutableEpilogueBegin extends ImmutableDebugItem implements EpilogueBegin {
    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 8;
    }

    public ImmutableEpilogueBegin(int i) {
        super(i);
    }

    /* renamed from: of */
    public static ImmutableEpilogueBegin m281of(EpilogueBegin epilogueBegin) {
        if (epilogueBegin instanceof ImmutableEpilogueBegin) {
            return (ImmutableEpilogueBegin) epilogueBegin;
        }
        return new ImmutableEpilogueBegin(epilogueBegin.getCodeAddress());
    }
}
