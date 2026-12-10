package com.reandroid.dex.dexopt;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.model.DexFile;
import com.reandroid.dex.p012id.MethodId;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import org.antlr.stringtemplate.language.ASTExpr;

/* loaded from: classes2.dex */
public class MethodBitmapElement implements LinkableProfileItem, KeyReference, JSONConvert<JSONObject> {
    private final BooleanBit postStartup;
    private final BooleanBit startup;

    public MethodBitmapElement(BooleanBit booleanBit, BooleanBit booleanBit2) {
        this.startup = booleanBit;
        this.postStartup = booleanBit2;
    }

    public int getIdx() {
        return this.startup.getIndex();
    }

    public void setIdx(int i) {
        MethodBitmap parentBitmap;
        if (i == getIdx() || (parentBitmap = getParentBitmap()) == null) {
            return;
        }
        parentBitmap.moveTo(this, i);
    }

    @Override // com.reandroid.dex.key.KeyItem
    public MethodKey getKey() {
        return (MethodKey) this.startup.getTag();
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        this.startup.setTag(key);
    }

    public BooleanBit startup() {
        return this.startup;
    }

    public BooleanBit postStartup() {
        return this.postStartup;
    }

    public boolean isStartup() {
        return this.startup.get();
    }

    public void setStartup(boolean z) {
        this.startup.set(z);
    }

    public boolean isPostStartup() {
        return this.postStartup.get();
    }

    public void setPostStartup(boolean z) {
        this.postStartup.set(z);
    }

    public int getFlags() {
        int flag = isStartup() ? MethodEncodingType.STARTUP.flag() : 0;
        return isPostStartup() ? flag | MethodEncodingType.POST_STARTUP.flag() : flag;
    }

    public void removeSelf() {
        MethodBitmap parentBitmap = getParentBitmap();
        if (parentBitmap != null) {
            parentBitmap.remove(this);
        }
    }

    public boolean isInvalid() {
        Boolean bool = (Boolean) this.postStartup.getTag();
        if (bool != null) {
            return bool.booleanValue();
        }
        return false;
    }

    private void setInvalid(boolean z) {
        this.postStartup.setTag(z ? Boolean.TRUE : null);
    }

    private MethodBitmap getParentBitmap() {
        return (MethodBitmap) this.startup.getParentInstance(MethodBitmap.class);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void link(DexFile dexFile) {
        MethodKey methodKey;
        boolean z;
        MethodId methodId = (MethodId) dexFile.getItem(SectionType.METHOD_ID, getIdx());
        if (methodId != null) {
            methodKey = methodId.getKey();
            z = false;
        } else {
            methodKey = null;
            z = true;
        }
        setKey(methodKey);
        setInvalid(z);
    }

    @Override // com.reandroid.dex.dexopt.LinkableProfileItem
    public void update(DexFile dexFile) {
        boolean z;
        MethodId methodId = (MethodId) dexFile.getItem(SectionType.METHOD_ID, getKey());
        if (methodId != null) {
            setIdx(methodId.getIdx());
            z = false;
        } else {
            z = true;
        }
        setInvalid(z);
    }

    @Override // com.reandroid.json.JSONConvert
    public JSONObject toJson() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("id", getIdx());
        if (isStartup()) {
            jSONObject.put("startup", true);
        }
        if (isPostStartup()) {
            jSONObject.put("post_startup", true);
        }
        MethodKey key = getKey();
        if (key != null) {
            jSONObject.put(ASTExpr.DEFAULT_MAP_KEY_NAME, key.toString());
        }
        if (isInvalid()) {
            jSONObject.put("invalid", true);
        }
        return jSONObject;
    }

    @Override // com.reandroid.json.JSONConvert
    public void fromJson(JSONObject jSONObject) {
        setKey(MethodKey.parse(jSONObject.optString(ASTExpr.DEFAULT_MAP_KEY_NAME)));
        setStartup(jSONObject.optBoolean("startup", false));
        setPostStartup(jSONObject.optBoolean("post_startup", false));
        setInvalid(jSONObject.optBoolean("invalid", false));
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && this.startup == ((MethodBitmapElement) obj).startup;
    }

    public int hashCode() {
        return getIdx();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        if (isInvalid()) {
            sb.append("INVALID ");
        }
        sb.append(getIdx());
        sb.append(" (");
        sb.append(isStartup());
        sb.append(", ");
        sb.append(isPostStartup());
        sb.append(")");
        MethodKey key = getKey();
        if (key != null) {
            sb.append(", ");
            sb.append(key);
        }
        return sb.toString();
    }
}
