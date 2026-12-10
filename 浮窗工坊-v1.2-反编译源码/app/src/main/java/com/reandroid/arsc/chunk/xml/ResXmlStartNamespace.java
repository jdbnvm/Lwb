package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.item.ResXmlString;
import com.reandroid.arsc.model.ResourceLibrary;
import com.reandroid.arsc.pool.ResXmlStringPool;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.StringsUtil;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* loaded from: classes2.dex */
public class ResXmlStartNamespace extends ResXmlNamespaceChunk implements JSONConvert<JSONObject> {
    private final ResXmlEndNamespace mEndNamespace;
    private final Set<ResXmlAttribute> mReferencedAttributes;
    private final Set<ResXmlStartElement> mReferencedElements;

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ String getComment() {
        return super.getComment();
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ int getCommentReference() {
        return super.getCommentReference();
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ int getLineNumber() {
        return super.getLineNumber();
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ String getName() {
        return super.getName();
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ ResXmlElement getNodeElement() {
        return super.getNodeElement();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.common.Namespace
    public /* bridge */ /* synthetic */ String getPrefix() {
        return super.getPrefix();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk
    public /* bridge */ /* synthetic */ int getPrefixReference() {
        return super.getPrefixReference();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ String getUri() {
        return super.getUri();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.ResXmlNamespace
    public /* bridge */ /* synthetic */ int getUriReference() {
        return super.getUriReference();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk
    public /* bridge */ /* synthetic */ boolean isRemoved() {
        return super.isRemoved();
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ void setComment(String str) {
        super.setComment(str);
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public /* bridge */ /* synthetic */ void setCommentReference(int i) {
        super.setCommentReference(i);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.ResXmlNamespace
    public /* bridge */ /* synthetic */ void setPrefix(String str) {
        super.setPrefix(str);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk
    public /* bridge */ /* synthetic */ void setPrefixReference(int i) {
        super.setPrefixReference(i);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.ResXmlNamespace
    public /* bridge */ /* synthetic */ void setUri(String str) {
        super.setUri(str);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.BaseXmlChunk, com.reandroid.arsc.chunk.Chunk
    public /* bridge */ /* synthetic */ String toString() {
        return super.toString();
    }

    public ResXmlStartNamespace(ResXmlEndNamespace resXmlEndNamespace) {
        super(ChunkType.XML_START_NAMESPACE);
        this.mEndNamespace = resXmlEndNamespace;
        this.mReferencedAttributes = new HashSet();
        this.mReferencedElements = new HashSet();
    }

    public ResXmlElement element() {
        return (ResXmlElement) getParentInstance(ResXmlElement.class);
    }

    void ensureUniqueUri() {
        ResXmlString namespacePrefix;
        ResXmlString resXmlString = getResXmlString(getUriReference());
        if (resXmlString == null || (namespacePrefix = resXmlString.getNamespacePrefix()) == null || namespacePrefix.getIndex() != getPrefixReference()) {
            set(getUri(), getPrefix());
        }
    }

    public void set(String str, String str2) {
        int i;
        int i2;
        ResXmlStringPool stringPool = getStringPool();
        if (stringPool != null) {
            ResXmlString orCreateNamespaceString = stringPool.getOrCreateNamespaceString(str, str2);
            if (orCreateNamespaceString != null) {
                i = orCreateNamespaceString.getIndex();
                i2 = orCreateNamespaceString.getNamespacePrefix().getIndex();
            } else {
                i = NULL_REFERENCE;
                i2 = NULL_REFERENCE;
            }
            setUriReference(i);
            setPrefixReference(i2);
        }
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk
    void onUriReferenceChanged(int i) {
        Iterator<ResXmlAttribute> it = this.mReferencedAttributes.iterator();
        while (it.hasNext()) {
            it.next().setUriReference(i);
        }
        Iterator<ResXmlStartElement> it2 = this.mReferencedElements.iterator();
        while (it2.hasNext()) {
            it2.next().setNamespaceReference(i);
        }
    }

    @Override // com.reandroid.arsc.chunk.Chunk
    public void onChunkLoaded() {
        super.onChunkLoaded();
        linkStringReferences();
    }

    public ResXmlEndNamespace getEnd() {
        return this.mEndNamespace;
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    void setStringReference(int i) {
        super.setStringReference(i);
        getEnd().setStringReference(i);
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    void setNamespaceReference(int i) {
        super.setNamespaceReference(i);
        getEnd().setNamespaceReference(i);
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.BaseXmlChunk
    public void setLineNumber(int i) {
        if (i != getLineNumber()) {
            super.setLineNumber(i);
            getEnd().setLineNumber(i);
        }
    }

    @Override // com.reandroid.arsc.chunk.xml.BaseXmlChunk
    void onPreRemove() {
        this.mReferencedAttributes.clear();
        this.mReferencedElements.clear();
        super.onPreRemove();
    }

    @Override // com.reandroid.arsc.base.BlockContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        ResXmlEndNamespace end = getEnd();
        end.setNamespaceReference(getNamespaceReference());
        end.setStringReference(getStringReference());
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNamespaceChunk, com.reandroid.arsc.chunk.xml.ResXmlNamespace
    public boolean isUnused() {
        return getReferencedCount() == 0;
    }

    public boolean isUndefined() {
        if (isRemoved()) {
            return true;
        }
        return getUriReference() == -1 && getPrefixReference() == -1;
    }

    public int getReferencedCount() {
        if (isRemoved()) {
            return 0;
        }
        return this.mReferencedAttributes.size() + this.mReferencedElements.size();
    }

    public boolean isBetterThan(ResXmlStartNamespace resXmlStartNamespace) {
        return resXmlStartNamespace == null || getReferencedCount() > resXmlStartNamespace.getReferencedCount();
    }

    void addAttributeReference(ResXmlAttribute resXmlAttribute) {
        if (resXmlAttribute != null) {
            this.mReferencedAttributes.add(resXmlAttribute);
        }
    }

    void removeAttributeReference(ResXmlAttribute resXmlAttribute) {
        if (resXmlAttribute != null) {
            this.mReferencedAttributes.remove(resXmlAttribute);
        }
    }

    void addElementReference(ResXmlStartElement resXmlStartElement) {
        if (resXmlStartElement != null) {
            this.mReferencedElements.add(resXmlStartElement);
        }
    }

    void removeElementReference(ResXmlStartElement resXmlStartElement) {
        if (resXmlStartElement != null) {
            this.mReferencedElements.remove(resXmlStartElement);
        }
    }

    void fixEmpty() {
        if (StringsUtil.isBlank(getPrefix())) {
            setPrefix("ns" + getIndex());
        }
        if (StringsUtil.isBlank(getUri())) {
            setUri(ResourceLibrary.URI_RES_AUTO);
        }
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(ResXmlNode.JSON_uri, getUri());
        jSONObject.put(ResXmlNode.JSON_prefix, getPrefix());
        jSONObject.put(ResXmlNode.JSON_line, getLineNumber());
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        set(jSONObject.getString(ResXmlElement.JSON_uri), jSONObject.getString(ResXmlElement.JSON_prefix));
        setLineNumber(jSONObject.optInt(ResXmlElement.JSON_line));
    }

    public void merge(ResXmlStartNamespace resXmlStartNamespace) {
        if (resXmlStartNamespace == this) {
            return;
        }
        set(resXmlStartNamespace.getUri(), resXmlStartNamespace.getPrefix());
        setLineNumber(resXmlStartNamespace.getLineNumber());
        setComment(resXmlStartNamespace.getComment());
        ResXmlEndNamespace end = getEnd();
        ResXmlEndNamespace end2 = resXmlStartNamespace.getEnd();
        end.setLineNumber(end2.getLineNumber());
        end.setComment(end2.getComment());
    }
}
