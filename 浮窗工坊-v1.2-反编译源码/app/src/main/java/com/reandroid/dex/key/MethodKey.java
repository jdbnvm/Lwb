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
import java.lang.reflect.Method;
import java.lang.reflect.Type;
import java.util.Iterator;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class MethodKey extends NamedTypeKey implements MemberKey {
    public static final MethodKey CLONE = new MethodKey(TypeKey.OBJECT, "clone", ProtoKey.emptyParameters(TypeKey.OBJECT));
    public static final MethodKey CONSTRUCTOR = new MethodKey(TypeKey.OBJECT, "<init>", ProtoKey.emptyParameters(TypeKey.TYPE_V));
    public static final MethodKey CONSTRUCTOR_STATIC = new MethodKey(TypeKey.OBJECT, "<clinit>", ProtoKey.emptyParameters(TypeKey.TYPE_V));
    public static final MethodKey EQUALS = new MethodKey(TypeKey.OBJECT, "equals", ProtoKey.create(TypeKey.TYPE_Z, TypeKey.OBJECT));
    public static final MethodKey FINALIZE = new MethodKey(TypeKey.OBJECT, "finalize", ProtoKey.emptyParameters(TypeKey.TYPE_V));
    public static final MethodKey GET_CLASS = new MethodKey(TypeKey.OBJECT, "getClass", ProtoKey.emptyParameters(TypeKey.CLASS));
    public static final MethodKey HASHCODE = new MethodKey(TypeKey.OBJECT, "hashCode", ProtoKey.emptyParameters(TypeKey.TYPE_I));
    public static final MethodKey NOTIFY = new MethodKey(TypeKey.OBJECT, "notify", ProtoKey.emptyParameters(TypeKey.TYPE_V));
    public static final MethodKey NOTIFY_ALL = new MethodKey(TypeKey.OBJECT, "notifyAll", ProtoKey.emptyParameters(TypeKey.TYPE_V));
    public static final MethodKey TO_STRING = new MethodKey(TypeKey.OBJECT, "toString", ProtoKey.emptyParameters(TypeKey.STRING));
    public static final MethodKey WAIT = new MethodKey(TypeKey.OBJECT, "wait", ProtoKey.emptyParameters(TypeKey.TYPE_V));
    public static final MethodKey WAIT_J = new MethodKey(TypeKey.OBJECT, "wait", ProtoKey.create(TypeKey.TYPE_V, TypeKey.TYPE_J));
    public static final MethodKey WAIT_J_I = new MethodKey(TypeKey.OBJECT, "wait", ProtoKey.create(TypeKey.TYPE_V, TypeKey.TYPE_J, TypeKey.TYPE_I));

    public MethodKey(TypeKey typeKey, StringKey stringKey, ProtoKey protoKey) {
        super(typeKey, stringKey, protoKey);
    }

    private MethodKey(TypeKey typeKey, String str, ProtoKey protoKey) {
        this(typeKey, StringKey.create(str), protoKey);
    }

    @Override // com.reandroid.dex.key.ProgramKey
    public ElementType getElementType() {
        return ElementType.METHOD;
    }

    public int getRegister(int i) {
        return getType().getRegister(i);
    }

    public int getParameterIndex(int i) {
        return getType().getParameterIndex(i);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public MethodKey changeDeclaring(TypeKey typeKey) {
        return (MethodKey) super.changeDeclaring(typeKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.MemberKey
    public MethodKey changeName(String str) {
        return (MethodKey) super.changeName(str);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public MethodKey changeName(StringKey stringKey) {
        return (MethodKey) super.changeName(stringKey);
    }

    public MethodKey changeParameters(TypeListKey typeListKey) {
        return changeType((TypeDescriptorKey) getType().changeParameters(typeListKey));
    }

    public MethodKey changeParameter(int i, TypeKey typeKey) {
        return changeType((TypeDescriptorKey) getType().changeParameter(i, typeKey));
    }

    public MethodKey changeProto(ProtoKey protoKey) {
        return changeType((TypeDescriptorKey) protoKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public MethodKey changeType(TypeDescriptorKey typeDescriptorKey) {
        return (MethodKey) super.changeType(typeDescriptorKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    protected NamedTypeKey newInstance(TypeKey typeKey, StringKey stringKey, TypeDescriptorKey typeDescriptorKey) {
        if (typeKey == null || !(typeDescriptorKey instanceof ProtoKey)) {
            return super.newInstance(typeKey, stringKey, typeDescriptorKey);
        }
        return create(typeKey, stringKey, (ProtoKey) typeDescriptorKey);
    }

    public MethodKey changeReturnType(TypeKey typeKey) {
        return changeType((TypeDescriptorKey) getType().changeReturnType(typeKey));
    }

    public MethodKey removeParameter(int i) {
        return changeType((TypeDescriptorKey) getType().removeParameter(i));
    }

    public ProtoKey getProto() {
        return getType();
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public ProtoKey getType() {
        return (ProtoKey) super.getType();
    }

    public TypeKey getReturnType() {
        return getType().getReturnType();
    }

    public TypeListKey getParameters() {
        return getType().getParameters();
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.MemberKey
    public String getName() {
        return getNameKey().getString();
    }

    public Iterator<TypeKey> parameters() {
        return getParameters().iterator();
    }

    public int getParametersCount() {
        return getParameters().size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TypeKey getParameter(int i) {
        return (TypeKey) getParameters().get(i);
    }

    public int getParameterRegistersCount() {
        return getType().getParameterRegistersCount();
    }

    public boolean isObjectMethod() {
        return isObjectMethod(this);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key
    public Iterator<Key> contents() {
        return CombiningIterator.singleThree(this, SingleIterator.m208of(getDeclaring()), SingleIterator.m208of(getNameKey()), getType().contents());
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key
    public MethodKey replaceKey(Key key, Key key2) {
        if (key.equals(this)) {
            return (MethodKey) key2;
        }
        MethodKey changeType = changeDeclaring(getDeclaring().replaceKey(key, key2)).changeType((TypeDescriptorKey) getType().replaceKey(key, key2));
        return ((key2 instanceof StringKey) && key.equals(changeType.getNameKey())) ? changeType.changeName((StringKey) key2) : changeType;
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getDeclaring().append(smaliWriter);
        smaliWriter.append("->");
        appendDefinition(smaliWriter);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public void appendDefinition(SmaliWriter smaliWriter) throws IOException {
        getNameKey().appendSimpleName(smaliWriter);
        getType().append(smaliWriter);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey, com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof MethodKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        MethodKey methodKey = (MethodKey) obj;
        int compare = CompareUtil.compare(getDeclaring(), methodKey.getDeclaring());
        if (compare != 0) {
            return compare;
        }
        int compare2 = CompareUtil.compare(getNameKey(), methodKey.getNameKey());
        return compare2 != 0 ? compare2 : CompareUtil.compare(getType(), methodKey.getType());
    }

    public int compareTo(Object obj, boolean z) {
        int compare;
        if (obj == null) {
            return -1;
        }
        if (obj == this) {
            return 0;
        }
        MethodKey methodKey = (MethodKey) obj;
        if (z && (compare = CompareUtil.compare(getDeclaring(), methodKey.getDeclaring())) != 0) {
            return compare;
        }
        int compare2 = CompareUtil.compare(getNameKey(), methodKey.getNameKey());
        return compare2 != 0 ? compare2 : CompareUtil.compare(getType(), methodKey.getType());
    }

    public boolean equalsIgnoreDeclaring(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        return ObjectsUtil.equals(getNameKey(), methodKey.getNameKey()) && ObjectsUtil.equals(getType(), methodKey.getType());
    }

    public boolean equalsIgnoreReturnType(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        if (ObjectsUtil.equals(getDeclaring(), methodKey.getDeclaring()) && ObjectsUtil.equals(getNameKey(), methodKey.getNameKey())) {
            return getType().equalsParameters(methodKey.getType());
        }
        return false;
    }

    public boolean equalsNameAndParameters(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        if (KeyUtil.matches(getName(), methodKey.getName())) {
            return TypeListKey.equalsIgnoreEmpty(getParameters(), methodKey.getParameters());
        }
        return false;
    }

    public boolean equalsIgnoreName(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        if (ObjectsUtil.equals(getDeclaring(), methodKey.getDeclaring())) {
            return ObjectsUtil.equals(getType(), methodKey.getType());
        }
        return false;
    }

    public boolean equalsName(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        return KeyUtil.matches(getName(), methodKey.getName());
    }

    public boolean equalsName(String str) {
        return KeyUtil.matches(getName(), str);
    }

    public boolean equalsProto(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        return ObjectsUtil.equals(getType(), methodKey.getType());
    }

    public boolean equalsDeclaring(TypeKey typeKey) {
        return ObjectsUtil.equals(getDeclaring(), typeKey);
    }

    public boolean equalsDeclaring(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        return ObjectsUtil.equals(getDeclaring(), methodKey.getDeclaring());
    }

    public boolean equalsReturnType(TypeKey typeKey) {
        return getType().equalsReturnType(typeKey);
    }

    public boolean equalsReturnType(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        if (methodKey == this) {
            return true;
        }
        return getType().equalsReturnType(methodKey.getType());
    }

    public boolean equals(Object obj, boolean z, boolean z2) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MethodKey)) {
            return false;
        }
        MethodKey methodKey = (MethodKey) obj;
        if (!ObjectsUtil.equals(getNameKey(), methodKey.getNameKey()) || !TypeListKey.equalsIgnoreEmpty(getParameters(), methodKey.getParameters())) {
            return false;
        }
        if (z && !ObjectsUtil.equals(getDeclaring(), methodKey.getDeclaring())) {
            return false;
        }
        if (z2) {
            return ObjectsUtil.equals(getReturnType(), methodKey.getReturnType());
        }
        return true;
    }

    public boolean equals(TypeKey typeKey, StringKey stringKey, ProtoKey protoKey) {
        return getDeclaring().equals(typeKey) && getNameKey().equals(stringKey) && getType().equals(protoKey);
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MethodKey)) {
            return false;
        }
        MethodKey methodKey = (MethodKey) obj;
        return ObjectsUtil.equals(getNameKey(), methodKey.getNameKey()) && ObjectsUtil.equals(getDeclaring(), methodKey.getDeclaring()) && ObjectsUtil.equals(getType(), methodKey.getType());
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public int hashCode() {
        return ObjectsUtil.hash(getDeclaring(), getNameKey(), getType());
    }

    @Override // com.reandroid.dex.key.NamedTypeKey
    public String toString() {
        return getDeclaring() + "->" + getNameKey().getAsSimpleName() + getType();
    }

    public static MethodKey parse(String str) {
        return parse(str, 0);
    }

    public static MethodKey parse(String str, int i) {
        int indexOf;
        TypeKey parseBinaryType;
        int length;
        int indexOf2;
        ProtoKey parse;
        if (str.length() - i < 6 || (!(str.charAt(i) == 'L' || str.charAt(i) == '[') || (indexOf = str.indexOf("->", i)) < 0 || (parseBinaryType = TypeKey.parseBinaryType(str, i, indexOf)) == null || (indexOf2 = str.indexOf(40, (length = i + parseBinaryType.getTypeName().length() + 2))) < 0)) {
            return null;
        }
        String substring = str.substring(length, indexOf2);
        if (str.indexOf(41, indexOf2) >= 0 && (parse = ProtoKey.parse(str, indexOf2)) != null) {
            return create(parseBinaryType, StringKey.create(substring), parse);
        }
        return null;
    }

    public static MethodKey convert(Method method) {
        TypeKey convert = TypeKey.convert(method.getDeclaringClass());
        TypeKey convert2 = TypeKey.convert(method.getGenericReturnType());
        Type[] genericParameterTypes = method.getGenericParameterTypes();
        int length = genericParameterTypes.length;
        TypeKey[] typeKeyArr = new TypeKey[length];
        for (int i = 0; i < length; i++) {
            typeKeyArr[i] = TypeKey.convert(genericParameterTypes[i]);
        }
        return create(convert, StringKey.create(method.getName()), ProtoKey.create(convert2, typeKeyArr));
    }

    public static MethodKey create(TypeKey typeKey, StringKey stringKey, Key key) {
        return create(typeKey, stringKey, (ProtoKey) key);
    }

    public static MethodKey create(TypeKey typeKey, StringKey stringKey, ProtoKey protoKey) {
        if (typeKey == null || stringKey == null || protoKey == null) {
            return null;
        }
        return new MethodKey(typeKey, stringKey, protoKey);
    }

    public static MethodKey create(TypeKey typeKey, String str, Key key) {
        return create(typeKey, StringKey.create(str), (ProtoKey) key);
    }

    public static MethodKey create(TypeKey typeKey, String str, ProtoKey protoKey) {
        return create(typeKey, StringKey.create(str), protoKey);
    }

    public static MethodKey read(SmaliReader smaliReader) throws IOException {
        TypeKey read = TypeKey.read(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, '-');
        SmaliParseException.expect(smaliReader, Typography.greater);
        smaliReader.skipWhitespacesOrComment();
        return create(read, StringKey.readSimpleName(smaliReader, '('), ProtoKey.read(smaliReader));
    }

    public static boolean isObjectMethod(MethodKey methodKey) {
        int parametersCount;
        if (methodKey == null || (parametersCount = methodKey.getParametersCount()) > 2) {
            return false;
        }
        if (parametersCount == 2) {
            return WAIT_J_I.equalsNameAndParameters(methodKey);
        }
        if (parametersCount == 1) {
            return EQUALS.equalsNameAndParameters(methodKey) || WAIT_J.equalsNameAndParameters(methodKey);
        }
        String name = methodKey.getName();
        return TO_STRING.equalsName(name) || HASHCODE.equalsName(name) || GET_CLASS.equalsName(name) || CLONE.equalsName(name) || CONSTRUCTOR.equalsName(name) || CONSTRUCTOR_STATIC.equalsName(name) || FINALIZE.equalsName(name) || WAIT.equalsName(name) || NOTIFY.equalsName(name) || NOTIFY_ALL.equalsName(name);
    }
}
