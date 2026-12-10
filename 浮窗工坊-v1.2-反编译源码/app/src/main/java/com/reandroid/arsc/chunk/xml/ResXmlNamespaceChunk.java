package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.item.ResXmlString;

/* loaded from: classes2.dex */
abstract class ResXmlNamespaceChunk extends BaseXmlChunk implements ResXmlNamespace {
    void onUriReferenceChanged(int i) {
    }

    ResXmlNamespaceChunk(ChunkType chunkType) {
        super(chunkType, 0);
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public String getUri() {
        return getString(getUriReference());
    }

    public void setUri(String str) {
        int index;
        if (str == null) {
            index = NULL_REFERENCE;
        } else {
            ResXmlString orCreateString = getOrCreateString(str);
            if (orCreateString == null) {
                throw new IllegalArgumentException("Null ResXmlString, add to parent element first");
            }
            index = orCreateString.getIndex();
        }
        setUriReference(index);
    }

    public String getPrefix() {
        return getString(getPrefixReference());
    }

    public void setPrefix(String str) {
        int index;
        if (str == null) {
            index = NULL_REFERENCE;
        } else {
            ResXmlString resXmlString = getResXmlString(getUriReference());
            ResXmlString namespacePrefix = resXmlString != null ? resXmlString.getNamespacePrefix() : null;
            if (namespacePrefix == null) {
                namespacePrefix = getOrCreateString(str);
            }
            if (namespacePrefix == null) {
                throw new IllegalArgumentException("Null ResXmlString, add to parent element first");
            }
            index = namespacePrefix.getIndex();
        }
        setPrefixReference(index);
    }

    public int getUriReference() {
        return getStringReference();
    }

    void setUriReference(int i) {
        int uriReference = getUriReference();
        setStringReference(i);
        if (uriReference != i) {
            onUriReferenceChanged(i);
        }
    }

    public int getPrefixReference() {
        return getNamespaceReference();
    }

    public void setPrefixReference(int i) {
        setNamespaceReference(i);
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public void setLineNumber(int i) {
        super.setLineNumber(i);
    }

    public boolean isRemoved() {
        return getParent() == null;
    }

    public boolean isUnused() {
        return isRemoved();
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk, com.reandroid.arsc.chunk.Chunk
    public String toString() {
        return "xmlns:" + getPrefix() + "=\"" + getUri() + "\"";
    }
}
