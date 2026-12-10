package com.reandroid.dex.dexopt;

import com.reandroid.json.JSONConvert;
import com.reandroid.json.JSONObject;
import com.reandroid.utils.ObjectsUtil;

/* loaded from: classes2.dex */
public interface ProfileData extends LinkableProfileItem, JSONConvert<JSONObject> {
    String getName();

    boolean isInitialized();

    void setInitialized(boolean z);

    void setName(String str);

    default boolean equalsName(String str) {
        return ObjectsUtil.equals(getName(), str);
    }
}
