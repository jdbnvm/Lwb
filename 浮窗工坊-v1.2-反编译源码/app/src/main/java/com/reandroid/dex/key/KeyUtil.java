package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class KeyUtil {
    public static final String ANY_NAME = ObjectsUtil.m174of("*");

    public static boolean matches(String str, String str2) {
        if (str == null) {
            if (str2 == null) {
                return true;
            }
            return str2.equals(ANY_NAME);
        }
        if (str2 == null) {
            return false;
        }
        if (!str.equals(str2)) {
            String str3 = ANY_NAME;
            if (!str.equals(str3) && !str2.equals(str3)) {
                return false;
            }
        }
        return true;
    }

    public static Key readKey(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        SmaliDirective parse = SmaliDirective.parse(smaliReader, false);
        if (parse != null) {
            if (parse == SmaliDirective.SUB_ANNOTATION) {
                return AnnotationItemKey.read(smaliReader);
            }
            if (parse == SmaliDirective.ENUM) {
                return EnumKey.read(smaliReader);
            }
            throw new SmaliParseException("Unexpected directive", smaliReader);
        }
        char ascii = smaliReader.getASCII(smaliReader.position());
        if (ascii == '{') {
            return ArrayValueKey.read(smaliReader);
        }
        if (ascii == '\"') {
            return StringKey.read(smaliReader);
        }
        if (ascii == '(') {
            return ProtoKey.read(smaliReader);
        }
        if (ascii == 'n') {
            return NullValueKey.read(smaliReader);
        }
        PrimitiveKey readSafe = PrimitiveKey.readSafe(smaliReader);
        if (readSafe != null) {
            return readSafe;
        }
        MethodHandleKey read = MethodHandleKey.read(smaliReader);
        if (read != null) {
            return read;
        }
        TypeKey primitiveType = TypeKey.primitiveType(ascii);
        if (primitiveType != null) {
            smaliReader.readASCII();
            return primitiveType;
        }
        if (ascii == 'L' || ascii == '[') {
            TypeKey read2 = TypeKey.read(smaliReader);
            if (smaliReader.finished() || smaliReader.get() != 45) {
                return read2;
            }
            smaliReader.readASCII();
            SmaliParseException.expect(smaliReader, Typography.greater);
            smaliReader.skipWhitespacesOrComment();
            StringKey readSimpleName = StringKey.readSimpleName(smaliReader);
            smaliReader.skipWhitespacesOrComment();
            if (SmaliParseException.expect(smaliReader, '(', ':') == '(') {
                smaliReader.skip(-1);
                return MethodKey.create(read2, readSimpleName, ProtoKey.read(smaliReader));
            }
            return FieldKey.create(read2, readSimpleName, TypeKey.read(smaliReader));
        }
        throw new SmaliParseException("Unrecognized value", smaliReader);
    }

    public static TypeKey getReturnTypeForValue(Key key) {
        return getReturnTypeForValue(key, 0);
    }

    private static TypeKey getReturnTypeForValue(Key key, int i) {
        if (key instanceof StringKey) {
            return TypeKey.STRING.setArrayDimension(i);
        }
        if (key instanceof TypeKey) {
            return TypeKey.CLASS.setArrayDimension(i);
        }
        if (key instanceof PrimitiveKey) {
            return ((PrimitiveKey) key).valueType().setArrayDimension(i);
        }
        if (key instanceof EnumKey) {
            return ((EnumKey) key).getType().setArrayDimension(i);
        }
        if (key instanceof AnnotationItemKey) {
            return ((AnnotationItemKey) key).getType().setArrayDimension(i);
        }
        if (key instanceof KeyList) {
            return getReturnTypeForValue(((KeyList) key).get(0), i + 1);
        }
        return null;
    }
}
