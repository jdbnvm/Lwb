package com.reandroid.arsc.base;

import com.reandroid.arsc.base.Block;

/* loaded from: classes2.dex */
public interface BlockArrayCreator<T extends Block> extends BlockCreator<T> {
    default T[] newArrayInstance(int i) {
        throw new RuntimeException();
    }
}
