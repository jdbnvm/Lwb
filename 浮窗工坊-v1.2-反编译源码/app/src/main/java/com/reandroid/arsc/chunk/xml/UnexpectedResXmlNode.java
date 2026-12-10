package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.Chunk;
import com.reandroid.arsc.chunk.ChunkType;
import com.reandroid.arsc.item.ResXmlString;
import com.reandroid.json.JSONException;
import com.reandroid.json.JSONObject;

/* loaded from: classes2.dex */
public class UnexpectedResXmlNode extends UnknownResXmlNode {
    public UnexpectedResXmlNode(ChunkType chunkType) {
        super(m101of(chunkType));
    }

    @Override // com.reandroid.arsc.chunk.xml.UnknownResXmlNode, com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.xml.base.Node
    public int getLineNumber() {
        return getBaseXmlChunk().getLineNumber();
    }

    private BaseXmlChunk getBaseXmlChunk() {
        return (BaseXmlChunk) getChunk();
    }

    @Override // com.reandroid.arsc.chunk.xml.UnknownResXmlNode, com.reandroid.arsc.chunk.xml.ResXmlNode
    void linkStringReferences() {
        getBaseXmlChunk().linkStringReferences();
    }

    @Override // com.reandroid.arsc.chunk.xml.UnknownResXmlNode, com.reandroid.arsc.chunk.xml.ResXmlNode
    void onPreRemove() {
        getBaseXmlChunk().onPreRemove();
    }

    public String getString() {
        BaseXmlChunk baseXmlChunk = getBaseXmlChunk();
        return baseXmlChunk.getString(baseXmlChunk.getStringReference());
    }

    public void setString(String str) {
        getBaseXmlChunk().setString(str);
    }

    public String getUri() {
        return getBaseXmlChunk().getUri();
    }

    public void setUri(String str) {
        BaseXmlChunk baseXmlChunk = getBaseXmlChunk();
        ResXmlString orCreateString = baseXmlChunk.getOrCreateString(str);
        baseXmlChunk.setNamespaceReference(orCreateString != null ? orCreateString.getIndex() : -1);
    }

    public String getComment() {
        return getBaseXmlChunk().getComment();
    }

    public void setComment(String str) {
        getBaseXmlChunk().setComment(str);
    }

    @Override // com.reandroid.arsc.chunk.xml.UnknownResXmlNode, com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(JSON_node_type, nodeTypeName());
        jSONObject.put(JSON_type, getChunkType());
        jSONObject.put(JSON_comment, getComment());
        jSONObject.put(JSON_uri, getUri());
        jSONObject.put(JSON_value, getString());
        return jSONObject;
    }

    @Override // com.reandroid.arsc.chunk.xml.UnknownResXmlNode, com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) throws NumberFormatException {
        if (!nodeTypeName().equals(jSONObject.optString(JSON_node_type, null))) {
            throw new JSONException("Expecting: " + nodeTypeName() + ", but found: " + jSONObject.optString(JSON_node_type, null));
        }
        setComment(jSONObject.optString(JSON_comment, null));
        setUri(jSONObject.optString(JSON_uri, null));
        setString(jSONObject.optString(JSON_value, null));
    }

    public static boolean isSet(int i) {
        return isSet(ChunkType.get((short) i));
    }

    public static boolean isSet(ChunkType chunkType) {
        return chunkType == ChunkType.XML_END_ELEMENT || chunkType == ChunkType.XML_END_NAMESPACE || chunkType == ChunkType.XML_CDATA;
    }

    /* renamed from: of */
    private static Chunk<?> m101of(ChunkType chunkType) {
        if (chunkType == ChunkType.XML_END_ELEMENT) {
            return new ResXmlEndElement();
        }
        if (chunkType == ChunkType.XML_END_NAMESPACE) {
            return new ResXmlEndNamespace();
        }
        if (chunkType == ChunkType.XML_CDATA) {
            return new ResXmlTextChunk();
        }
        throw new RuntimeException("Invalid chunk type: " + chunkType);
    }
}
