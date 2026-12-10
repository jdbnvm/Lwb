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
import java.lang.annotation.ElementType;
import java.lang.reflect.Field;
import java.util.Iterator;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class FieldKey extends NamedTypeKey implements MemberKey {
    FieldKey(TypeKey typeKey, StringKey stringKey, TypeKey typeKey2) {
        super(typeKey, stringKey, typeKey2);
    }

    @Override // com.reandroid.dex.key.ProgramKey
    public ElementType getElementType() {
        return ElementType.FIELD;
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.MemberKey
    public String getName() {
        return getNameKey().getString();
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public TypeKey getType() {
        return (TypeKey) super.getType();
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public FieldKey changeDeclaring(TypeKey typeKey) {
        return (FieldKey) super.changeDeclaring(typeKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.MemberKey
    public FieldKey changeName(String str) {
        return (FieldKey) super.changeName(str);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public FieldKey changeName(StringKey stringKey) {
        return (FieldKey) super.changeName(stringKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public FieldKey changeType(TypeDescriptorKey typeDescriptorKey) {
        return (FieldKey) super.changeType(typeDescriptorKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    protected NamedTypeKey newInstance(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        if (typeKey == null || !(typeDescriptorKey instanceof TypeKey)) {
            return super.newInstance(typeKey, stringKey, typeDescriptorKey);
        }
        return create(typeKey, stringKey, typeDescriptorKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key
    public Iterator<Key> contents() {
        return CombiningIterator.singleThree(this, SingleIterator.m208of(getDeclaring()), SingleIterator.m208of(getNameKey()), SingleIterator.m208of(getType()));
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key
    public FieldKey replaceKey(Key key, Key key2) {
        if (key.equals(this)) {
            return (FieldKey) key2;
        }
        FieldKey changeType = changeDeclaring(getDeclaring().replaceKey(key, key2)).changeType((TypeDescriptorKey) getType().replaceKey(key, key2));
        return ((key2 instanceof StringKey) && key.equals(changeType.getNameKey())) ? changeType.changeName((StringKey) key2) : changeType;
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getDeclaring().append(smaliWriter);
        smaliWriter.append('-');
        smaliWriter.append(Typography.greater);
        appendDefinition(smaliWriter);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public void appendDefinition(SmaliWriter smaliWriter) throws IOException {
        getNameKey().appendSimpleName(smaliWriter);
        smaliWriter.append(':');
        getType().append(smaliWriter);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == null) {
            return -1;
        }
        if (!(obj instanceof FieldKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        FieldKey fieldKey = (FieldKey) obj;
        int compare = CompareUtil.compare(getDeclaring(), fieldKey.getDeclaring());
        if (compare != 0) {
            return compare;
        }
        int compare2 = CompareUtil.compare(getNameKey(), fieldKey.getNameKey());
        return compare2 != 0 ? compare2 : CompareUtil.compare(getType(), fieldKey.getType());
    }

    public boolean equalsDeclaring(TypeKey typeKey) {
        if (typeKey == null) {
            return false;
        }
        return getDeclaring().equals(typeKey);
    }

    public boolean equalsDeclaring(FieldKey fieldKey) {
        if (fieldKey == null) {
            return false;
        }
        if (fieldKey == this) {
            return true;
        }
        return getDeclaring().equals(fieldKey.getDeclaring());
    }

    public boolean equalsIgnoreDeclaring(FieldKey fieldKey) {
        if (fieldKey == null) {
            return false;
        }
        if (fieldKey == this) {
            return true;
        }
        return getName().equals(fieldKey.getName()) && getType().equals(fieldKey.getType());
    }

    public boolean equalsIgnoreName(FieldKey fieldKey) {
        if (fieldKey == null) {
            return false;
        }
        if (fieldKey == this) {
            return true;
        }
        return getDeclaring().equals(fieldKey.getDeclaring()) && getType().equals(fieldKey.getType());
    }

    public boolean equalsName(FieldKey fieldKey) {
        if (fieldKey == null) {
            return false;
        }
        if (fieldKey == this) {
            return true;
        }
        return getNameKey().equals(fieldKey.getNameKey());
    }

    public boolean equalsName(String str) {
        return ObjectsUtil.equals(getName(), str);
    }

    public boolean equalsType(TypeKey typeKey) {
        if (typeKey == null) {
            return false;
        }
        return getType().equals(typeKey);
    }

    public boolean equalsType(FieldKey fieldKey) {
        if (fieldKey == null) {
            return false;
        }
        if (fieldKey == this) {
            return true;
        }
        return getType().equals(fieldKey.getType());
    }

    public boolean equals(TypeKey typeKey, StringKey stringKey, TypeKey typeKey2) {
        return getDeclaring().equals(typeKey) && getNameKey().equals(stringKey) && getType().equals(typeKey2);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof FieldKey)) {
            return false;
        }
        FieldKey fieldKey = (FieldKey) obj;
        return getDeclaring().equals(fieldKey.getDeclaring()) && getNameKey().equals(fieldKey.getNameKey()) && getType().equals(fieldKey.getType());
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public int hashCode() {
        return ObjectsUtil.hash(getDeclaring(), getNameKey(), getType());
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public String toString() {
        return getDeclaring() + "->" + getNameKey().getAsSimpleName() + ':' + getType();
    }

    public static FieldKey create(TypeKey typeKey, StringKey stringKey, Key key) {
        return create(typeKey, stringKey, (TypeKey) key);
    }

    public static FieldKey create(TypeKey typeKey, StringKey stringKey, TypeKey typeKey2) {
        if (typeKey == null || stringKey == null || typeKey2 == null) {
            return null;
        }
        return new FieldKey(typeKey, stringKey, typeKey2);
    }

    public static FieldKey create(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        return create(typeKey, stringKey, (TypeKey) typeDescriptorKey);
    }

    public static FieldKey create(TypeKey typeKey, String str, Key key) {
        return create(typeKey, str, (TypeKey) key);
    }

    public static FieldKey create(TypeKey typeKey, String str, TypeKey typeKey2) {
        return create(typeKey, StringKey.create(str), typeKey2);
    }

    public static FieldKey create(TypeKey typeKey, NamedTypeKey namedTypeKey) {
        TypeDescriptorKey type = namedTypeKey.getType();
        if (type instanceof TypeKey) {
            return create(typeKey, namedTypeKey.getNameKey(), (TypeKey) type);
        }
        return null;
    }

    public static FieldKey parse(String str) {
        return parse(str, 0);
    }

    public static FieldKey parse(String str, int i) {
        int indexOf;
        TypeKey parseBinaryType;
        int length;
        int indexOf2;
        if (i + 6 >= str.length() || str.charAt(i) != 'L' || (indexOf = str.indexOf("->", i)) < 0 || (parseBinaryType = TypeKey.parseBinaryType(str, i, indexOf)) == null || (indexOf2 = str.indexOf(58, (length = i + parseBinaryType.getTypeName().length() + 2))) < 0 || indexOf2 == length) {
            return null;
        }
        String substring = str.substring(length, indexOf2);
        return create(parseBinaryType, substring, TypeKey.parseBinaryType(str, length + substring.length() + 1, str.length()));
    }

    public static FieldKey convert(Field field) {
        return create(TypeKey.convert(field.getDeclaringClass()), field.getName(), TypeKey.convert(field.getType()));
    }

    public static FieldKey read(SmaliReader smaliReader) throws IOException {
        TypeKey read = TypeKey.read(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, '-');
        SmaliParseException.expect(smaliReader, Typography.greater);
        StringKey readSimpleName = StringKey.readSimpleName(smaliReader, ':');
        smaliReader.skip(1);
        return create(read, readSimpleName, TypeKey.read(smaliReader));
    }
}
