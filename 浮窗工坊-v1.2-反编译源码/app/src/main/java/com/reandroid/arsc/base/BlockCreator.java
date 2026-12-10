package com.reandroid.arsc.base;

import com.reandroid.arsc.base.Block;

/* loaded from: classes2.dex */
public interface BlockCreator<T extends Block> {
    T newInstance();
}
