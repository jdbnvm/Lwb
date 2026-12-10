package com.reandroid.dex.program;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.common.Modifier;
import java.lang.annotation.ElementType;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface AccessibleItem {
    int getAccessFlagsValue();

    ElementType getElementType();

    void setAccessFlagsValue(int i);

    default boolean isPublic() {
        return AccessFlag.PUBLIC.isSet(getAccessFlagsValue());
    }

    default boolean isPrivate() {
        return AccessFlag.PRIVATE.isSet(getAccessFlagsValue());
    }

    default boolean isInternal() {
        return (getAccessFlagsValue() & 7) == 0;
    }

    default boolean isStatic() {
        return AccessFlag.STATIC.isSet(getAccessFlagsValue());
    }

    default boolean isFinal() {
        return AccessFlag.FINAL.isSet(getAccessFlagsValue());
    }

    default boolean isProtected() {
        return AccessFlag.PROTECTED.isSet(getAccessFlagsValue());
    }

    default boolean isNative() {
        return AccessFlag.NATIVE.isSet(getAccessFlagsValue());
    }

    default boolean isSynthetic() {
        return AccessFlag.SYNTHETIC.isSet(getAccessFlagsValue());
    }

    default boolean isAbstract() {
        return AccessFlag.ABSTRACT.isSet(getAccessFlagsValue());
    }

    default Iterator<? extends Modifier> getModifiers() {
        return getAccessFlags();
    }

    default void addAccessFlag(AccessFlag accessFlag) {
        int accessFlagsValue = getAccessFlagsValue();
        int value = accessFlag.getValue();
        if ((value & 7) != 0) {
            accessFlagsValue &= -8;
        }
        setAccessFlagsValue(accessFlagsValue | value);
    }

    default Iterator<? extends Modifier> getAccessFlags() {
        return AccessFlag.valuesOf(getElementType(), getAccessFlagsValue());
    }

    default void removeAccessFlag(AccessFlag accessFlag) {
        setAccessFlagsValue(getAccessFlagsValue() & (~accessFlag.getValue()));
    }
}
