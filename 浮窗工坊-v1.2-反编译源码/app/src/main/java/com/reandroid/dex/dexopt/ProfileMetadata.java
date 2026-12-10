package com.reandroid.dex.dexopt;

import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.item.StringReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.model.DexFile;
import com.reandroid.json.JSONObject;
import java.io.IOException;

/* loaded from: classes2.dex */
public abstract class ProfileMetadata extends FixedBlockContainer implements ProfileData {
    private boolean initialized;

    public abstract ProfileClassList classList();

    public abstract StringReference name();

    public ProfileMetadata(int i) {
        super(i);
    }

    @Override // com.reandroid.dex.dexopt.ProfileData
    public String getName() {
        return name().get();
    }

    @Override // com.reandroid.dex.dexopt.ProfileData
    public void setName(String str) {
        name().set(str);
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
        classList().link(dexFile);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        classList().update(dexFile);
        setInitialized(true);
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("name", getName());
        jSONObject.put("classes", classList().toJson());
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        name().set(jSONObject.getString("name"));
        classList().fromJson(jSONObject.optJSONArray("classes"));
        setInitialized(true);
    }

    public String toString() {
        return "name=" + getName() + ", classes=" + classList();
    }
}
