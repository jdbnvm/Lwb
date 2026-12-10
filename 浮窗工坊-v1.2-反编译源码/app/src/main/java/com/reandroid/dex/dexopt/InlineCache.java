package com.reandroid.dex.dexopt;

import androidx.savedstate.serialization.ClassDiscriminatorModeKt;
import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.BlockList;
import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.arsc.item.ByteItem;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.ShortItem;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.model.DexFile;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import java.io.IOException;

/* loaded from: classes2.dex */
public class InlineCache extends FixedBlockContainer implements LinkableProfileItem, JSONConvert<JSONObject> {
    public static final Creator<InlineCache> CREATOR = new Creator() { // from class: com.reandroid.dex.dexopt.InlineCache$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new InlineCache();
        }
    };
    private final IntegerReference dexPc;
    private final IntegerReference dexPcMapSize;
    private final BlockList<InlineCachePcMap> pcMapList;

    public InlineCache() {
        super(3);
        ShortItem shortItem = new ShortItem();
        this.dexPc = shortItem;
        final ByteItem byteItem = new ByteItem();
        this.dexPcMapSize = byteItem;
        SizedBlockList sizedBlockList = new SizedBlockList(new IntegerReference() { // from class: com.reandroid.dex.dexopt.InlineCache.1
            @Override // com.reandroid.arsc.item.IntegerReference
            public int get() {
                int i = byteItem.get();
                if (MethodEncodingType.isPcMapSize(i)) {
                    return i;
                }
                return 0;
            }

            @Override // com.reandroid.arsc.item.IntegerReference
            public void set(int i) {
                byteItem.set(i);
            }

            public String toString() {
                return Integer.toString(get());
            }
        }, InlineCachePcMap.CREATOR);
        this.pcMapList = sizedBlockList;
        addChild(0, shortItem);
        addChild(1, byteItem);
        addChild(2, sizedBlockList);
    }

    public IntegerReference dexPc() {
        return this.dexPc;
    }

    public BlockList<InlineCachePcMap> pcMapList() {
        return this.pcMapList;
    }

    public MethodEncodingType getEncodingType() {
        return MethodEncodingType.valueOf(this.dexPcMapSize.get());
    }

    public void setEncodingType(MethodEncodingType methodEncodingType) {
        if (methodEncodingType != null) {
            this.dexPcMapSize.set(methodEncodingType.flag());
        }
    }

    @Override // com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        LinkableProfileItem.linkAll(dexFile, this.pcMapList.iterator());
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        LinkableProfileItem.updateAll(dexFile, this.pcMapList.iterator());
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("pc", dexPc().get());
        MethodEncodingType encodingType = getEncodingType();
        if (encodingType != null) {
            jSONObject.put(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY, encodingType.name());
        }
        jSONObject.put("pc_maps", BlockList.toJsonArray(pcMapList()));
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        dexPc().set(jSONObject.getInt("pc"));
        setEncodingType(MethodEncodingType.valueOf(jSONObject.optString(ClassDiscriminatorModeKt.CLASS_DISCRIMINATOR_KEY)));
        BlockList.fromJsonArray(pcMapList(), jSONObject.optJSONArray("pc_maps"));
    }

    public String toString() {
        return "InlineCache{dexPc=" + this.dexPc + "type=" + getEncodingType() + ", pcMapList=" + this.pcMapList + '}';
    }
}
