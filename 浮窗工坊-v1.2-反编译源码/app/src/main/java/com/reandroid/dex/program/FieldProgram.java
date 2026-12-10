package com.reandroid.dex.program;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import java.lang.annotation.ElementType;

/* loaded from: classes2.dex */
public interface FieldProgram extends MemberProgram {
    @Override // com.reandroid.dex.program.MemberProgram, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    FieldKey getKey();

    Key getStaticValue();

    default boolean isEnum() {
        return AccessFlag.ENUM.isSet(getAccessFlagsValue());
    }

    @Override // com.reandroid.dex.program.AccessibleProgram, com.reandroid.dex.program.AccessibleItem
    default ElementType getElementType() {
        return ElementType.FIELD;
    }

    default boolean isInstance() {
        return !isStatic();
    }
}
