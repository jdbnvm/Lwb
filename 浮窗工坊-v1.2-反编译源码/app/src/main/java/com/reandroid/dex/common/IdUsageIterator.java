package com.reandroid.dex.common;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.IterableIterator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface IdUsageIterator {
    Iterator<IdItem> usedIds();

    default Iterator<Key> usedKeys() {
        return new IterableIterator<IdItem, Key>(usedIds()) { // from class: com.reandroid.dex.common.IdUsageIterator.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<Key> iterator(IdItem idItem) {
                return idItem.getKey().contents();
            }
        };
    }

    default boolean uses(IdItem idItem) {
        return CollectionUtil.contains(usedIds(), idItem);
    }

    default boolean uses(Key key) {
        return CollectionUtil.contains(usedKeys(), key);
    }
}
