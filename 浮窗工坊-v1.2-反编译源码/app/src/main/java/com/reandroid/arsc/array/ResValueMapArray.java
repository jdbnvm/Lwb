package com.reandroid.arsc.array;

import com.reandroid.arsc.value.ResValueMap;

/* loaded from: classes2.dex */
public class ResValueMapArray extends CompoundItemArray<ResValueMap> {
    @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
    public ResValueMap newInstance() {
        return new ResValueMap();
    }
}
