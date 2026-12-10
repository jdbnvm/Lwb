package com.reandroid.dex.model;

/* loaded from: classes2.dex */
public abstract class DexCode extends Dex {
    public abstract DexMethod getDexMethod();

    public DexClass getDexClass() {
        return getDexMethod().getDexClass();
    }

    @Override // com.reandroid.dex.model.Dex
    public DexClassRepository getClassRepository() {
        return getDexMethod().getClassRepository();
    }
}
