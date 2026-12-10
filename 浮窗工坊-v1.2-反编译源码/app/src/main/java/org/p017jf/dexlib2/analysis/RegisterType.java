package org.p017jf.dexlib2.analysis;

import java.io.IOException;
import java.io.Writer;
import org.p017jf.util.ExceptionWithContext;

/* loaded from: classes3.dex */
public class RegisterType {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final byte BOOLEAN = 4;
    public static final byte BYTE = 5;
    public static final byte CHAR = 9;
    public static final byte INTEGER = 10;
    public static final byte LONG_LO = 12;
    public static final byte NULL = 2;
    public static final byte ONE = 3;
    public static final byte POS_BYTE = 6;
    public static final byte POS_SHORT = 8;
    public static final byte SHORT = 7;
    public static final byte UNINIT = 1;
    public static final byte UNKNOWN = 0;
    public final byte category;
    public final TypeProto type;
    public static final String[] CATEGORY_NAMES = {"Unknown", "Uninit", "Null", "One", "Boolean", "Byte", "PosByte", "Short", "PosShort", "Char", "Integer", "Float", "LongLo", "LongHi", "DoubleLo", "DoubleHi", "UninitRef", "UninitThis", "Reference", "Conflicted"};
    public static final byte FLOAT = 11;
    public static final byte LONG_HI = 13;
    public static final byte DOUBLE_LO = 14;
    public static final byte DOUBLE_HI = 15;
    public static final byte UNINIT_REF = 16;
    public static final byte UNINIT_THIS = 17;
    public static final byte REFERENCE = 18;
    public static final byte CONFLICTED = 19;
    protected static byte[][] mergeTable = {new byte[]{0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, FLOAT, 12, LONG_HI, DOUBLE_LO, DOUBLE_HI, UNINIT_REF, UNINIT_THIS, REFERENCE, CONFLICTED}, new byte[]{1, 1, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{2, CONFLICTED, 2, 4, 4, 5, 6, 7, 8, 9, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, REFERENCE, CONFLICTED}, new byte[]{3, CONFLICTED, 4, 3, 4, 5, 6, 7, 8, 9, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{4, CONFLICTED, 4, 4, 4, 5, 6, 7, 8, 9, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{5, CONFLICTED, 5, 5, 5, 5, 5, 7, 7, 10, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{6, CONFLICTED, 6, 6, 6, 5, 6, 7, 8, 9, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{7, CONFLICTED, 7, 7, 7, 7, 7, 7, 7, 10, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{8, CONFLICTED, 8, 8, 8, 7, 8, 7, 8, 9, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{9, CONFLICTED, 9, 9, 9, 10, 9, 10, 9, 9, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{10, CONFLICTED, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{FLOAT, CONFLICTED, FLOAT, FLOAT, FLOAT, FLOAT, FLOAT, FLOAT, FLOAT, FLOAT, 10, FLOAT, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{12, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, 12, CONFLICTED, 12, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{LONG_HI, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, LONG_HI, CONFLICTED, LONG_HI, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{DOUBLE_LO, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, 12, CONFLICTED, DOUBLE_LO, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{DOUBLE_HI, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, LONG_HI, CONFLICTED, DOUBLE_HI, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{UNINIT_REF, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}, new byte[]{UNINIT_THIS, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, UNINIT_THIS, CONFLICTED, CONFLICTED}, new byte[]{REFERENCE, CONFLICTED, REFERENCE, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, REFERENCE, CONFLICTED}, new byte[]{CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED, CONFLICTED}};
    public static final RegisterType UNKNOWN_TYPE = new RegisterType((byte) 0, null);
    public static final RegisterType UNINIT_TYPE = new RegisterType((byte) 1, null);
    public static final RegisterType NULL_TYPE = new RegisterType((byte) 2, null);
    public static final RegisterType ONE_TYPE = new RegisterType((byte) 3, null);
    public static final RegisterType BOOLEAN_TYPE = new RegisterType((byte) 4, null);
    public static final RegisterType BYTE_TYPE = new RegisterType((byte) 5, null);
    public static final RegisterType POS_BYTE_TYPE = new RegisterType((byte) 6, null);
    public static final RegisterType SHORT_TYPE = new RegisterType((byte) 7, null);
    public static final RegisterType POS_SHORT_TYPE = new RegisterType((byte) 8, null);
    public static final RegisterType CHAR_TYPE = new RegisterType((byte) 9, null);
    public static final RegisterType INTEGER_TYPE = new RegisterType((byte) 10, null);
    public static final RegisterType FLOAT_TYPE = new RegisterType(FLOAT, null);
    public static final RegisterType LONG_LO_TYPE = new RegisterType((byte) 12, null);
    public static final RegisterType LONG_HI_TYPE = new RegisterType(LONG_HI, null);
    public static final RegisterType DOUBLE_LO_TYPE = new RegisterType(DOUBLE_LO, null);
    public static final RegisterType DOUBLE_HI_TYPE = new RegisterType(DOUBLE_HI, null);
    public static final RegisterType CONFLICTED_TYPE = new RegisterType(CONFLICTED, null);

    private RegisterType(byte b, TypeProto typeProto) {
        this.category = b;
        this.type = typeProto;
    }

    public String toString() {
        return "(" + CATEGORY_NAMES[this.category] + (this.type == null ? "" : "," + this.type) + ")";
    }

    public void writeTo(Writer writer) throws IOException {
        writer.write(40);
        writer.write(CATEGORY_NAMES[this.category]);
        if (this.type != null) {
            writer.write(44);
            writer.write(this.type.getType());
        }
        writer.write(41);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            RegisterType registerType = (RegisterType) obj;
            byte b = this.category;
            if (b == registerType.category && b != 16 && b != 17) {
                TypeProto typeProto = this.type;
                if (typeProto != null) {
                    return typeProto.equals(registerType.type);
                }
                if (registerType.type == null) {
                    return true;
                }
            }
        }
        return false;
    }

    public int hashCode() {
        int i = this.category * 31;
        TypeProto typeProto = this.type;
        return i + (typeProto != null ? typeProto.hashCode() : 0);
    }

    public static RegisterType getWideRegisterType(CharSequence charSequence, boolean z) {
        char charAt = charSequence.charAt(0);
        if (charAt == 'D') {
            if (z) {
                return getRegisterType(DOUBLE_LO, (TypeProto) null);
            }
            return getRegisterType(DOUBLE_HI, (TypeProto) null);
        }
        if (charAt != 'J') {
            throw new ExceptionWithContext("Cannot use this method for narrow register type: %s", charSequence);
        }
        if (z) {
            return getRegisterType((byte) 12, (TypeProto) null);
        }
        return getRegisterType(LONG_HI, (TypeProto) null);
    }

    public static RegisterType getRegisterType(ClassPath classPath, CharSequence charSequence) {
        char charAt = charSequence.charAt(0);
        if (charAt == 'F') {
            return FLOAT_TYPE;
        }
        if (charAt != 'L') {
            if (charAt == 'S') {
                return SHORT_TYPE;
            }
            if (charAt == 'I') {
                return INTEGER_TYPE;
            }
            if (charAt == 'J') {
                return LONG_LO_TYPE;
            }
            if (charAt == 'Z') {
                return BOOLEAN_TYPE;
            }
            if (charAt != '[') {
                switch (charAt) {
                    case 'B':
                        return BYTE_TYPE;
                    case 'C':
                        return CHAR_TYPE;
                    case 'D':
                        return DOUBLE_LO_TYPE;
                    default:
                        throw new AnalysisException("Invalid type: " + ((Object) charSequence), new Object[0]);
                }
            }
        }
        return getRegisterType(REFERENCE, classPath.getClass(charSequence));
    }

    public static RegisterType getRegisterTypeForLiteral(int i) {
        if (i < -32768) {
            return INTEGER_TYPE;
        }
        if (i < -128) {
            return SHORT_TYPE;
        }
        if (i < 0) {
            return BYTE_TYPE;
        }
        if (i == 0) {
            return NULL_TYPE;
        }
        if (i == 1) {
            return ONE_TYPE;
        }
        if (i < 128) {
            return POS_BYTE_TYPE;
        }
        if (i < 32768) {
            return POS_SHORT_TYPE;
        }
        if (i < 65536) {
            return CHAR_TYPE;
        }
        return INTEGER_TYPE;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x003e, code lost:
    
        if (r1.equals(r4.type) == false) goto L23;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public RegisterType merge(RegisterType registerType) {
        TypeProto typeProto;
        if (!registerType.equals(this)) {
            byte[][] bArr = mergeTable;
            byte b = this.category;
            byte b2 = bArr[b][registerType.category];
            if (b2 == 18) {
                typeProto = this.type;
                if (typeProto != null) {
                    TypeProto typeProto2 = registerType.type;
                    if (typeProto2 != null) {
                        typeProto = typeProto.getCommonSuperclass(typeProto2);
                    }
                } else {
                    typeProto = registerType.type;
                }
            } else {
                if (b2 == 16 || b2 == 17) {
                    return b == 0 ? registerType : this;
                }
                typeProto = null;
            }
            if (typeProto != null) {
                if (!typeProto.equals(this.type)) {
                }
            }
            return getRegisterType(b2, typeProto);
        }
        return this;
    }

    public static RegisterType getRegisterType(byte b, TypeProto typeProto) {
        if (b != 19) {
            switch (b) {
                case 0:
                    return UNKNOWN_TYPE;
                case 1:
                    return UNINIT_TYPE;
                case 2:
                    return NULL_TYPE;
                case 3:
                    return ONE_TYPE;
                case 4:
                    return BOOLEAN_TYPE;
                case 5:
                    return BYTE_TYPE;
                case 6:
                    return POS_BYTE_TYPE;
                case 7:
                    return SHORT_TYPE;
                case 8:
                    return POS_SHORT_TYPE;
                case 9:
                    return CHAR_TYPE;
                case 10:
                    return INTEGER_TYPE;
                case 11:
                    return FLOAT_TYPE;
                case 12:
                    return LONG_LO_TYPE;
                case 13:
                    return LONG_HI_TYPE;
                case 14:
                    return DOUBLE_LO_TYPE;
                case 15:
                    return DOUBLE_HI_TYPE;
                default:
                    return new RegisterType(b, typeProto);
            }
        }
        return CONFLICTED_TYPE;
    }
}
