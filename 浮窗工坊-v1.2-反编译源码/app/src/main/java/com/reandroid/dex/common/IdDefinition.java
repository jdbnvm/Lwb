package com.reandroid.dex.common;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.AccessibleProgram;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface IdDefinition<T extends IdItem> extends AccessibleProgram, IdUsageIterator {
    T getId();

    boolean isRemoved();

    @Override // com.reandroid.dex.common.IdUsageIterator
    default boolean uses(Key key) {
        if (key.equals(getKey())) {
            return false;
        }
        T id = getId();
        Iterator<IdItem> usedIds = usedIds();
        while (usedIds.hasNext()) {
            IdItem next = usedIds.next();
            Key key2 = next.getKey();
            if (key2 != null && !id.equals(next) && key2.uses(key)) {
                return true;
            }
        }
        return false;
    }
}
