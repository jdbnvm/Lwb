package com.reandroid.arsc.base;

import com.reandroid.arsc.base.Block;

/* loaded from: classes2.dex */
public interface Creator<T extends Block> extends BlockCreator<T> {
    @Override // com.reandroid.arsc.base.BlockCreator
    T newInstance();

    default T newInstanceAt(int i) {
        return newInstance();
    }
}
