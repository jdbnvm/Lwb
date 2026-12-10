package com.reandroid.xml.base;

/* loaded from: classes2.dex */
public interface Text extends Node {
    @Override // com.reandroid.xml.base.Node
    NodeTree<?> getParentNode();

    String getText();

    void setText(String str);
}
