package org.p017jf.dexlib2.writer;

import org.p017jf.dexlib2.iface.reference.TypeReference;

/* loaded from: classes3.dex */
public interface TypeSection<StringKey, TypeKey, TypeRef extends TypeReference> extends NullableIndexSection<TypeKey> {
    int getItemIndex(TypeRef typeref);

    StringKey getString(TypeKey typekey);
}
