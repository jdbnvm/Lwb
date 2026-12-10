package com.reandroid.dex.key;

import com.reandroid.arsc.value.ResTableEntry;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public interface Key extends Comparable<Object>, SmaliFormat {
    public static final String DALVIK_accessFlags = ObjectsUtil.m174of("accessFlags");
    public static final String DALVIK_name = ObjectsUtil.m174of("name");
    public static final String DALVIK_value = ObjectsUtil.m174of(ResTableEntry.NAME_value);
    public static final String DALVIK_names = ObjectsUtil.m174of("names");

    @Override // java.lang.Comparable
    int compareTo(Object obj);

    default TypeKey getDeclaring() {
        return null;
    }

    default Key replaceKey(Key key, Key key2) {
        return this;
    }

    default boolean uses(Key key) {
        return equals(key) || CollectionUtil.contains(contents(), key);
    }

    default Iterator<? extends Key> contents() {
        throw new RuntimeException("Method 'mentionedKeys()' Not implemented for: " + getClass());
    }

    default Object asObject() {
        return toString();
    }

    default void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) toString());
    }

    static Key parseBasic(String str) {
        if (StringsUtil.isEmpty(str)) {
            return null;
        }
        char charAt = str.charAt(0);
        if (charAt == '\"') {
            return StringKey.parseQuotedString(str);
        }
        if (charAt == 'L' || charAt == '[') {
            if (charAt == 'L' && str.indexOf(58) > 0) {
                return FieldKey.parse(str);
            }
            if (str.indexOf(40) > 0) {
                return MethodKey.parse(str);
            }
            return TypeKey.parse(str);
        }
        if (charAt == '(') {
            if (str.indexOf(44) > 0) {
                return CallSiteKey.parse(str);
            }
            return ProtoKey.parse(str);
        }
        if (charAt == '{') {
            return ArrayValueKey.parse(str);
        }
        if (str.startsWith(".annotation") || str.startsWith(".subannotation")) {
            return AnnotationItemKey.parse(str);
        }
        if (str.startsWith(".enum")) {
            return EnumKey.parse(str);
        }
        if (str.indexOf(40) > 0) {
            return MethodKey.parse(str);
        }
        if (str.indexOf(58) > 0) {
            return FieldKey.parse(str);
        }
        return PrimitiveKey.parse(str);
    }
}
