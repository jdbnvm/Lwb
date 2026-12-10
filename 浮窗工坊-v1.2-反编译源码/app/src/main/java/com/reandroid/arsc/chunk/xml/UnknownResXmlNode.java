package com.reandroid.arsc.chunk.xml;

import com.reandroid.arsc.chunk.Chunk;
import com.reandroid.arsc.chunk.UnknownChunk;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.refactor.ResourceMergeOption;
import com.reandroid.json.JSONException;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.xml.XMLNode;
import java.io.IOException;
import java.util.Iterator;
import kotlin.UShort;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class UnknownResXmlNode extends ResXmlNode {
    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    int autoSetLineNumber(int i) {
        return 0;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.xml.base.Node
    public int getLineNumber() {
        return 0;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public boolean isUnknown() {
        return true;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    void linkStringReferences() {
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void merge(ResXmlNode resXmlNode) {
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void mergeWithName(ResourceMergeOption resourceMergeOption, ResXmlNode resXmlNode) {
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    void onPreRemove() {
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.xml.base.XmlReader
    public void parse(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public void serialize(XmlSerializer xmlSerializer, boolean z) throws IOException {
    }

    @Override // com.reandroid.xml.base.Node
    public void setLineNumber(int i) {
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public XMLNode toXml(boolean z) {
        return null;
    }

    public UnknownResXmlNode(Chunk<?> chunk) {
        super(chunk);
    }

    public UnknownResXmlNode() {
        this(new UnknownChunk());
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    public Chunk<?> getChunk() {
        return (Chunk) getBaseBlock();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    Iterator<ResXmlEvent> getParserEvents() {
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode
    String nodeTypeName() {
        return JSON_node_type_unknown;
    }

    public String getHexBytes() {
        return HexUtil.toHexString(getBytes());
    }

    public void setHexBytes(String str) throws NumberFormatException {
        try {
            readBytes(new BlockReader(HexUtil.fromHexSting(str)));
        } catch (IOException e) {
            throw new NumberFormatException("Invalid chunk hex bytes:" + e.getMessage());
        }
    }

    /* JADX WARN: Type inference failed for: r1v2, types: [com.reandroid.arsc.header.HeaderBlock] */
    public int getChunkType() {
        return getChunk().getHeaderBlock().getType() & UShort.MAX_VALUE;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(JSON_node_type, nodeTypeName());
        jSONObject.put(JSON_type, getChunkType());
        jSONObject.put(JSON_value, getHexBytes());
        return jSONObject;
    }

    @Override // com.reandroid.arsc.chunk.xml.ResXmlNode, com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) throws NumberFormatException {
        if (!nodeTypeName().equals(jSONObject.optString(JSON_node_type, null))) {
            throw new JSONException("Expecting: " + nodeTypeName() + ", but found: " + jSONObject.optString(JSON_node_type, null));
        }
        if (jSONObject.has(JSON_value)) {
            setHexBytes(jSONObject.getString(JSON_value));
        }
    }
}
