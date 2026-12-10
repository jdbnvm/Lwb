package com.reandroid.dex.key;

/* loaded from: classes2.dex */
public interface TypeKeyReference extends KeyReference {
    @Override // com.reandroid.dex.key.KeyItem
    TypeKey getKey();

    @Override // com.reandroid.dex.key.KeyReference
    void setKey(Key key);
}
