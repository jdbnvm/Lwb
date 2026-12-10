package com.reandroid.dex.program;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import java.lang.annotation.ElementType;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface MethodProgram extends MemberProgram {
    @Override // com.reandroid.dex.program.MemberProgram, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    MethodKey getKey();

    MethodParameter getParameter(int i);

    int getParameterRegistersCount();

    Iterator<? extends MethodParameter> getParameters();

    int getRegistersCount();

    @Override // com.reandroid.dex.program.AccessibleProgram, com.reandroid.dex.program.AccessibleItem
    default ElementType getElementType() {
        return ElementType.METHOD;
    }

    default int getParametersCount() {
        ProtoKey protoKey = getProtoKey();
        if (protoKey != null) {
            return protoKey.getParametersCount();
        }
        return 0;
    }

    default ProtoKey getProtoKey() {
        MethodKey key = getKey();
        if (key != null) {
            return key.getType();
        }
        return null;
    }

    default int getLocalRegistersCount() {
        return getRegistersCount() - getParameterRegistersCount();
    }

    default boolean isConstructor() {
        return AccessFlag.CONSTRUCTOR.isSet(getAccessFlagsValue());
    }

    default boolean isBridge() {
        return AccessFlag.BRIDGE.isSet(getAccessFlagsValue());
    }

    default boolean isDirect() {
        return isConstructor() || isStatic() || isPrivate();
    }

    default boolean isVirtual() {
        return !isDirect();
    }

    default boolean isVarArgs() {
        return AccessFlag.VARARGS.isSet(getAccessFlagsValue());
    }
}
