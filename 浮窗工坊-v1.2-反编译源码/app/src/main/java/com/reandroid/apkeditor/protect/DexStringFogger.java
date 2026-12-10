package com.reandroid.apkeditor.protect;

import com.reandroid.dex.model.DexMethod;

/* loaded from: classes2.dex */
public class DexStringFogger extends DexConfuseTask {
    @Override // com.reandroid.apkeditor.protect.DexConfuseTask
    public boolean apply(DexMethod dexMethod) {
        return false;
    }

    @Override // com.reandroid.apkeditor.protect.DexConfuseTask
    public int confuseLevel() {
        return Integer.MAX_VALUE;
    }

    @Override // com.reandroid.apkeditor.protect.DexConfuseTask
    public boolean isEnabled(int i) {
        return false;
    }
}
