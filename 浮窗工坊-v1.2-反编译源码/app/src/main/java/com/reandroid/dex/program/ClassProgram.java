package com.reandroid.dex.program;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.CombiningIterator;
import java.lang.annotation.ElementType;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface ClassProgram extends AccessibleProgram {
    Iterator<? extends MethodProgram> getDirectMethods();

    Iterator<? extends FieldProgram> getInstanceFields();

    TypeListKey getInterfacesKey();

    @Override // com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    TypeKey getKey();

    String getSourceFileName();

    Iterator<? extends FieldProgram> getStaticFields();

    TypeKey getSuperClassKey();

    Iterator<? extends MethodProgram> getVirtualMethods();

    default Iterator<? extends FieldProgram> declaredFields() {
        return CombiningIterator.two(getStaticFields(), getInstanceFields());
    }

    @Deprecated
    default Iterator<? extends FieldProgram> getDeclaredFields() {
        return declaredFields();
    }

    default int getStaticFieldsCount() {
        return CollectionUtil.count(getStaticFields());
    }

    default int getInstanceFieldsCount() {
        return CollectionUtil.count(getInstanceFields());
    }

    default int getDeclaredFieldsCount() {
        return getStaticFieldsCount() + getInstanceFieldsCount();
    }

    default boolean hasStaticFields() {
        return getStaticFields().hasNext();
    }

    default boolean hasInstanceFields() {
        return getInstanceFields().hasNext();
    }

    default boolean hasDeclaredFields() {
        return hasStaticFields() || hasInstanceFields();
    }

    default Iterator<? extends MethodProgram> declaredMethods() {
        return CombiningIterator.two(getDirectMethods(), getVirtualMethods());
    }

    @Deprecated
    default Iterator<? extends MethodProgram> getDeclaredMethods() {
        return declaredMethods();
    }

    default int getDirectMethodsCount() {
        return CollectionUtil.count(getDirectMethods());
    }

    default int getVirtualMethodsCount() {
        return CollectionUtil.count(getVirtualMethods());
    }

    default int getDeclaredMethodsCount() {
        return getDirectMethodsCount() + getVirtualMethodsCount();
    }

    default boolean hasDirectMethods() {
        return getDirectMethods().hasNext();
    }

    default boolean hasVirtualMethods() {
        return getVirtualMethods().hasNext();
    }

    default boolean hasDeclaredMethods() {
        return hasDirectMethods() || hasVirtualMethods();
    }

    @Override // com.reandroid.dex.program.AccessibleProgram, com.reandroid.dex.program.AccessibleItem
    default ElementType getElementType() {
        return ElementType.TYPE;
    }

    default boolean isInterface() {
        return AccessFlag.INTERFACE.isSet(getAccessFlagsValue());
    }

    default boolean isEnum() {
        return AccessFlag.ENUM.isSet(getAccessFlagsValue());
    }

    default boolean isAnnotation() {
        return AccessFlag.ANNOTATION.isSet(getAccessFlagsValue());
    }
}
