package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class TypeListKey extends TypeDescriptorList<TypeKey> {
    private static final TypeListKey EMPTY = new TypeListKey(EMPTY_ARRAY);

    private TypeListKey(Key[] keyArr) {
        super(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: remove */
    public TypeListKey remove2(int i) {
        return (TypeListKey) super.remove2(i);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.key.TypeDescriptorList, com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public TypeListKey newInstance2(Key[] keyArr) {
        return create(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList
    public TypeListKey add(TypeKey typeKey) {
        return (TypeListKey) super.add((TypeListKey) typeKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    public TypeListKey add(int i, TypeKey typeKey) {
        return (TypeListKey) super.add(i, (int) typeKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    public TypeListKey remove(TypeKey typeKey) {
        return (TypeListKey) super.remove((TypeListKey) typeKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    public TypeListKey set(int i, TypeKey typeKey) {
        return (TypeListKey) super.set(i, (int) typeKey);
    }

    @Override // com.reandroid.dex.key.TypeDescriptorList, com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public TypeListKey replaceKey(Key key, Key key2) {
        return (TypeListKey) super.replaceKey(key, key2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void appendInterfaces(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        if (size != 0) {
            smaliWriter.newLine();
            smaliWriter.appendCommentNewLine("interfaces");
            SmaliDirective smaliDirective = SmaliDirective.IMPLEMENTS;
            for (int i = 0; i < size; i++) {
                smaliWriter.newLine();
                smaliDirective.append(smaliWriter);
                ((TypeKey) get(i)).append(smaliWriter);
            }
        }
    }

    @Override // com.reandroid.dex.key.TypeDescriptorList, com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof TypeListKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        return compareElements((TypeListKey) obj);
    }

    @Override // com.reandroid.dex.key.TypeDescriptorList
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof TypeListKey) {
            return equalsElements((TypeListKey) obj);
        }
        return false;
    }

    @Override // com.reandroid.dex.key.TypeDescriptorList, com.reandroid.dex.key.KeyList
    public String toString() {
        return "(" + StringsUtil.join((Iterator<?>) iterator(), (Object) null) + ')';
    }

    public String toStringInterface() {
        StringBuilder sb = new StringBuilder();
        int size = size();
        if (size != 0) {
            sb.append("\n# interfaces");
        }
        for (int i = 0; i < size; i++) {
            sb.append("\n.implements ");
            sb.append(get(i));
        }
        return sb.toString();
    }

    public static TypeListKey empty() {
        return EMPTY;
    }

    public static TypeListKey create(Key... keyArr) {
        Key[] removeNulls = removeNulls(keyArr);
        if (removeNulls.length == 0) {
            return empty();
        }
        return new TypeListKey(removeNulls);
    }

    public static TypeListKey readParameters(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, '(');
        smaliReader.skipWhitespacesOrComment();
        ArrayCollection arrayCollection = null;
        while (!smaliReader.finished() && smaliReader.get() != 41) {
            if (arrayCollection == null) {
                arrayCollection = new ArrayCollection();
            }
            arrayCollection.add(TypeKey.read(smaliReader));
            smaliReader.skipWhitespacesOrComment();
        }
        SmaliParseException.expect(smaliReader, ')');
        if (arrayCollection == null) {
            return empty();
        }
        return create((Key[]) arrayCollection.toArrayFill(new TypeKey[arrayCollection.size()]));
    }

    public static TypeListKey parseParameters(String str) {
        return parseParameters(str, 0, str.length());
    }

    public static TypeListKey parseParameters(String str, int i, int i2) {
        if (i2 == i) {
            return empty();
        }
        if (i > i2) {
            return null;
        }
        ArrayCollection arrayCollection = new ArrayCollection();
        while (i < i2) {
            TypeKey parseBinaryType = TypeKey.parseBinaryType(str, i, i2);
            if (parseBinaryType == null) {
                return null;
            }
            arrayCollection.add(parseBinaryType);
            i += parseBinaryType.getTypeName().length();
        }
        return create((Key[]) arrayCollection.toArrayFill(new TypeKey[arrayCollection.size()]));
    }
}
