package org.p017jf.dexlib2.analysis;

import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.immutable.reference.ImmutableFieldReference;
import org.p017jf.dexlib2.util.TypeUtils;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.StringUtils;

/* loaded from: classes3.dex */
public class ArrayProto implements TypeProto {
    private static final String BRACKETS = StringUtils.repeat("[", 256);
    protected final ClassPath classPath;
    protected final int dimensions;
    protected final String elementType;

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public boolean isInterface() {
        return false;
    }

    public ArrayProto(ClassPath classPath, String str) {
        this.classPath = classPath;
        int i = 0;
        while (str.charAt(i) == '[') {
            i++;
            if (i == str.length()) {
                throw new ExceptionWithContext("Invalid array type: %s", str);
            }
        }
        if (i == 0) {
            throw new ExceptionWithContext("Invalid array type: %s", str);
        }
        this.dimensions = i;
        this.elementType = str.substring(i);
    }

    public String toString() {
        return getType();
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public ClassPath getClassPath() {
        return this.classPath;
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public String getType() {
        return makeArrayType(this.elementType, this.dimensions);
    }

    public int getDimensions() {
        return this.dimensions;
    }

    public String getElementType() {
        return this.elementType;
    }

    public String getImmediateElementType() {
        int i = this.dimensions;
        String str = this.elementType;
        return i > 1 ? makeArrayType(str, i - 1) : str;
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public boolean implementsInterface(String str) {
        return str.equals("Ljava/lang/Cloneable;") || str.equals("Ljava/io/Serializable;");
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public String getSuperclass() {
        return "Ljava/lang/Object;";
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x0089, code lost:
    
        if (implementsInterface(r6.getType()) != false) goto L30;
     */
    @Override // org.p017jf.dexlib2.analysis.TypeProto
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public TypeProto getCommonSuperclass(TypeProto typeProto) {
        if (typeProto instanceof ArrayProto) {
            if (!TypeUtils.isPrimitiveType(getElementType())) {
                ArrayProto arrayProto = (ArrayProto) typeProto;
                if (!TypeUtils.isPrimitiveType(arrayProto.getElementType())) {
                    int i = this.dimensions;
                    int i2 = arrayProto.dimensions;
                    ClassPath classPath = this.classPath;
                    if (i == i2) {
                        TypeProto typeProto2 = classPath.getClass(this.elementType);
                        TypeProto typeProto3 = this.classPath.getClass(arrayProto.elementType);
                        TypeProto commonSuperclass = typeProto2.getCommonSuperclass(typeProto3);
                        if (typeProto2 != commonSuperclass) {
                            if (typeProto3 != commonSuperclass) {
                                return this.classPath.getClass(makeArrayType(commonSuperclass.getType(), this.dimensions));
                            }
                        }
                        return this;
                    }
                    return classPath.getClass(makeArrayType("Ljava/lang/Object;", Math.min(i, i2)));
                }
            }
            ArrayProto arrayProto2 = (ArrayProto) typeProto;
            if (this.dimensions != arrayProto2.dimensions || !getElementType().equals(arrayProto2.getElementType())) {
                return this.classPath.getClass("Ljava/lang/Object;");
            }
            return this;
        }
        if (typeProto instanceof ClassProto) {
            try {
                if (typeProto.isInterface()) {
                }
            } catch (UnresolvedClassException unused) {
            }
            return this.classPath.getClass("Ljava/lang/Object;");
        }
        return typeProto.getCommonSuperclass(this);
        return typeProto;
    }

    private static String makeArrayType(String str, int i) {
        return BRACKETS.substring(0, i) + str;
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public FieldReference getFieldByOffset(int i) {
        if (i == 8) {
            return new ImmutableFieldReference(getType(), "length", "int");
        }
        return null;
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public Method getMethodByVtableIndex(int i) {
        return this.classPath.getClass("Ljava/lang/Object;").getMethodByVtableIndex(i);
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public int findMethodIndexInVtable(MethodReference methodReference) {
        return this.classPath.getClass("Ljava/lang/Object;").findMethodIndexInVtable(methodReference);
    }
}
