package com.reandroid.arsc.chunk;

import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.header.OverlayablePolicyHeader;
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
public class OverlayablePolicy extends Chunk<OverlayablePolicyHeader> implements Iterable<PolicyItem>, JSONConvert<JSONObject> {
    public static final String NAME_flags = "flags";
    public static final String NAME_references = "references";
    private final CountedBlockList<PolicyItem> itemList;
    private static final Creator<PolicyItem> CREATOR = new Creator() { // from class: com.reandroid.arsc.chunk.OverlayablePolicy$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new PolicyItem();
        }
    };
    public static final String TAG_policy = ObjectsUtil.m174of("policy");

    @Override // com.reandroid.arsc.chunk.Chunk
    protected void onChunkRefreshed() {
    }

    public OverlayablePolicy() {
        super(new OverlayablePolicyHeader(), 1);
        CountedBlockList<PolicyItem> countedBlockList = new CountedBlockList<>(CREATOR, ((OverlayablePolicyHeader) getHeaderBlock()).getEntryCount());
        this.itemList = countedBlockList;
        addChild(countedBlockList);
    }

    public PolicyItem get(int i) {
        return getItemList().get(i);
    }

    public void add(PolicyItem policyItem) {
        getItemList().add(policyItem);
    }

    public PolicyItem createNext() {
        return getItemList().createNext();
    }

    @Override // java.lang.Iterable
    public Iterator<PolicyItem> iterator() {
        return this.itemList.iterator();
    }

    @Override // com.reandroid.arsc.base.Block
    public boolean isNull() {
        return getReferenceCount() == 0;
    }

    public int getReferenceCount() {
        return this.itemList.size();
    }

    public int getFlags() {
        return getHeaderBlock().getFlags().get();
    }

    public void setFlags(int i) {
        getHeaderBlock().getFlags().set(i);
    }

    public void setFlags(PolicyFlag[] policyFlagArr) {
        setFlags(PolicyFlag.sum(policyFlagArr));
    }

    public void addFlag(PolicyFlag policyFlag) {
        setFlags(getFlags() | (policyFlag == null ? 0 : policyFlag.flag()));
    }

    public PolicyFlag[] getPolicyFlags() {
        return PolicyFlag.valuesOf(getFlags());
    }

    public CountedBlockList<PolicyItem> getItemList() {
        return this.itemList;
    }

    public void parse(XmlPullParser xmlPullParser) throws IOException, XmlPullParserException {
        if (xmlPullParser.getEventType() != 2) {
            throw new XmlPullParserException("Parser not in START_TAG event: " + xmlPullParser.getEventType());
        }
        String str = TAG_policy;
        if (!str.equals(xmlPullParser.getName())) {
            throw new XmlPullParserException("Expecting tag '" + str + "', but found '" + xmlPullParser.getName() + "'");
        }
        setFlags(PolicyFlag.parse(xmlPullParser));
        xmlPullParser.next();
        XMLUtil.ensureTag(xmlPullParser);
        while (xmlPullParser.getEventType() != 3 && xmlPullParser.getEventType() != 1) {
            createNext().parse(xmlPullParser);
            XMLUtil.ensureTag(xmlPullParser);
        }
        if (xmlPullParser.getEventType() == 3) {
            xmlPullParser.next();
        }
    }

    public void serialize(XmlSerializer xmlSerializer) throws IOException {
        xmlSerializer.startTag(null, TAG_policy);
        String policyFlag = PolicyFlag.toString(getPolicyFlags());
        if (!StringsUtil.isEmpty(policyFlag)) {
            xmlSerializer.attribute(null, ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY, policyFlag);
        }
        Iterator<PolicyItem> it = iterator();
        while (it.hasNext()) {
            it.next().serialize(xmlSerializer);
        }
        xmlSerializer.endTag(null, TAG_policy);
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(NAME_flags, getFlags());
        JSONArray jSONArray = new JSONArray();
        Iterator<PolicyItem> it = iterator();
        while (it.hasNext()) {
            jSONArray.put(it.next().get());
        }
        jSONObject.put(NAME_references, jSONArray);
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setFlags(jSONObject.getInt(NAME_flags));
        JSONArray jSONArray = jSONObject.getJSONArray(NAME_references);
        int length = jSONArray.length();
        CountedBlockList<PolicyItem> itemList = getItemList();
        itemList.setSize(length);
        for (int i = 0; i < length; i++) {
            itemList.get(i).set(jSONArray.getInt(i));
        }
    }

    public void merge(OverlayablePolicy overlayablePolicy) {
        if (overlayablePolicy == null || overlayablePolicy == this) {
            return;
        }
        setFlags(getFlags() | overlayablePolicy.getFlags());
        CountedBlockList<PolicyItem> itemList = getItemList();
        Iterator<PolicyItem> it = overlayablePolicy.getItemList().iterator();
        while (it.hasNext()) {
            PolicyItem next = it.next();
            if (!itemList.contains(next)) {
                PolicyItem policyItem = new PolicyItem();
                policyItem.set(next.get());
                itemList.add(policyItem);
            }
        }
    }

    @Override // com.reandroid.arsc.chunk.Chunk
    public String toString() {
        return getClass().getSimpleName() + ": flags=" + PolicyFlag.toString(getPolicyFlags()) + "', count=" + getReferenceCount();
    }
}
