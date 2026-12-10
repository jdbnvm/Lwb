package com.reandroid.dex.dexopt;

import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.model.DexFile;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.HexUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class DexProfileData extends FixedBlockContainer implements ProfileData {
    private boolean initialized;

    public abstract ProfileClassList classList();

    public abstract long getChecksum();

    public abstract HotMethodRegionList hotMethodList();

    public abstract MethodBitmap methodBitmap();

    public abstract void setChecksum(long j);

    public DexProfileData(int i) {
        super(i);
    }

    @Override // com.reandroid.dex.dexopt.ProfileData
    public boolean isInitialized() {
        return this.initialized;
    }

    @Override // com.reandroid.dex.dexopt.ProfileData
    public void setInitialized(boolean z) {
        this.initialized = z;
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        setInitialized(true);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        hotMethodList().link(dexFile);
        classList().link(dexFile);
        methodBitmap().link(dexFile);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        hotMethodList().update(dexFile);
        classList().update(dexFile);
        methodBitmap().update(dexFile, isInitialized());
        setInitialized(true);
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("name", getName());
        jSONObject.put("checksum", getChecksum());
        jSONObject.put("hot_methods", hotMethodList().toJson());
        jSONObject.put("classes", classList().toJson());
        jSONObject.put("method_ids", methodBitmap().size());
        jSONObject.put("method_bitmap", methodBitmap().toJson());
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setName(jSONObject.getString("name"));
        setChecksum(jSONObject.getLong("checksum"));
        hotMethodList().fromJson(jSONObject.optJSONArray("hot_methods"));
        classList().fromJson(jSONObject.optJSONArray("classes"));
        methodBitmap().setSize(jSONObject.getInt("method_ids"));
        methodBitmap().fromJson(jSONObject.optJSONArray("method_bitmap"));
        setInitialized(true);
    }

    public String toString() {
        return "name=" + getName() + ", checksum=" + HexUtil.toHex(getChecksum(), 8) + ", methodList=" + hotMethodList() + ", classList=" + classList() + ", bitmap=" + methodBitmap();
    }
}
