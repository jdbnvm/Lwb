package com.reandroid.dex.reference;

import com.reandroid.arsc.base.Block;
import com.reandroid.dex.p012id.IdItem;

/* loaded from: classes2.dex */
public interface IdReference<T extends IdItem> extends DexReference<T> {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.common.EditableItem
    default void editInternal(Block block) {
        IdItem idItem = (IdItem) getItem();
        if (idItem != null) {
            idItem.editInternal(block);
        }
    }

    default void checkNonNullItem(T t) {
        if (t == null) {
            throw new NullPointerException("Null item for: " + getSectionType().getName());
        }
    }

    default void checkNonNullItem(T t, int i) {
        if (t == null) {
            throw new NullPointerException("Null item (" + i + ")" + getSectionType().getName());
        }
    }
}
