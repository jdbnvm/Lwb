package com.reandroid.dex.model;

import com.reandroid.dex.ins.ExceptionHandler;
import java.util.function.Function;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes2.dex */
public final /* synthetic */ class DexTry$$ExternalSyntheticLambda1 implements Function {
    public final /* synthetic */ DexTry f$0;

    public /* synthetic */ DexTry$$ExternalSyntheticLambda1(DexTry dexTry) {
        this.f$0 = dexTry;
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        return this.f$0.create((ExceptionHandler) obj);
    }
}
