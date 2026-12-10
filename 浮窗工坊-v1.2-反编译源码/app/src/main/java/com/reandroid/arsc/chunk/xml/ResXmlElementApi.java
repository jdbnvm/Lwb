package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.xml.ResXmlStartElement;
import com.reandroid.arsc.item.IntegerReference;

/* loaded from: classes2.dex */
public class ResXmlElementApi {
    private final ResXmlElement element;

    public ResXmlElementApi(ResXmlElement resXmlElement) {
        this.element = resXmlElement;
    }

    public ResXmlAttributeArray getAttributeArray() {
        return getStartElement().getResXmlAttributeArray();
    }

    public ResXmlStartElement getStartElement() {
        return this.element.getChunk().getStartElement();
    }

    public ResXmlEndElement getEndElement() {
        return this.element.getChunk().getEndElement();
    }

    public ResXmlStartNamespace getResXmlStartNamespace() {
        return getStartElement().getResXmlStartNamespace();
    }

    public ResXmlEndNamespace getResXmlEndNamespace() {
        ResXmlStartNamespace resXmlStartNamespace = getResXmlStartNamespace();
        if (resXmlStartNamespace != null) {
            return resXmlStartNamespace.getEnd();
        }
        return null;
    }

    public ResXmlStartNamespaceList getStartNamespaceList() {
        return this.element.getChunk().getStartNamespaceList();
    }

    public IntegerReference getAttributeStart() {
        return getStartElement().getAttributeStart();
    }

    public IntegerReference getAttributeCount() {
        return getStartElement().getAttributeCount();
    }

    public IntegerReference getAttributeUnitSize() {
        return getStartElement().getAttributeUnitSize();
    }

    public ResXmlAttributePosition getIdAttributePosition() {
        return getStartElement().getIdAttributePosition();
    }

    public ResXmlAttributePosition getClassAttributePosition() {
        return getStartElement().getClassAttributePosition();
    }

    public ResXmlAttributePosition getStyleAttributePosition() {
        return getStartElement().getStyleAttributePosition();
    }

    public ResXmlElement getElement() {
        return this.element;
    }

    public ResXmlStartElement.UnknownBytes getUnknownBytes() {
        return getStartElement().getUnknownBytes();
    }

    public String toString() {
        return this.element.toString();
    }
}
