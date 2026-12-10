package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class AnnotationElementKey implements Key {
    private final StringKey name;
    private final Key value;

    private AnnotationElementKey(StringKey stringKey, Key key) {
        this.name = stringKey;
        this.value = key;
    }

    public String getName() {
        return this.name.getString();
    }

    public StringKey getNameKey() {
        return this.name;
    }

    public Key getValue() {
        return this.value;
    }

    public AnnotationElementKey changeName(StringKey stringKey) {
        return changeName(stringKey == null ? null : stringKey.getString());
    }

    public AnnotationElementKey changeName(String str) {
        return ObjectsUtil.equals(getName(), str) ? this : create(str, getValue());
    }

    public AnnotationElementKey changeValue(Key key) {
        return ObjectsUtil.equals(getValue(), key) ? this : create(getName(), key);
    }

    public MethodKey toMethod(TypeKey typeKey) {
        return MethodKey.create(typeKey, getNameKey(), ProtoKey.create(KeyUtil.getReturnTypeForValue(getValue()), new TypeKey[0]));
    }

    @Override // com.reandroid.dex.key.Key
    public Object asObject() {
        return getValue().asObject();
    }

    @Override // com.reandroid.dex.key.Key
    public AnnotationElementKey replaceKey(Key key, Key key2) {
        Key replaceKey;
        if (equals(key)) {
            return (AnnotationElementKey) key2;
        }
        AnnotationElementKey changeName = ObjectsUtil.equals(getNameKey(), key) ? changeName((StringKey) key2) : this;
        Key value = getValue();
        return (value == null || (replaceKey = value.replaceKey(key, key2)) == getValue()) ? changeName : changeName.changeValue(replaceKey);
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleTwo(this, SingleIterator.m208of(getNameKey()), getValue().contents());
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof AnnotationElementKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        AnnotationElementKey annotationElementKey = (AnnotationElementKey) obj;
        int compare = CompareUtil.compare(getNameKey(), annotationElementKey.getNameKey());
        return compare == 0 ? CompareUtil.compare(getValue(), annotationElementKey.getValue()) : compare;
    }

    public boolean equals(StringKey stringKey, Key key) {
        return getNameKey().equals(stringKey) && getValue().equals(key);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AnnotationElementKey)) {
            return false;
        }
        AnnotationElementKey annotationElementKey = (AnnotationElementKey) obj;
        return ObjectsUtil.equals(getName(), annotationElementKey.getName()) && ObjectsUtil.equals(getValue(), annotationElementKey.getValue());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getName(), getValue());
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getName());
        smaliWriter.append(" = ");
        getValue().append(smaliWriter);
    }

    public String toString() {
        return getName() + " = " + getValue();
    }

    public static AnnotationElementKey create(String str, Key key) {
        if (str == null) {
            return null;
        }
        return create(StringKey.create(str), key);
    }

    public static AnnotationElementKey create(StringKey stringKey, Key key) {
        if (stringKey == null) {
            return null;
        }
        if (key == null) {
            key = NullValueKey.INSTANCE;
        }
        return new AnnotationElementKey(stringKey, key);
    }

    public static AnnotationElementKey read(SmaliReader smaliReader) throws IOException {
        String readSimpleNameIgnoreWhitespaces = smaliReader.readSimpleNameIgnoreWhitespaces();
        SmaliParseException.expect(smaliReader, '=');
        smaliReader.skipWhitespacesOrComment();
        return create(readSimpleNameIgnoreWhitespaces, KeyUtil.readKey(smaliReader));
    }
}
