package com.reandroid.xml.base;

import java.io.IOException;

/* loaded from: classes2.dex */
public interface Node extends XmlSerializable, XmlReader {
    default int getColumnNumber() {
        return 0;
    }

    int getLineNumber();

    Node getParentNode();

    default void setColumnNumber(int i) {
    }

    void setLineNumber(int i);

    default String toXmlString() {
        return toXmlString(true);
    }

    default String toXmlString(boolean z) {
        try {
            return XmlSerializable.toXmlString(this, z);
        } catch (IOException unused) {
            return null;
        }
    }
}
