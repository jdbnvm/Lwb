package com.reandroid.arsc.chunk;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.header.InfoHeader;
import com.reandroid.arsc.header.OverlayableHeader;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.xml.XMLUtil;
import java.io.IOException;
import java.util.Iterator;
import org.xmlpull.p020v1.XmlPullParser;
import org.xmlpull.p020v1.XmlPullParserException;
import org.xmlpull.p020v1.XmlSerializer;

/* loaded from: classes2.dex */
public class Overlayable extends Chunk<OverlayableHeader> implements Iterable<OverlayablePolicy>, JSONConvert<JSONObject> {
    private final BlockList<OverlayablePolicy> policyList;
    public static final String NAME_name = ObjectsUtil.m174of("name");
    public static final String NAME_actor = ObjectsUtil.m174of("actor");
    public static final String NAME_policies = ObjectsUtil.m174of("policies");
    public static final String TAG_overlayable = ObjectsUtil.m174of("overlayable");
    public static final String FILE_NAME_XML = ObjectsUtil.m174of("overlayable.xml");

    @Override // com.reandroid.arsc.chunk.Chunk
    protected void onChunkRefreshed() {
    }

    public Overlayable() {
        super(new OverlayableHeader(), 2);
        BlockList<OverlayablePolicy> blockList = new BlockList<>();
        this.policyList = blockList;
        addChild(blockList);
    }

    @Override // java.lang.Iterable
    public Iterator<OverlayablePolicy> iterator() {
        return this.policyList.iterator();
    }

    public OverlayablePolicy createNext() {
        OverlayablePolicy overlayablePolicy = new OverlayablePolicy();
        this.policyList.add(overlayablePolicy);
        return overlayablePolicy;
    }

    public OverlayablePolicy getByFlag(int i) {
        Iterator<OverlayablePolicy> it = iterator();
        while (it.hasNext()) {
            OverlayablePolicy next = it.next();
            if (i == next.getFlags()) {
                return next;
            }
        }
        return null;
    }

    public void addPolicy(OverlayablePolicy overlayablePolicy) {
        this.policyList.add(overlayablePolicy);
    }

    public String getName() {
        return getHeaderBlock().getName().get();
    }

    public void setName(String str) {
        getHeaderBlock().getName().set(str);
    }

    public String getActor() {
        return getHeaderBlock().getActor().get();
    }

    public void setActor(String str) {
        getHeaderBlock().getActor().set(str);
    }

    @Override // com.reandroid.arsc.chunk.Chunk, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        InfoHeader readHeaderBlock = blockReader.readHeaderBlock();
        checkInvalidChunk(readHeaderBlock);
        int chunkSize = readHeaderBlock.getChunkSize();
        BlockReader create = blockReader.create(chunkSize);
        getHeaderBlock().readBytes(create);
        readOverlayablePolicies(create);
        blockReader.offset(chunkSize);
        create.close();
        onChunkLoaded();
    }

    private void readOverlayablePolicies(BlockReader blockReader) throws IOException {
        InfoHeader readHeaderBlock = blockReader.readHeaderBlock();
        BlockList<OverlayablePolicy> blockList = this.policyList;
        while (readHeaderBlock != null && readHeaderBlock.getChunkType() == ChunkType.OVERLAYABLE_POLICY) {
            OverlayablePolicy overlayablePolicy = new OverlayablePolicy();
            blockList.add(overlayablePolicy);
            overlayablePolicy.readBytes(blockReader);
            readHeaderBlock = blockReader.readHeaderBlock();
        }
    }

    public void parse(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        XMLUtil.ensureStartTag(xmlPullParser);
        String str = TAG_overlayable;
        if (!str.equals(xmlPullParser.getName())) {
            throw new XmlPullParserException("Expecting tag '" + str + "', but found '" + xmlPullParser.getName() + "'");
        }
        setName(xmlPullParser.getAttributeValue(null, NAME_name));
        setActor(xmlPullParser.getAttributeValue(null, NAME_actor));
        xmlPullParser.next();
        XMLUtil.ensureTag(xmlPullParser);
        while (xmlPullParser.getEventType() != 3 && xmlPullParser.getEventType() != 1) {
            createNext().parse(xmlPullParser);
            XMLUtil.ensureTag(xmlPullParser);
        }
        if (xmlPullParser.getEventType() == 3) {
            xmlPullParser.next();
            XMLUtil.ensureTag(xmlPullParser);
        }
    }

    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.startTag(null, TAG_overlayable);
        String name = getName();
        if (!StringsUtil.isEmpty(name)) {
            xmlSerializer.attribute(null, NAME_name, name);
        }
        String actor = getActor();
        if (!StringsUtil.isEmpty(actor)) {
            xmlSerializer.attribute(null, NAME_actor, actor);
        }
        Iterator<OverlayablePolicy> it = iterator();
        while (it.hasNext()) {
            it.next().serialize(xmlSerializer);
        }
        xmlSerializer.endTag(null, TAG_overlayable);
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(NAME_name, getName());
        jSONObject.put(NAME_actor, getActor());
        JSONArray jSONArray = new JSONArray();
        Iterator<OverlayablePolicy> it = iterator();
        while (it.hasNext()) {
            jSONArray.put(it.next().toJson());
        }
        jSONObject.put(NAME_policies, jSONArray);
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setName(jSONObject.optString(NAME_name, null));
        setActor(jSONObject.optString(NAME_actor, null));
        JSONArray jSONArray = jSONObject.getJSONArray(NAME_policies);
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            createNext().fromJson(jSONArray.getJSONObject(i));
        }
    }

    public void merge(Overlayable overlayable) {
        if (overlayable == null || overlayable == this) {
            return;
        }
        setName(overlayable.getName());
        setActor(overlayable.getActor());
        Iterator<OverlayablePolicy> it = overlayable.iterator();
        while (it.hasNext()) {
            OverlayablePolicy next = it.next();
            OverlayablePolicy byFlag = getByFlag(next.getFlags());
            if (byFlag == null) {
                byFlag = createNext();
            }
            byFlag.merge(next);
        }
    }

    @Override // com.reandroid.arsc.chunk.Chunk
    public String toString() {
        return "name='" + getName() + "', actor='" + getActor() + "', policies=" + this.policyList.size();
    }
}
