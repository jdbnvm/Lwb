package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import java.io.IOException;

/* loaded from: classes2.dex */
public class EnumKey extends FieldKey {
    private EnumKey(FieldKey fieldKey) {
        super(fieldKey.getDeclaring(), fieldKey.getNameKey(), fieldKey.getType());
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey
    public EnumKey changeDeclaring(TypeKey typeKey) {
        return (EnumKey) super.changeDeclaring(typeKey);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.MemberKey
    public EnumKey changeName(String str) {
        return (EnumKey) super.changeName(str);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey
    public EnumKey changeName(StringKey stringKey) {
        return (EnumKey) super.changeName(stringKey);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey
    public EnumKey changeType(TypeDescriptorKey typeDescriptorKey) {
        return (EnumKey) super.changeType(typeDescriptorKey);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey
    protected NamedTypeKey newInstance(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        if (typeKey == null || !(typeDescriptorKey instanceof TypeKey)) {
            return super.newInstance(typeKey, stringKey, typeDescriptorKey);
        }
        return create(typeKey, stringKey, (TypeKey) typeDescriptorKey);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key
    public EnumKey replaceKey(Key key, Key key2) {
        FieldKey replaceKey = super.replaceKey(key, key2);
        return replaceKey == this ? this : create(replaceKey);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        SmaliDirective.ENUM.append(smaliWriter);
        super.append(smaliWriter);
    }

    @Override // com.reandroid.dex.key.FieldKey, com.reandroid.dex.key.NamedTypeKey
    public String toString() {
        return SmaliDirective.ENUM + " " + super.toString();
    }

    public static EnumKey create(FieldKey fieldKey) {
        if (fieldKey == null) {
            return null;
        }
        if (fieldKey instanceof EnumKey) {
            return (EnumKey) fieldKey;
        }
        return new EnumKey(fieldKey);
    }

    public static EnumKey create(TypeKey typeKey, NamedTypeKey namedTypeKey) {
        return create(FieldKey.create(typeKey, namedTypeKey));
    }

    public static EnumKey create(TypeKey typeKey, StringKey stringKey, Key key) {
        return create(typeKey, stringKey, (TypeKey) key);
    }

    public static EnumKey create(TypeKey typeKey, StringKey stringKey, TypeKey typeKey2) {
        return create(FieldKey.create(typeKey, stringKey, typeKey2));
    }

    public static EnumKey create(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        return create(typeKey, stringKey, (TypeKey) typeDescriptorKey);
    }

    public static EnumKey parse(String str) {
        if (str != null && str.startsWith(".enum ")) {
            return create(FieldKey.parse(str.substring(".enum ".length()).trim()));
        }
        return null;
    }

    public static EnumKey read(SmaliReader smaliReader) throws IOException {
        SmaliParseException.expect(smaliReader, SmaliDirective.ENUM);
        smaliReader.skipWhitespacesOrComment();
        return create(FieldKey.read(smaliReader));
    }
}
