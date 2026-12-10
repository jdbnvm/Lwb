package org.p017jf.dexlib2.analysis;

import org.p017jf.dexlib2.AccessFlags;
import org.p017jf.dexlib2.analysis.util.TypeProtoUtils;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.util.MethodUtil;
import org.p017jf.dexlib2.util.TypeUtils;

/* loaded from: classes3.dex */
public class AnalyzedMethodUtil {
    public static boolean canAccess(TypeProto typeProto, Method method, boolean z, boolean z2, boolean z3) {
        if (z && MethodUtil.isPackagePrivate(method) && !TypeUtils.getPackage(method.getDefiningClass()).equals(TypeUtils.getPackage(typeProto.getType()))) {
            return false;
        }
        if (z2 && (method.getAccessFlags() & AccessFlags.PROTECTED.getValue()) != 0 && !TypeProtoUtils.extendsFrom(typeProto, method.getDefiningClass())) {
            return false;
        }
        if (z3) {
            return TypeUtils.canAccessClass(typeProto.getType(), typeProto.getClassPath().getClassDef(method.getDefiningClass()));
        }
        return true;
    }
}
