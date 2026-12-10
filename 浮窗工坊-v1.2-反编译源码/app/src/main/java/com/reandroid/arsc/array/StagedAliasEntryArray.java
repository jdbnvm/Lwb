package com.reandroid.arsc.array;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockArray;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.arsc.p011io.BlockLoad;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.arsc.value.StagedAliasEntry;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class StagedAliasEntryArray extends BlockArray<StagedAliasEntry> implements BlockLoad, JSONConvert<JSONArray> {
    private final IntegerItem count;

    public StagedAliasEntryArray(IntegerItem integerItem) {
        this.count = integerItem;
        integerItem.setBlockLoad(this);
    }

    public boolean contains(StagedAliasEntry stagedAliasEntry) {
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            if (((StagedAliasEntry) it.next()).isEqual(stagedAliasEntry)) {
                return true;
            }
        }
        return false;
    }

    public StagedAliasEntry searchByStagedResId(int i) {
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            StagedAliasEntry stagedAliasEntry = (StagedAliasEntry) it.next();
            if (i == stagedAliasEntry.getStagedResId()) {
                return stagedAliasEntry;
            }
        }
        return null;
    }

    @Override // com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        updateCount();
    }

    @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
    public StagedAliasEntry newInstance() {
        return new StagedAliasEntry();
    }

    @Override // com.reandroid.arsc.p011io.BlockLoad
    public void onBlockLoaded(BlockReader blockReader, Block block) throws IOException {
        IntegerItem integerItem = this.count;
        if (block == integerItem) {
            setSize(integerItem.get());
        }
    }

    private void updateCount() {
        this.count.set(size());
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        if (size() == 0) {
            return null;
        }
        Iterator<T> it = iterator();
        JSONArray jSONArray = new JSONArray(size());
        while (it.hasNext()) {
            jSONArray.put(0, ((StagedAliasEntry) it.next()).toJson());
        }
        return jSONArray;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        clear();
        if (jSONArray != null) {
            int length = jSONArray.length();
            setSize(length);
            for (int i = 0; i < length; i++) {
                ((StagedAliasEntry) get(i)).fromJson(jSONArray.getJSONObject(i));
            }
        }
    }
}
