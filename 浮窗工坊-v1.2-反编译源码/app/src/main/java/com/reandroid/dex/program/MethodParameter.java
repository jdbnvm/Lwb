package com.reandroid.dex.program;

import com.reandroid.dex.key.TypeKey;
import java.lang.annotation.ElementType;

/* loaded from: classes2.dex */
public interface MethodParameter extends ProgramElement {
    String getDebugName();

    int getDefinitionIndex();

    @Override // com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    TypeKey getKey();

    int getRegister();

    void setDebugName(String str);

    @Override // com.reandroid.dex.program.ProgramElement
    default ElementType getElementType() {
        return ElementType.PARAMETER;
    }
}
