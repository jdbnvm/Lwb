package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class NamedTypeKey implements Key {
    private final TypeKey declaring;
    private final StringKey nameKey;
    private final TypeDescriptorKey type;

    NamedTypeKey(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        this.declaring = typeKey;
        this.nameKey = stringKey;
        this.type = typeDescriptorKey;
    }

    @Override // com.reandroid.dex.key.Key
    public TypeKey getDeclaring() {
        return this.declaring;
    }

    public String getName() {
        return this.nameKey.getString();
    }

    public StringKey getNameKey() {
        return this.nameKey;
    }

    public TypeDescriptorKey getType() {
        return this.type;
    }

    public NamedTypeKey changeDeclaring(TypeKey typeKey) {
        return ObjectsUtil.equals(getDeclaring(), typeKey) ? this : newInstance(typeKey, getNameKey(), getType());
    }

    public NamedTypeKey changeName(String str) {
        return changeName(StringKey.create(str));
    }

    public NamedTypeKey changeName(StringKey stringKey) {
        return getNameKey().equals(stringKey) ? this : newInstance(getDeclaring(), stringKey, getType());
    }

    public NamedTypeKey changeType(TypeDescriptorKey typeDescriptorKey) {
        return getType().equals(typeDescriptorKey) ? this : newInstance(getDeclaring(), getNameKey(), typeDescriptorKey);
    }

    protected NamedTypeKey newInstance(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        return create(typeKey, stringKey, typeDescriptorKey);
    }

    public NamedTypeKey asNamedTypeKey() {
        return getDeclaring() != null ? create(getName(), getType()) : this;
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleThree(this, SingleIterator.m208of(getDeclaring()), getNameKey().contents(), getType().contents());
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getNameKey().append(smaliWriter);
        smaliWriter.append(", ");
        getType().append(smaliWriter);
    }

    public void appendDefinition(SmaliWriter smaliWriter) throws IOException {
        getNameKey().appendSimpleName(smaliWriter);
        TypeDescriptorKey type = getType();
        if (type instanceof TypeKey) {
            smaliWriter.append(':');
        }
        type.append(smaliWriter);
    }

    @Override // com.reandroid.dex.key.Key
    public NamedTypeKey replaceKey(Key key, Key key2) {
        if (key.equals(this)) {
            return (NamedTypeKey) key2;
        }
        return changeName((StringKey) getNameKey().replaceKey(key, key2)).changeType((TypeDescriptorKey) getType().replaceKey(key, key2));
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof NamedTypeKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        NamedTypeKey namedTypeKey = (NamedTypeKey) obj;
        int compareTo = getNameKey().compareTo(namedTypeKey.getNameKey());
        return compareTo == 0 ? getType().compareTo(namedTypeKey.getType()) : compareTo;
    }

    public boolean equalsIgnoreName(NamedTypeKey namedTypeKey) {
        if (namedTypeKey == null) {
            return false;
        }
        if (namedTypeKey == this) {
            return true;
        }
        return ObjectsUtil.equals(getDeclaring(), namedTypeKey.getDeclaring()) && getType().equals(namedTypeKey.getType());
    }

    public boolean equalsIgnoreDeclaring(NamedTypeKey namedTypeKey) {
        if (namedTypeKey == null) {
            return false;
        }
        if (namedTypeKey == this) {
            return true;
        }
        return getNameKey().equals(namedTypeKey.getNameKey()) && getType().equals(namedTypeKey.getType());
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof NamedTypeKey)) {
            return false;
        }
        NamedTypeKey namedTypeKey = (NamedTypeKey) obj;
        return getNameKey().equals(namedTypeKey.getNameKey()) && getType().equals(namedTypeKey.getType());
    }

    public int hashCode() {
        return (getNameKey().hashCode() * 31) + getType().hashCode();
    }

    public String toString() {
        return getNameKey() + ", " + getType();
    }

    public String toStringDefinition() {
        StringBuilder sb = new StringBuilder();
        sb.append(getNameKey().getAsSimpleName());
        TypeDescriptorKey type = getType();
        if (type instanceof TypeKey) {
            sb.append(':');
        }
        sb.append(type);
        return sb.toString();
    }

    public static NamedTypeKey create(StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        return create((TypeKey) null, stringKey, typeDescriptorKey);
    }

    public static NamedTypeKey create(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        if (stringKey == null || typeDescriptorKey == null || StringKey.EMPTY.equals(stringKey)) {
            return null;
        }
        return new NamedTypeKey(typeKey, stringKey, typeDescriptorKey);
    }

    public static NamedTypeKey create(String str, TypeDescriptorKey typeDescriptorKey) {
        return create((TypeKey) null, str, typeDescriptorKey);
    }

    public static NamedTypeKey create(TypeKey typeKey, String str, TypeDescriptorKey typeDescriptorKey) {
        if (StringsUtil.isEmpty(str) || typeDescriptorKey == null) {
            return null;
        }
        return create(typeKey, StringKey.create(str), typeDescriptorKey);
    }

    public static NamedTypeKey readDefinition(SmaliReader smaliReader) throws IOException {
        TypeDescriptorKey read;
        smaliReader.skipWhitespacesOrComment();
        StringKey readSimpleName = StringKey.readSimpleName(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        byte b = smaliReader.get();
        if (b == 58) {
            smaliReader.skip(1);
            read = TypeKey.read(smaliReader);
        } else if (b == 40) {
            read = ProtoKey.read(smaliReader);
        } else {
            throw new SmaliParseException("Unexpected character after: " + readSimpleName, smaliReader);
        }
        return create(readSimpleName, read);
    }

    public static NamedTypeKey readCall(SmaliReader smaliReader) throws IOException {
        TypeDescriptorKey read;
        smaliReader.skipWhitespacesOrComment();
        StringKey read2 = StringKey.read(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, ',');
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.get() == 40) {
            read = ProtoKey.read(smaliReader);
        } else {
            read = TypeKey.read(smaliReader);
        }
        return create(read2, read);
    }
}
