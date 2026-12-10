package com.reandroid.dex.program;

import com.reandroid.dex.common.HiddenApiFlag;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.key.MemberKey;
import com.reandroid.utils.collection.CombiningIterator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface MemberProgram extends AccessibleProgram {
    default int getHiddenApiFlagsValue() {
        return 7;
    }

    MemberKey getKey();

    default void setHiddenApiFlagsValue(int i) {
    }

    default String getName() {
        MemberKey key = getKey();
        if (key != null) {
            return key.getName();
        }
        return null;
    }

    default Iterator<HiddenApiFlag> getHiddenApiFlags() {
        return HiddenApiFlag.valuesOf(getHiddenApiFlagsValue());
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    default Iterator<? extends Modifier> getModifiers() {
        return CombiningIterator.two(getAccessFlags(), getHiddenApiFlags());
    }
}
