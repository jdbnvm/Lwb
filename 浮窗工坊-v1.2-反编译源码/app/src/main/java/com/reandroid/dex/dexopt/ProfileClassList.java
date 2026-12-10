package com.reandroid.dex.dexopt;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.model.DexFile;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.utils.CompareUtil;
import java.io.IOException;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ProfileClassList extends CountedBlockList<ProfileClass> implements LinkableProfileItem, JSONConvert<JSONArray> {
    public ProfileClassList(IntegerReference integerReference) {
        super(ProfileClass.CREATOR, integerReference);
    }

    public void removeInvalids() {
        removeIf(new Predicate() { // from class: com.reandroid.dex.dexopt.ProfileClassList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((ProfileClass) obj).isInvalid();
            }
        });
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        LinkableProfileItem.linkAll(dexFile, iterator());
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        LinkableProfileItem.updateAll(dexFile, iterator());
        removeInvalids();
    }

    public boolean sort() {
        boolean sort = sort(CompareUtil.getComparableComparator());
        updateIdx();
        return sort;
    }

    @Override // com.reandroid.arsc.container.CountedBlockList, com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        initIdx();
    }

    @Override // com.reandroid.arsc.container.CountedBlockList, com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        sort();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void initIdx() {
        int size = size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            ProfileClass profileClass = (ProfileClass) get(i2);
            i += profileClass.get();
            profileClass.setIdx(i);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void updateIdx() {
        int size = size();
        int i = 0;
        int i2 = 0;
        while (i < size) {
            ProfileClass profileClass = (ProfileClass) get(i);
            int idx = profileClass.getIdx();
            profileClass.set(idx - i2);
            i++;
            i2 = idx;
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.json.JSONConvert
    public JSONArray toJson() {
        return BlockList.toJsonArray(this);
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONArray jSONArray) {
        BlockList.fromJsonArray(this, jSONArray);
        sort();
    }
}
