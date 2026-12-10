package com.reandroid.dex.model;

import com.reandroid.dex.p012id.ClassId;
import java.util.function.Function;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes2.dex */
public final /* synthetic */ class DexLayout$$ExternalSyntheticLambda0 implements Function {
    public final /* synthetic */ DexLayout f$0;

    public /* synthetic */ DexLayout$$ExternalSyntheticLambda0(DexLayout dexLayout) {
        this.f$0 = dexLayout;
    }

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        DexClass create;
        create = this.f$0.create((ClassId) obj);
        return create;
    }
}
