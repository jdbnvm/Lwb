package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.item.ByteItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.model.DexFile;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import java.io.IOException;

/* loaded from: classes2.dex */
public class InlineCachePcMap extends FixedBlockContainer implements LinkableProfileItem, JSONConvert<JSONObject> {
    public static final Creator<InlineCachePcMap> CREATOR = new Creator() { // from class: com.reandroid.dex.dexopt.InlineCachePcMap$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new InlineCachePcMap();
        }
    };
    private final ProfileClassList classList;
    private final IntegerReference profileIndex;

    public InlineCachePcMap() {
        super(3);
        ByteItem byteItem = new ByteItem();
        this.profileIndex = byteItem;
        ByteItem byteItem2 = new ByteItem();
        ProfileClassList profileClassList = new ProfileClassList(byteItem2);
        this.classList = profileClassList;
        addChild(0, byteItem);
        addChild(1, byteItem2);
        addChild(2, profileClassList);
    }

    public IntegerReference profileIndex() {
        return this.profileIndex;
    }

    public ProfileClassList classList() {
        return this.classList;
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        classList().link(dexFile);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        classList().update(dexFile);
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("profile_index", profileIndex().get());
        jSONObject.put("classes", classList().toJson());
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        profileIndex().set(jSONObject.getInt("profile_index"));
        classList().fromJson(jSONObject.optJSONArray("classes"));
    }

    public String toString() {
        return "InlineCachePcMap{profileIndex=" + this.profileIndex + ", classList=" + this.classList + '}';
    }
}
