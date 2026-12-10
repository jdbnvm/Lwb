package com.reandroid.dex.key;

import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.lang.annotation.ElementType;
import java.lang.reflect.Type;
import java.util.Iterator;
import java.util.function.Predicate;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class TypeKey implements TypeDescriptorKey, ProgramKey {
    private PackageKey packageKey;
    private String simpleName;
    private final String typeName;
    public static final TypeKey TYPE_B = new PrimitiveTypeKey("B", "byte");
    public static final TypeKey TYPE_C = new PrimitiveTypeKey("C", "char");
    public static final TypeKey TYPE_D = new PrimitiveTypeKey("D", "double") { // from class: com.reandroid.dex.key.TypeKey.2
        @Override // com.reandroid.dex.key.TypeKey.PrimitiveTypeKey, com.reandroid.dex.key.TypeKey
        public boolean isWide() {
            return true;
        }
    };
    public static final TypeKey TYPE_F = new PrimitiveTypeKey("F", "float");
    public static final TypeKey TYPE_I = new PrimitiveTypeKey("I", "int");
    public static final TypeKey TYPE_J = new PrimitiveTypeKey("J", "long") { // from class: com.reandroid.dex.key.TypeKey.3
        @Override // com.reandroid.dex.key.TypeKey.PrimitiveTypeKey, com.reandroid.dex.key.TypeKey
        public boolean isWide() {
            return true;
        }
    };
    public static final TypeKey TYPE_S = new PrimitiveTypeKey("S", "short");
    public static final TypeKey TYPE_V = new PrimitiveTypeKey("V", "void");
    public static final TypeKey TYPE_Z = new PrimitiveTypeKey("Z", "boolean");
    public static final TypeKey CLASS = new TypeKey("Ljava/lang/Class;");
    public static final TypeKey OBJECT = new TypeKey("Ljava/lang/Object;");
    public static final TypeKey STRING = new TypeKey("Ljava/lang/String;");
    public static final TypeKey EXCEPTION = new TypeKey("Ljava/lang/Exception;");
    public static final TypeKey DALVIK_AnnotationDefault = new TypeKey("Ldalvik/annotation/AnnotationDefault;");
    public static final TypeKey DALVIK_EnclosingClass = new TypeKey("Ldalvik/annotation/EnclosingClass;");
    public static final TypeKey DALVIK_EnclosingMethod = new TypeKey("Ldalvik/annotation/EnclosingMethod;");
    public static final TypeKey DALVIK_InnerClass = new TypeKey("Ldalvik/annotation/InnerClass;");
    public static final TypeKey DALVIK_MemberClass = new TypeKey("Ldalvik/annotation/MemberClasses;");
    public static final TypeKey DALVIK_MethodParameters = new TypeKey("Ldalvik/annotation/MethodParameters;");
    public static final TypeKey DALVIK_Signature = new TypeKey("Ldalvik/annotation/Signature;");
    public static final TypeKey DALVIK_Throws = new TypeKey("Ldalvik/annotation/Throws;");

    public TypeKey(String str) {
        this.typeName = str;
    }

    @Override // com.reandroid.dex.key.ProgramKey
    public ElementType getElementType() {
        return ElementType.TYPE;
    }

    public String getTypeName() {
        return this.typeName;
    }

    public boolean isClassDefinition() {
        String typeName = getTypeName();
        int length = typeName.length() - 1;
        return length >= 2 && typeName.charAt(0) == 'L' && typeName.charAt(length) == ';';
    }

    public String getBinaryName() {
        String typeName = getTypeName();
        int length = typeName.length() - 1;
        return (length >= 2 && typeName.charAt(length) == ';' && typeName.charAt(0) == 'L') ? typeName.substring(1, length) : typeName;
    }

    public String getJarClassPath() {
        if (isTypeArray()) {
            return getDeclaring().getJarClassPath();
        }
        return getBinaryName() + ".class";
    }

    public char shorty() {
        String typeName = getTypeName();
        if (typeName.length() == 1) {
            return typeName.charAt(0);
        }
        return 'L';
    }

    public String detailedShorty() {
        return detailedShorty(null);
    }

    public String detailedShorty(Predicate<TypeKey> predicate) {
        StringBuilder sb = new StringBuilder();
        appendDetailedShorty(sb, predicate);
        return sb.toString();
    }

    public void appendDetailedShorty(StringBuilder sb, Predicate<TypeKey> predicate) {
        String typeName = getTypeName();
        int length = typeName.length();
        if (length != 0) {
            int i = 0;
            if (length == 1) {
                sb.append(typeName.charAt(0));
                return;
            }
            while (i < length && typeName.charAt(i) == '[') {
                sb.append('[');
                i++;
            }
            char charAt = typeName.charAt(i);
            if (charAt != 'L') {
                sb.append(charAt);
                return;
            }
            if (predicate != null) {
                if (i != 0) {
                    this = new TypeKey(typeName.substring(i));
                }
                if (predicate.test(this)) {
                    sb.append(this.getTypeName());
                    return;
                }
            }
            sb.append(charAt);
            int lastIndexOf = typeName.lastIndexOf(47, i);
            if (lastIndexOf > i) {
                i = lastIndexOf;
            }
            int i2 = i + 1;
            int indexOf = typeName.indexOf(36, i2);
            if (indexOf <= i2 || length <= indexOf + 2) {
                return;
            }
            sb.append(Typography.dollar);
        }
    }

    public String getSourceName() {
        TypeKey primitiveType;
        if (!isTypeArray()) {
            String typeName = getTypeName();
            if (typeName.length() == 1 && (primitiveType = PrimitiveTypeKey.primitiveType(typeName.charAt(0))) != null) {
                return primitiveType.getSourceName();
            }
            return DexUtils.toSourceName(typeName);
        }
        return getTypeName().replace('/', '.');
    }

    @Override // com.reandroid.dex.key.Key
    public TypeKey getDeclaring() {
        String declaringName = getDeclaringName();
        return declaringName.equals(getTypeName()) ? this : create(declaringName);
    }

    public Iterator<TypeKey> types() {
        Iterator<TypeKey> m208of = SingleIterator.m208of(this);
        return isTypeArray() ? CombiningIterator.singleOne(getDeclaring(), m208of) : m208of;
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<Key> contents() {
        return CombiningIterator.two(types(), SingleIterator.m208of(getPackage()));
    }

    @Override // com.reandroid.dex.key.Key
    public TypeKey replaceKey(Key key, Key key2) {
        PackageKey packageKey;
        PackageKey replaceKey;
        TypeKey replaceKey2;
        if (!(key instanceof TypeKey)) {
            return (!(key instanceof PackageKey) || (packageKey = getPackage()) == null || packageKey == (replaceKey = packageKey.replaceKey(key, key2))) ? this : replaceKey.type(getSimpleName()).setArrayDimension(getArrayDimension());
        }
        if (key.equals(this)) {
            return (TypeKey) key2;
        }
        int arrayDimension = getArrayDimension();
        if (arrayDimension == 0) {
            return this;
        }
        TypeKey arrayDimension2 = setArrayDimension(0);
        return (arrayDimension2.isPrimitive() || arrayDimension2 == (replaceKey2 = arrayDimension2.replaceKey(key, key2))) ? this : replaceKey2.setArrayDimension(arrayDimension);
    }

    public String getDeclaringName() {
        return DexUtils.toDeclaringType(getTypeName());
    }

    public String getSignatureTypeName() {
        return DexUtils.toSignatureType(getTypeName());
    }

    public TypeKey setArrayDimension(int i) {
        return i == getArrayDimension() ? this : new TypeKey(getArrayType(i));
    }

    public String getArrayType(int i) {
        return DexUtils.makeArrayType(getTypeName(), i);
    }

    public int getArrayDimension() {
        return DexUtils.countArrayPrefix(getTypeName());
    }

    public boolean isTypeArray() {
        String typeName = getTypeName();
        return typeName.length() > 1 && typeName.charAt(0) == '[';
    }

    public boolean isTypeObject() {
        return DexUtils.isTypeObject(getTypeName());
    }

    public boolean isPrimitive() {
        String typeName = getTypeName();
        if (typeName.length() != 1) {
            return false;
        }
        return isPrimitive(typeName.charAt(0));
    }

    public boolean isPrimitiveArray() {
        String typeName = getTypeName();
        int length = typeName.length();
        if (length >= 2 && typeName.charAt(0) == '[') {
            int i = 1;
            while (true) {
                if (i >= length) {
                    break;
                }
                char charAt = typeName.charAt(i);
                if (charAt != '[') {
                    if (i + 1 != length || !isPrimitive(charAt)) {
                        break;
                    }
                    return true;
                }
                i++;
            }
        }
        return false;
    }

    public boolean isPrimitiveComponent() {
        return isPrimitive() || isPrimitiveArray();
    }

    public boolean isWide() {
        String typeName = getTypeName();
        if (typeName.length() != 1) {
            return false;
        }
        return typeName.equals(TYPE_D.getTypeName()) || typeName.equals(TYPE_J.getTypeName());
    }

    public String getSimpleName() {
        String str = this.simpleName;
        if (str != null) {
            return str;
        }
        String simpleName = DexUtils.getSimpleName(getTypeName());
        this.simpleName = simpleName;
        return simpleName;
    }

    public String getSimpleInnerName() {
        String simpleName = getSimpleName();
        int lastIndexOf = simpleName.lastIndexOf(36);
        if (lastIndexOf <= 0 || lastIndexOf >= simpleName.length() - 1) {
            return null;
        }
        return simpleName.substring(lastIndexOf + 1);
    }

    public boolean isInnerName() {
        return getSimpleInnerName() != null;
    }

    public PackageKey getPackage() {
        PackageKey packageKey = this.packageKey;
        if (packageKey != null) {
            return packageKey;
        }
        PackageKey m141of = PackageKey.m141of(this);
        this.packageKey = m141of;
        return m141of;
    }

    public TypeKey setPackage(PackageKey packageKey) {
        return packageKey.equals(getPackage()) ? this : packageKey.type(getSimpleName()).setArrayDimension(getArrayDimension());
    }

    public String getPackageName() {
        return DexUtils.getPackageName(getTypeName());
    }

    public String getPackageSourceName() {
        String packageName = getPackageName();
        int length = packageName.length() - 1;
        if (length < 1) {
            return StringsUtil.EMPTY;
        }
        return packageName.substring(1, length).replace('/', '.');
    }

    public TypeKey changeTypeName(String str) {
        return changeTypeName(create(str));
    }

    public TypeKey changeTypeName(TypeKey typeKey) {
        return equals(typeKey) ? this : typeKey.setArrayDimension(getArrayDimension());
    }

    public TypeKey renamePackage(String str, String str2) {
        String packageName = getPackageName();
        if (packageName.equals(str)) {
            return setPackage(packageName, str2);
        }
        int length = str.length();
        return (length == 1 || packageName.length() < length || !packageName.startsWith(str)) ? this : setPackage(packageName, packageName.replace(str, str2));
    }

    public TypeKey renamePackage(PackageKey packageKey, PackageKey packageKey2) {
        PackageKey packageKey3 = getPackage();
        PackageKey replace = packageKey3.replace(packageKey, packageKey2);
        return packageKey3 == replace ? this : replace.type(getSimpleName()).setArrayDimension(getArrayDimension());
    }

    public TypeKey setPackage(String str) {
        return setPackage(getPackageName(), str);
    }

    private TypeKey setPackage(String str, String str2) {
        if (str.equals(str2)) {
            return this;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(str2);
        int length = str2.length() - 1;
        if (length > 0 && str2.charAt(length) != '/') {
            sb.append('/');
        }
        sb.append(getSimpleName());
        char charAt = getTypeName().charAt(r3.length() - 1);
        if (charAt == ';' || charAt == '<') {
            sb.append(charAt);
        }
        return getOrCreate(sb.toString()).setArrayDimension(getArrayDimension());
    }

    public boolean isPackage(String str) {
        return isPackage(str, !"L".equals(str));
    }

    public boolean isPackage(String str, boolean z) {
        if (isPrimitive()) {
            return false;
        }
        String packageName = getPackageName();
        if (z) {
            return packageName.startsWith(str);
        }
        return packageName.equals(str);
    }

    public boolean isPackage(PackageKey packageKey, boolean z) {
        PackageKey packageKey2;
        if (packageKey == null || (packageKey2 = getPackage()) == null) {
            return false;
        }
        if (z) {
            return packageKey2.contains(packageKey);
        }
        return packageKey2.equals(packageKey);
    }

    public boolean startsWith(String str) {
        return getTypeName().startsWith(str);
    }

    public boolean isOuterOf(TypeKey typeKey) {
        return isOuterOf(typeKey, false);
    }

    public boolean isOuterOf(TypeKey typeKey, boolean z) {
        int diffStart;
        if (typeKey == null) {
            return false;
        }
        String typeName = getTypeName();
        String typeName2 = typeKey.getTypeName();
        if (typeName.length() < typeName2.length() && (diffStart = StringsUtil.diffStart(typeName, typeName2)) >= 0 && typeName.charAt(diffStart) == ';' && typeName2.charAt(diffStart) == '$') {
            int i = diffStart + 1;
            if (typeName.indexOf(47, i) <= 0 && typeName2.indexOf(47, i) <= 0) {
                if (!z) {
                    return true;
                }
                int length = typeName2.length();
                while (i < length && typeName2.charAt(i) == '$') {
                    i++;
                }
                return i != length && typeName2.indexOf(36, i) < 0;
            }
        }
        return false;
    }

    public TypeKey getTopEnclosing() {
        while (true) {
            TypeKey enclosingClass = this.getEnclosingClass();
            if (enclosingClass == this) {
                return this;
            }
            this = enclosingClass;
        }
    }

    public int getInnerDepth() {
        int i = 0;
        while (true) {
            TypeKey enclosingClass = this.getEnclosingClass();
            if (enclosingClass.equals(this)) {
                return i;
            }
            i++;
            this = enclosingClass;
        }
    }

    public TypeKey getEnclosingClass() {
        String typeName = getTypeName();
        String parentClassName = DexUtils.getParentClassName(typeName);
        return typeName.equals(parentClassName) ? this : getOrCreate(parentClassName);
    }

    public TypeKey createInnerClass(String str) {
        String typeName = getTypeName();
        String createChildClass = DexUtils.createChildClass(typeName, str);
        return typeName.equals(createChildClass) ? this : new TypeKey(createChildClass);
    }

    public Iterator<String> iteratePackageNames() {
        if (getTypeName().indexOf(47) < 0) {
            return EmptyIterator.m187of();
        }
        return new Iterator<String>(getPackageName()) { // from class: com.reandroid.dex.key.TypeKey.1
            String name;
            final /* synthetic */ String val$packageName;

            {
                this.val$packageName = r2;
                this.name = r2;
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                String str = this.name;
                int length = str.length();
                return length != 0 && str.charAt(length - 1) == '/';
            }

            @Override // java.util.Iterator
            public String next() {
                String str = this.name;
                String str2 = str;
                while (str2.charAt(str2.length() - 1) == '/') {
                    str2 = str2.substring(0, str2.length() - 1);
                }
                int lastIndexOf = str2.lastIndexOf(47);
                if (lastIndexOf > 0) {
                    str2 = str2.substring(0, lastIndexOf + 1);
                }
                this.name = str2;
                return str;
            }
        };
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getTypeName());
    }

    public boolean equalsPackage(TypeKey typeKey) {
        if (typeKey == this) {
            return true;
        }
        if (typeKey == null) {
            return false;
        }
        String trimStart = StringsUtil.trimStart(getTypeName(), '[');
        String trimStart2 = StringsUtil.trimStart(typeKey.getTypeName(), '[');
        if (trimStart.charAt(0) == 'L' && trimStart2.charAt(0) == 'L') {
            if (trimStart.equals(trimStart2)) {
                return true;
            }
            int diffStart = StringsUtil.diffStart(trimStart, trimStart2);
            if (diffStart >= 0 && StringsUtil.indexOfFrom(trimStart, diffStart, '/') < 0 && StringsUtil.indexOfFrom(trimStart2, diffStart, '/') < 0) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof TypeKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        return CompareUtil.compare(getTypeName(), ((TypeKey) obj).getTypeName());
    }

    public boolean equalsName(String str) {
        return getTypeName().equals(str);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof TypeKey) {
            return getTypeName().equals(((TypeKey) obj).getTypeName());
        }
        return false;
    }

    public int hashCode() {
        return getTypeName().hashCode();
    }

    public String toString() {
        return getTypeName();
    }

    public static TypeKey parse(String str) {
        if (str == null || str.length() == 0 || str.indexOf(62) > 0 || str.indexOf(40) > 0 || str.indexOf(64) > 0) {
            return null;
        }
        if (str.indexOf(47) > 0 || str.indexOf(59) > 0 || str.charAt(0) == '[') {
            return getOrCreate(str.replace('.', '/'));
        }
        return parseSourceName(str);
    }

    public static TypeKey fromClassPath(String str) {
        int length;
        int length2;
        if (str == null || str.length() == 0 || (length = str.length()) <= (length2 = ".class".length()) || !str.endsWith(".class") || str.charAt(0) == '[') {
            return null;
        }
        return getOrCreate("L" + str.substring(1, length - length2) + ';');
    }

    private static TypeKey parseSourceName(String str) {
        int length = str.length();
        int i = 0;
        for (int indexOf = str.indexOf(91); indexOf > 0 && indexOf < length && str.charAt(indexOf) == '['; indexOf += 2) {
            i++;
            int i2 = indexOf + 1;
            if (i2 == length || str.charAt(i2) != ']') {
                return null;
            }
        }
        int length2 = str.length() - (i << 1);
        if (length2 == 0) {
            return null;
        }
        if (i != 0) {
            str = str.substring(0, length2);
        }
        TypeKey primitiveSourceType = primitiveSourceType(str);
        if (primitiveSourceType == null) {
            primitiveSourceType = getOrCreate("L" + str.replace('.', '/') + ';');
        }
        return primitiveSourceType.setArrayDimension(i);
    }

    public static TypeKey convert(Class<?> cls) {
        String name = cls.getName();
        if (cls.isArray()) {
            return create(name.replace('.', '/'));
        }
        if (cls.isPrimitive()) {
            return primitiveSourceType(name);
        }
        return getOrCreate("L" + name.replace('.', '/') + ';');
    }

    public static TypeKey convert(Type type) {
        if (type instanceof Class) {
            return convert((Class<?>) type);
        }
        String dropSourceSignatures = dropSourceSignatures(type.getTypeName());
        int i = 0;
        if (dropSourceSignatures.charAt(0) == '[') {
            return create(dropSourceSignatures.replace('.', '/'));
        }
        int indexOf = dropSourceSignatures.indexOf(91);
        if (indexOf > 0) {
            int countChar = StringsUtil.countChar(dropSourceSignatures, '[');
            dropSourceSignatures = dropSourceSignatures.substring(0, indexOf);
            i = countChar;
        }
        TypeKey primitiveSourceType = primitiveSourceType(dropSourceSignatures);
        if (primitiveSourceType == null) {
            primitiveSourceType = getOrCreate("L" + dropSourceSignatures.replace('.', '/') + ';');
        }
        return (i == 0 || primitiveSourceType == null) ? primitiveSourceType : primitiveSourceType.setArrayDimension(i);
    }

    private static String dropSourceSignatures(String str) {
        if (str.indexOf(60) < 0) {
            return str;
        }
        int length = str.length();
        StringBuilder sb = new StringBuilder(length);
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            char charAt = str.charAt(i2);
            if (charAt == '<') {
                i++;
            } else if (charAt == '>') {
                i--;
            } else if (i == 0) {
                sb.append(charAt);
            }
        }
        return sb.toString();
    }

    /* renamed from: of */
    public static TypeKey m152of(String str) {
        int length;
        if (str == null || (length = str.length()) == 0) {
            return null;
        }
        int i = 0;
        while (i < length && str.charAt(i) == '[') {
            i++;
        }
        if (i == length) {
            return null;
        }
        char charAt = str.charAt(i);
        int i2 = i + 1;
        if (charAt != 'L') {
            if (i2 != length) {
                return null;
            }
            TypeKey primitiveType = primitiveType(charAt);
            return (i2 == 1 || primitiveType == null) ? primitiveType : new TypeKey(str);
        }
        int i3 = length - 1;
        if (i2 >= i3 || str.charAt(i3) != ';') {
            return null;
        }
        return getOrCreate(str);
    }

    public static TypeKey create(String str) {
        int length;
        if (str == null || (length = str.length()) == 0) {
            return null;
        }
        if (length != 1) {
            return getOrCreate(str);
        }
        return primitiveType(str.charAt(0));
    }

    public static TypeKey read(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        int position = smaliReader.position();
        byte b = smaliReader.get();
        if (b != 76 && b != 91) {
            TypeKey primitiveType = primitiveType(smaliReader.readASCII());
            if (primitiveType != null) {
                return primitiveType;
            }
            smaliReader.position(position);
            throw new SmaliParseException("Invalid type", smaliReader);
        }
        int i = 0;
        while (smaliReader.get(position) == 91) {
            i++;
            position++;
        }
        byte b2 = smaliReader.get(position);
        if (b2 != 76) {
            TypeKey primitiveType2 = primitiveType((char) b2);
            if (primitiveType2 == null) {
                throw new SmaliParseException("Invalid type name", smaliReader);
            }
            smaliReader.skip(i + 1);
            return i != 0 ? primitiveType2.setArrayDimension(i) : primitiveType2;
        }
        int indexOfBeforeLineEnd = smaliReader.indexOfBeforeLineEnd(';');
        if (indexOfBeforeLineEnd < 0) {
            throw new SmaliParseException("Invalid type name, missing ';'", smaliReader);
        }
        int position2 = (indexOfBeforeLineEnd - smaliReader.position()) + 1;
        if (position2 - i < 3) {
            throw new SmaliParseException("Invalid type nameXX", smaliReader);
        }
        return getOrCreate(smaliReader.readString(position2));
    }

    static TypeKey parseBinaryType(String str, int i, int i2) {
        boolean z = false;
        int i3 = 0;
        for (int i4 = i; i4 < i2; i4++) {
            char charAt = str.charAt(i4);
            if (charAt == '[') {
                if (z) {
                    return null;
                }
                i3++;
            } else {
                if (charAt == ';') {
                    if (z) {
                        return create(str.substring(i, i4 + 1));
                    }
                    return null;
                }
                if (z) {
                    continue;
                } else {
                    if (charAt != 'L') {
                        TypeKey primitiveType = primitiveType(charAt);
                        return primitiveType != null ? primitiveType.setArrayDimension(i3) : primitiveType;
                    }
                    z = true;
                }
            }
        }
        return null;
    }

    private static TypeKey getOrCreate(String str) {
        "Ljava/lang/Object;".equals(str);
        int length = str.length();
        if (length > 12 && length < 22 && str.charAt(1) == 'j') {
            if (str.equals("Ljava/lang/Object;")) {
                return OBJECT;
            }
            if (str.equals("Ljava/lang/String;")) {
                return STRING;
            }
            if (str.equals("Ljava/lang/Exception;")) {
                return EXCEPTION;
            }
        }
        return new TypeKey(str);
    }

    public static boolean isPrimitive(char c) {
        return primitiveType(c) != null;
    }

    public static TypeKey primitiveType(char c) {
        if (c == 'F') {
            return TYPE_F;
        }
        if (c == 'S') {
            return TYPE_S;
        }
        if (c == 'V') {
            return TYPE_V;
        }
        if (c == 'Z') {
            return TYPE_Z;
        }
        if (c == 'I') {
            return TYPE_I;
        }
        if (c != 'J') {
            switch (c) {
                case 'B':
                    return TYPE_B;
                case 'C':
                    return TYPE_C;
                case 'D':
                    return TYPE_D;
                default:
                    return null;
            }
        }
        return TYPE_J;
    }

    private static TypeKey primitiveSourceType(String str) {
        int length = str.length();
        if (length >= 3 && length <= 7) {
            TypeKey typeKey = TYPE_B;
            if (str.equals(typeKey.getSourceName())) {
                return typeKey;
            }
            TypeKey typeKey2 = TYPE_D;
            if (str.equals(typeKey2.getSourceName())) {
                return typeKey2;
            }
            TypeKey typeKey3 = TYPE_F;
            if (str.equals(typeKey3.getSourceName())) {
                return typeKey3;
            }
            TypeKey typeKey4 = TYPE_I;
            if (str.equals(typeKey4.getSourceName())) {
                return typeKey4;
            }
            TypeKey typeKey5 = TYPE_J;
            if (str.equals(typeKey5.getSourceName())) {
                return typeKey5;
            }
            TypeKey typeKey6 = TYPE_S;
            if (str.equals(typeKey6.getSourceName())) {
                return typeKey6;
            }
            TypeKey typeKey7 = TYPE_V;
            if (str.equals(typeKey7.getSourceName())) {
                return typeKey7;
            }
            TypeKey typeKey8 = TYPE_Z;
            if (str.equals(typeKey8.getSourceName())) {
                return typeKey8;
            }
        }
        return null;
    }

    static class PrimitiveTypeKey extends TypeKey {
        private final String sourceName;

        @Override // com.reandroid.dex.key.TypeKey, com.reandroid.dex.key.Key
        public TypeKey getDeclaring() {
            return this;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public PackageKey getPackage() {
            return null;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isClassDefinition() {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isInnerName() {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isOuterOf(TypeKey typeKey) {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isOuterOf(TypeKey typeKey, boolean z) {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isPackage(PackageKey packageKey, boolean z) {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isPrimitive() {
            return true;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isPrimitiveArray() {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isPrimitiveComponent() {
            return true;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isTypeArray() {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isTypeObject() {
            return false;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public boolean isWide() {
            return false;
        }

        public PrimitiveTypeKey(String str, String str2) {
            super(str);
            this.sourceName = str2;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public String getBinaryName() {
            return getTypeName();
        }

        @Override // com.reandroid.dex.key.Key
        public boolean uses(Key key) {
            return equals(key);
        }

        @Override // com.reandroid.dex.key.TypeKey
        public String getSourceName() {
            return this.sourceName;
        }

        @Override // com.reandroid.dex.key.TypeKey, com.reandroid.dex.key.Key
        public TypeKey replaceKey(Key key, Key key2) {
            return equals(key) ? (TypeKey) key2 : this;
        }

        @Override // com.reandroid.dex.key.TypeKey
        public Iterator<TypeKey> types() {
            return SingleIterator.m208of(this);
        }

        @Override // com.reandroid.dex.key.TypeKey, com.reandroid.dex.key.Key
        public Iterator<Key> contents() {
            return SingleIterator.m208of(this);
        }
    }
}
