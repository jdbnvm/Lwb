package com.reandroid.dex.dexopt;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.ShortItem;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexFile;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.CompareUtil;
import org.antlr.stringtemplate.language.ASTExpr;

/* loaded from: classes2.dex */
public class ProfileClass extends ShortItem implements LinkableProfileItem, KeyReference, Comparable<ProfileClass>, JSONConvert<JSONObject> {
    public static final Creator<ProfileClass> CREATOR = new Creator() { // from class: com.reandroid.dex.dexopt.ProfileClass$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new ProfileClass();
        }
    };
    private int idx = -1;
    private boolean invalid;
    private TypeKey typeKey;

    @Override // com.reandroid.dex.key.KeyItem
    public TypeKey getKey() {
        return this.typeKey;
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        this.typeKey = (TypeKey) key;
    }

    public int getIdx() {
        return this.idx;
    }

    public void setIdx(int i) {
        this.idx = i;
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        TypeId typeId = (TypeId) dexFile.getItem(SectionType.TYPE_ID, getIdx());
        if (typeId != null) {
            setKey(typeId.getKey());
            this.invalid = false;
        } else {
            this.invalid = true;
        }
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        TypeId typeId = (TypeId) dexFile.getItem(SectionType.TYPE_ID, getKey());
        if (typeId != null) {
            setIdx(typeId.getIdx());
            this.invalid = false;
        } else {
            this.invalid = true;
        }
    }

    public boolean isInvalid() {
        return this.invalid;
    }

    @Override // java.lang.Comparable
    public int compareTo(ProfileClass profileClass) {
        if (profileClass == this) {
            return 0;
        }
        return CompareUtil.compare(getIdx(), profileClass.getIdx());
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("id", getIdx());
        TypeKey key = getKey();
        if (key != null) {
            jSONObject.put(ASTExpr.DEFAULT_MAP_KEY_NAME, key.getTypeName());
        }
        if (isInvalid()) {
            jSONObject.put("invalid", true);
        }
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setIdx(jSONObject.optInt("id"));
        setKey(TypeKey.create(jSONObject.optString(ASTExpr.DEFAULT_MAP_KEY_NAME)));
        this.invalid = jSONObject.optBoolean("invalid", false);
    }

    @Override // com.reandroid.arsc.item.ShortItem
    public String toString() {
        StringBuilder sb = new StringBuilder();
        if (isInvalid()) {
            sb.append("INVALID ");
        }
        sb.append(getIdx());
        TypeKey key = getKey();
        if (key != null) {
            sb.append(" [");
            sb.append(key);
            sb.append(']');
        }
        return sb.toString();
    }
}
