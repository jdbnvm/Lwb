package com.reandroid.dex.key;

import com.beust.jcommander.Parameters;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;
import kotlin.UByte;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class ParameterisedTypeKey implements ParameterisedKey {
    private final ParameterName parameterName;
    private final ParameterisedProtoKey protoKey;

    static boolean isNameStop(char c) {
        return c == '<' || c == '>' || c == '(' || c == ')' || c == ';';
    }

    static boolean isWild(char c) {
        return c == ':' || c == '-' || c == '+' || c == '*';
    }

    private ParameterisedTypeKey(ParameterName parameterName, ParameterisedProtoKey parameterisedProtoKey) {
        this.parameterName = parameterName;
        this.protoKey = parameterisedProtoKey;
    }

    public String getName() {
        ParameterName parameterName = getParameterName();
        if (parameterName != null) {
            return parameterName.getName();
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ParameterisedTypeKey getParameter(int i) {
        return (ParameterisedTypeKey) getProtoKey().get(i);
    }

    public int getParametersCount() {
        return getProtoKey().size();
    }

    public ParameterisedProtoKey getProtoKey() {
        return this.protoKey;
    }

    public boolean isTypeVariableDefinition() {
        return getParameterName() instanceof Definition;
    }

    public boolean isParametrisedType() {
        ParameterisedProtoKey protoKey = getProtoKey();
        return (protoKey.isMethod() || protoKey.isEmpty()) ? false : true;
    }

    public ParameterisedTypeKey changeProtoKey(ParameterisedProtoKey parameterisedProtoKey) {
        return ObjectsUtil.equals(getProtoKey(), parameterisedProtoKey) ? this : create(getParameterName(), parameterisedProtoKey);
    }

    ParameterName getParameterName() {
        return this.parameterName;
    }

    boolean isInnerType() {
        ParameterName parameterName = getParameterName();
        return parameterName != null && parameterName.isInnerName();
    }

    @Override // com.reandroid.dex.key.Key
    public TypeKey getDeclaring() {
        TypeKey owner = getOwner();
        return owner == null ? getRawType() : owner;
    }

    @Override // com.reandroid.dex.key.ParameterisedKey
    public TypeKey getRawType() {
        ParameterName parameterName = getParameterName();
        if (parameterName == null || parameterName.isInnerName()) {
            return null;
        }
        return parameterName.getDeclaring();
    }

    public TypeKey getOwner() {
        return (TypeKey) CollectionUtil.getFirst(getInnerClassKeys());
    }

    private ParameterisedTypeKey changeParameterName(ParameterName parameterName) {
        return ObjectsUtil.equals(getParameterName(), parameterName) ? this : create(parameterName, getProtoKey());
    }

    private ParameterisedTypeKey changeParameterName(TypeKey typeKey) {
        TypeKey rawType = getRawType();
        return (rawType == null || ObjectsUtil.equals(rawType, typeKey)) ? this : changeParameterName(getParameterName().changeName(typeKey));
    }

    Iterator<TypeKey> getInnerClassKeys() {
        ParameterisedTypeKey returnType;
        if (!isInnerType() && (returnType = getProtoKey().getReturnType()) != null) {
            return returnType.getInnerClassKeys(getRawType());
        }
        return EmptyIterator.m187of();
    }

    Iterator<TypeKey> getInnerClassKeys(TypeKey typeKey) {
        if (typeKey == null || !isInnerType()) {
            return EmptyIterator.m187of();
        }
        TypeKey buildInnerClassKey = buildInnerClassKey(typeKey);
        ParameterisedTypeKey returnType = getProtoKey().getReturnType();
        if (returnType != null) {
            return CombiningIterator.two(returnType.getInnerClassKeys(buildInnerClassKey), SingleIterator.m208of(buildInnerClassKey));
        }
        return SingleIterator.m208of(buildInnerClassKey);
    }

    private TypeKey buildInnerClassKey(TypeKey typeKey) {
        ParameterName parameterName;
        if (typeKey == null || (parameterName = getParameterName()) == null || !parameterName.isInnerName()) {
            return null;
        }
        return TypeKey.create(typeKey.getTypeName().substring(0, r3.length() - 1) + parameterName.getName().replace('.', Typography.dollar) + ";");
    }

    public Iterator<TypeKey> getTypes() {
        return CombiningIterator.three(getInnerClassKeys(), SingleIterator.m208of(getRawType()), getProtoKey().getTypes());
    }

    void buildSignature(DalvikSignatureBuilder dalvikSignatureBuilder) {
        boolean z;
        ParameterName parameterName = getParameterName();
        if (parameterName != null) {
            parameterName.buildSignature(dalvikSignatureBuilder);
            z = parameterName.isTypeUse();
        } else {
            z = false;
        }
        getProtoKey().buildSignature(dalvikSignatureBuilder);
        if (z) {
            dalvikSignatureBuilder.append(';');
            dalvikSignatureBuilder.flushPending();
        }
    }

    private ParameterisedTypeKey replaceType(TypeKey typeKey, TypeKey typeKey2, TypeKey typeKey3) {
        ParameterisedProtoKey protoKey;
        ParameterisedTypeKey returnType;
        ParameterName parameterName = getParameterName();
        if (parameterName != null) {
            if (parameterName.isClassType()) {
                typeKey = parameterName.getDeclaring();
                if (typeKey2.equals(typeKey)) {
                    return changeParameterName(parameterName.changeName(typeKey3));
                }
            } else if (parameterName.isInnerName() && typeKey2.equals(typeKey)) {
                return changeParameterName(parameterName.changeName(typeKey3.getSimpleInnerName()));
            }
        }
        return (typeKey == null || (returnType = (protoKey = getProtoKey()).getReturnType()) == null || !returnType.isInnerType()) ? this : changeProtoKey(protoKey.changeReturnType(returnType.replaceType(returnType.buildInnerClassKey(typeKey), typeKey2, typeKey3)));
    }

    @Override // com.reandroid.dex.key.Key
    public ParameterisedTypeKey replaceKey(Key key, Key key2) {
        if (key.equals(this)) {
            return (ParameterisedTypeKey) key2;
        }
        if (key instanceof TypeKey) {
            this = replaceType(null, (TypeKey) key, (TypeKey) key2);
        }
        if (ObjectsUtil.equals(this.getRawType(), key)) {
            this = this.changeParameterName((TypeKey) key2);
        }
        return this.changeProtoKey(this.getProtoKey().replaceKey(key, key2));
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return getTypes();
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (obj == null) {
            return -1;
        }
        if (!(obj instanceof ParameterisedTypeKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        ParameterisedTypeKey parameterisedTypeKey = (ParameterisedTypeKey) obj;
        int compare = CompareUtil.compare(getParameterName(), parameterisedTypeKey.getParameterName());
        return compare == 0 ? CompareUtil.compare(getProtoKey(), parameterisedTypeKey.getProtoKey()) : compare;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ParameterisedTypeKey)) {
            return false;
        }
        ParameterisedTypeKey parameterisedTypeKey = (ParameterisedTypeKey) obj;
        return ObjectsUtil.equals(getParameterName(), parameterisedTypeKey.getParameterName()) && ObjectsUtil.equals(getProtoKey(), parameterisedTypeKey.getProtoKey());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getParameterName(), getProtoKey());
    }

    public String getComment() {
        StringBuilder sb = new StringBuilder();
        appendString(sb, true);
        return sb.toString();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        appendString(sb, false);
        return sb.toString();
    }

    void appendString(StringBuilder sb, boolean z) {
        boolean z2;
        ParameterName parameterName = getParameterName();
        if (parameterName != null) {
            parameterName.appendString(sb, z);
            z2 = parameterName.isTypeUse();
        } else {
            z2 = false;
        }
        getProtoKey().appendString(sb, z);
        if (z2) {
            sb.append(';');
        }
    }

    public static ParameterisedTypeKey create(ParameterName parameterName, ParameterisedProtoKey parameterisedProtoKey) {
        if (parameterisedProtoKey == null || parameterisedProtoKey.isBlank()) {
            if (parameterName == null) {
                return null;
            }
            parameterisedProtoKey = ParameterisedProtoKey.EMPTY;
        }
        return new ParameterisedTypeKey(parameterName, parameterisedProtoKey);
    }

    public static ParameterisedTypeKey read(SmaliReader smaliReader) throws IOException {
        int i;
        ParameterName readName = readName(smaliReader);
        ParameterisedProtoKey read = (smaliReader.finished() || !((i = smaliReader.get() & UByte.MAX_VALUE) == 60 || (i == 40 && readName == null))) ? null : ParameterisedProtoKey.read(smaliReader);
        if (readName != null && readName.isTypeUse()) {
            SmaliParseException.expect(smaliReader, ';');
        }
        ParameterisedTypeKey create = create(readName, read);
        if (create != null) {
            return create;
        }
        throw new SmaliParseException("Invalid ParameterisedTypeKey", smaliReader);
    }

    private static ParameterName readName(SmaliReader smaliReader) {
        if (isNameStop(smaliReader.getASCII(smaliReader.position()))) {
            return null;
        }
        ParameterName readWild = Wild.readWild(smaliReader);
        if (readWild == null) {
            readWild = InnerClassName.readInnerClassName(smaliReader);
        }
        if (readWild == null) {
            readWild = Definition.readDefinition(smaliReader);
        }
        if (readWild == null) {
            readWild = TypeUsePrimitive.readTypeUsePrimitive(smaliReader);
        }
        if (readWild == null) {
            readWild = TypeUseVariable.readTypeUseVariable(smaliReader);
        }
        return readWild == null ? TypeUse.readTypeUse(smaliReader) : readWild;
    }

    static abstract class ParameterName implements Key {
        private final String name;

        public ParameterName changeName(TypeKey typeKey) {
            return this;
        }

        public abstract ParameterName changeName(String str);

        @Override // com.reandroid.dex.key.Key
        public TypeKey getDeclaring() {
            return null;
        }

        public boolean isClassType() {
            return false;
        }

        boolean isInnerName() {
            return false;
        }

        boolean isTypeUse() {
            return false;
        }

        ParameterName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }

        public void buildSignature(DalvikSignatureBuilder dalvikSignatureBuilder) {
            appendString(dalvikSignatureBuilder.getStringBuilder(), false);
        }

        @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.append((CharSequence) getName());
        }

        public void appendString(StringBuilder sb, boolean z) {
            sb.append(getName());
        }

        @Override // com.reandroid.dex.key.Key, java.lang.Comparable
        public int compareTo(Object obj) {
            if (obj == this) {
                return 0;
            }
            if (obj == null) {
                return -1;
            }
            if (!getClass().isInstance(obj)) {
                return StringsUtil.compareToString(this, obj);
            }
            return CompareUtil.compare(getName(), ((ParameterName) obj).getName());
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (getClass().isInstance(obj)) {
                return ObjectsUtil.equals(getName(), ((ParameterName) obj).getName());
            }
            return false;
        }

        public int hashCode() {
            return ObjectsUtil.hash(getName());
        }

        public String toString() {
            return getName();
        }
    }

    static class Wild extends ParameterName {
        private final String comment;
        static final Wild SUPER = new Wild(Parameters.DEFAULT_OPTION_PREFIXES, "? super ");
        static final Wild EXTENDS = new Wild("+", "? extends ");
        static final Wild ANY = new Wild("*", "?;");

        Wild(String str, String str2) {
            super(str);
            this.comment = str2;
        }

        public String getComment() {
            return this.comment;
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public void appendString(StringBuilder sb, boolean z) {
            if (z) {
                sb.append(getComment());
            } else {
                sb.append(getName());
            }
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public Wild changeName(String str) {
            Wild wild;
            return (str.length() != 1 || getName().equals(str) || (wild = getWild(str.charAt(0))) == null) ? this : wild;
        }

        static Wild readWild(SmaliReader smaliReader) {
            int position = smaliReader.position();
            Wild wild = getWild(smaliReader.getASCII(position));
            if (wild == null) {
                return null;
            }
            smaliReader.position(position + 1);
            return wild;
        }

        static Wild getWild(char c) {
            if (c == '-') {
                return SUPER;
            }
            if (c == '+') {
                return EXTENDS;
            }
            if (c == '*') {
                return ANY;
            }
            return null;
        }
    }

    static class Definition extends ParameterName {
        private final int colons;

        Definition(String str, int i) {
            super(str);
            this.colons = i;
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public Definition changeName(String str) {
            return getName().equals(str) ? this : new Definition(str, this.colons);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public void appendString(StringBuilder sb, boolean z) {
            sb.append(getName());
            int i = this.colons;
            for (int i2 = 0; i2 < i; i2++) {
                sb.append(':');
            }
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            smaliWriter.append((CharSequence) getName());
            int i = this.colons;
            for (int i2 = 0; i2 < i; i2++) {
                smaliWriter.append(':');
            }
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public String toString() {
            StringBuilder sb = new StringBuilder();
            appendString(sb, false);
            return sb.toString();
        }

        static Definition readDefinition(SmaliReader smaliReader) {
            int position = smaliReader.position();
            int available = smaliReader.available() + position;
            int i = 0;
            int i2 = position;
            while (i2 < available) {
                char ascii = smaliReader.getASCII(i2);
                if (ascii != ':') {
                    if (i != 0 || isDefinitionStop(ascii)) {
                        break;
                    }
                } else {
                    i++;
                }
                i2++;
            }
            if (i == 0) {
                return null;
            }
            String readString = smaliReader.readString((i2 - position) - i);
            smaliReader.position(smaliReader.position() + i);
            return new Definition(readString, i);
        }

        static boolean isDefinitionStop(char c) {
            return ParameterisedTypeKey.isNameStop(c) || ParameterisedTypeKey.isWild(c) || c == '/' || c == '.';
        }
    }

    static class InnerClassName extends ParameterName {
        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        boolean isInnerName() {
            return true;
        }

        InnerClassName(String str) {
            super(str);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public void appendString(StringBuilder sb, boolean z) {
            String name = getName();
            if (z) {
                name = name.replace('.', Typography.dollar);
            }
            sb.append(name);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public InnerClassName changeName(String str) {
            if (!StringsUtil.isEmpty(str) && str.charAt(0) != '.') {
                str = "." + str;
            }
            return getName().equals(str) ? this : new InnerClassName(str);
        }

        static InnerClassName readInnerClassName(SmaliReader smaliReader) {
            int position = smaliReader.position();
            int available = smaliReader.available() + position;
            boolean z = true;
            int i = position;
            while (i < available) {
                char ascii = smaliReader.getASCII(i);
                if (ascii == '[') {
                    if (!z) {
                        break;
                    }
                    i++;
                } else {
                    if (z && ascii != '.') {
                        return null;
                    }
                    if (ParameterisedTypeKey.isNameStop(ascii) || ParameterisedTypeKey.isWild(ascii)) {
                        break;
                    }
                    i++;
                    z = false;
                }
            }
            if (i == position) {
                return null;
            }
            return new InnerClassName(smaliReader.readString(i - smaliReader.position()));
        }
    }

    static class TypeUse extends ParameterName {
        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        boolean isTypeUse() {
            return true;
        }

        TypeUse(String str) {
            super(str);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public TypeUse changeName(TypeKey typeKey) {
            return changeName(typeKey.getTypeName().substring(0, r3.length() - 1));
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public TypeUse changeName(String str) {
            return getName().equals(str) ? this : new TypeUse(str);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public boolean isClassType() {
            String name = getName();
            int length = name.length();
            int i = 0;
            while (i < length && name.charAt(i) == '[') {
                i++;
            }
            return i + 2 < length && name.charAt(i) == 'L';
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName, com.reandroid.dex.key.Key
        public TypeKey getDeclaring() {
            if (isClassType()) {
                return TypeKey.create(getName() + ";");
            }
            return null;
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public void buildSignature(DalvikSignatureBuilder dalvikSignatureBuilder) {
            boolean z;
            if (isClassType()) {
                dalvikSignatureBuilder.flush();
                z = true;
            } else {
                z = false;
            }
            dalvikSignatureBuilder.append(getName());
            if (z) {
                dalvikSignatureBuilder.markFlush();
            }
        }

        static TypeUse create(TypeKey typeKey) {
            if (typeKey == null || typeKey.isPrimitiveComponent()) {
                return null;
            }
            return new TypeUse(typeKey.getTypeName().substring(0, r2.length() - 1));
        }

        static TypeUse readTypeUse(SmaliReader smaliReader) {
            int position = smaliReader.position();
            int available = smaliReader.available() + position;
            boolean z = true;
            int i = position;
            while (i < available) {
                char ascii = smaliReader.getASCII(i);
                if (ascii != '[') {
                    if (isTypeUseStop(ascii)) {
                        break;
                    }
                    i++;
                    z = false;
                } else {
                    if (!z) {
                        break;
                    }
                    i++;
                }
            }
            if (i == position) {
                return null;
            }
            return new TypeUse(smaliReader.readString(i - position));
        }

        private static boolean isTypeUseStop(char c) {
            return ParameterisedTypeKey.isNameStop(c) || ParameterisedTypeKey.isWild(c);
        }
    }

    static class TypeUseVariable extends TypeUse {
        @Override // com.reandroid.dex.key.ParameterisedTypeKey.TypeUse, com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public boolean isClassType() {
            return false;
        }

        TypeUseVariable(String str) {
            super(str);
        }

        public String getVariableName() {
            String name = getName();
            int i = 0;
            while (name.charAt(i) == '[') {
                i++;
            }
            return name.substring(0, i) + name.substring(i + 1);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public void appendString(StringBuilder sb, boolean z) {
            if (z) {
                sb.append(getVariableName());
            } else {
                sb.append(getName());
            }
        }

        static TypeUseVariable readTypeUseVariable(SmaliReader smaliReader) {
            int position = smaliReader.position();
            int available = smaliReader.available() + position;
            boolean z = true;
            int i = position;
            char c = 0;
            while (i < available) {
                c = smaliReader.getASCII(i);
                if (c == '[') {
                    if (!z) {
                        break;
                    }
                    i++;
                } else {
                    if (z && c != 'T') {
                        return null;
                    }
                    if (isTypeUseVariableStop(c)) {
                        break;
                    }
                    i++;
                    z = false;
                }
            }
            if (i == position || !(c == ';' || c == '<')) {
                return null;
            }
            return new TypeUseVariable(smaliReader.readString(i - position));
        }

        private static boolean isTypeUseVariableStop(char c) {
            return ParameterisedTypeKey.isNameStop(c) || ParameterisedTypeKey.isWild(c) || c == '/' || c == '.';
        }
    }

    static class TypeUsePrimitive extends ParameterName {
        TypeUsePrimitive(String str) {
            super(str);
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName, com.reandroid.dex.key.Key
        public TypeKey getDeclaring() {
            return TypeKey.create(getName());
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public ParameterName changeName(String str) {
            return getName().equals(str) ? this : changeName(TypeKey.create(str));
        }

        @Override // com.reandroid.dex.key.ParameterisedTypeKey.ParameterName
        public ParameterName changeName(TypeKey typeKey) {
            if (typeKey == null || typeKey.equalsName(getName())) {
                return this;
            }
            if (typeKey.isPrimitiveComponent()) {
                return new TypeUsePrimitive(typeKey.getTypeName());
            }
            return TypeUse.create(typeKey);
        }

        static TypeUsePrimitive create(TypeKey typeKey) {
            if (typeKey == null || !typeKey.isPrimitiveComponent()) {
                return null;
            }
            return new TypeUsePrimitive(typeKey.getTypeName());
        }

        static TypeUsePrimitive readTypeUsePrimitive(SmaliReader smaliReader) {
            char ascii;
            int position = smaliReader.position();
            int available = smaliReader.available() + position;
            for (int i = position; i < available; i++) {
                char ascii2 = smaliReader.getASCII(i);
                if (ascii2 != '[') {
                    if (!TypeKey.isPrimitive(ascii2)) {
                        return null;
                    }
                    int i2 = i + 1;
                    if (i2 >= available || !((ascii = smaliReader.getASCII(i2)) == ';' || ascii == '<')) {
                        return new TypeUsePrimitive(smaliReader.readString(i2 - position));
                    }
                    return null;
                }
            }
            return null;
        }
    }
}
