package com.reandroid.dex.common;

import com.reandroid.arsc.base.Block;

/* loaded from: classes2.dex */
public interface EditableItem {
    default void edit() {
    }

    void editInternal(Block block);
}
