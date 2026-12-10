package com.reandroid.xml.base;

import com.reandroid.common.Namespace;

/* loaded from: classes2.dex */
public interface Attribute extends Node, NamedNode {
    default int getNameId() {
        return 0;
    }

    Namespace getNamespace();

    @Override // com.reandroid.xml.base.Node
    Element<?> getParentNode();

    Object getValueAsEncoded();

    String getValueAsString();

    void setNamespace(Namespace namespace);

    default Object getAttributeValue() {
        return getValueAsString();
    }
}
