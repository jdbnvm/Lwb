package com.reandroid.dex.dexopt;

import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.model.DexFile;
import com.reandroid.json.JSONArray;
import com.reandroid.json.JSONConvert;
import com.reandroid.utils.CompareUtil;
import java.io.IOException;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class HotMethodRegionList extends SizedBlockList<HotMethodRegion> implements LinkableProfileItem, JSONConvert<JSONArray> {
    public HotMethodRegionList(IntegerReference integerReference) {
        super(integerReference, HotMethodRegion.CREATOR);
    }

    public boolean sort() {
        boolean sort = sort(CompareUtil.getComparableComparator());
        updateIdx();
        return sort;
    }

    public void removeInvalids() {
        removeIf(new Predicate() { // from class: com.reandroid.dex.dexopt.HotMethodRegionList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((HotMethodRegion) obj).isInvalid();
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
        sort();
    }

    @Override // com.reandroid.dex.dexopt.SizedBlockList, com.reandroid.arsc.base.Block
    protected void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        initIdx();
    }

    @Override // com.reandroid.dex.dexopt.SizedBlockList, com.reandroid.arsc.container.BlockList
    protected void onRefreshed() {
        super.onRefreshed();
        sort();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void initIdx() {
        int size = size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            HotMethodRegion hotMethodRegion = (HotMethodRegion) get(i2);
            i += hotMethodRegion.diffWithLastMethodDexIndex().get();
            hotMethodRegion.setIdx(i);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void updateIdx() {
        int size = size();
        int i = 0;
        int i2 = 0;
        while (i < size) {
            HotMethodRegion hotMethodRegion = (HotMethodRegion) get(i);
            int idx = hotMethodRegion.getIdx();
            hotMethodRegion.diffWithLastMethodDexIndex().set(idx - i2);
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
