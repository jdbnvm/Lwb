package org.p017jf.dexlib2.analysis;

import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;

/* loaded from: classes3.dex */
public interface TypeProto {
    int findMethodIndexInVtable(MethodReference methodReference);

    ClassPath getClassPath();

    TypeProto getCommonSuperclass(TypeProto typeProto);

    FieldReference getFieldByOffset(int i);

    Method getMethodByVtableIndex(int i);

    String getSuperclass();

    String getType();

    boolean implementsInterface(String str);

    boolean isInterface();
}
