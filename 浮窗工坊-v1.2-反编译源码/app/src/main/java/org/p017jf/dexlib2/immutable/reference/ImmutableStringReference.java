package org.p017jf.dexlib2.immutable.reference;

import org.p017jf.dexlib2.base.reference.BaseStringReference;
import org.p017jf.dexlib2.iface.reference.StringReference;

/* loaded from: classes3.dex */
public class ImmutableStringReference extends BaseStringReference implements ImmutableReference {
    protected final String str;

    public ImmutableStringReference(String str) {
        this.str = str;
    }

    /* renamed from: of */
    public static ImmutableStringReference m333of(StringReference stringReference) {
        if (stringReference instanceof ImmutableStringReference) {
            return (ImmutableStringReference) stringReference;
        }
        return new ImmutableStringReference(stringReference.getString());
    }

    @Override // org.p017jf.dexlib2.iface.reference.StringReference
    public String getString() {
        return this.str;
    }
}
