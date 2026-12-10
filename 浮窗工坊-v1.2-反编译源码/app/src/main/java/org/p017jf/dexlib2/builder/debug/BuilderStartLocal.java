package org.p017jf.dexlib2.builder.debug;

import org.p017jf.dexlib2.builder.BuilderDebugItem;
import org.p017jf.dexlib2.iface.debug.StartLocal;
import org.p017jf.dexlib2.iface.reference.StringReference;
import org.p017jf.dexlib2.iface.reference.TypeReference;

/* loaded from: classes3.dex */
public class BuilderStartLocal extends BuilderDebugItem implements StartLocal {
    private final StringReference name;
    private final int register;
    private final StringReference signature;
    private final TypeReference type;

    @Override // org.p017jf.dexlib2.iface.debug.DebugItem
    public int getDebugItemType() {
        return 3;
    }

    public BuilderStartLocal(int i, StringReference stringReference, TypeReference typeReference, StringReference stringReference2) {
        this.register = i;
        this.name = stringReference;
        this.type = typeReference;
        this.signature = stringReference2;
    }

    @Override // org.p017jf.dexlib2.iface.debug.StartLocal
    public int getRegister() {
        return this.register;
    }

    @Override // org.p017jf.dexlib2.iface.debug.StartLocal
    public StringReference getNameReference() {
        return this.name;
    }

    @Override // org.p017jf.dexlib2.iface.debug.StartLocal
    public TypeReference getTypeReference() {
        return this.type;
    }

    @Override // org.p017jf.dexlib2.iface.debug.StartLocal
    public StringReference getSignatureReference() {
        return this.signature;
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getName() {
        StringReference stringReference = this.name;
        if (stringReference == null) {
            return null;
        }
        return stringReference.getString();
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getType() {
        TypeReference typeReference = this.type;
        if (typeReference == null) {
            return null;
        }
        return typeReference.getType();
    }

    @Override // org.p017jf.dexlib2.iface.debug.LocalInfo
    public String getSignature() {
        StringReference stringReference = this.signature;
        if (stringReference == null) {
            return null;
        }
        return stringReference.getString();
    }
}
