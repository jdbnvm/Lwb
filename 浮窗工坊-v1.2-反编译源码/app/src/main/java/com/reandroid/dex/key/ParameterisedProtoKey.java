package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class ParameterisedProtoKey extends ArrayKey<ParameterisedTypeKey> implements ParameterisedKey, ProtoDescriptorKey {
    public static final ParameterisedProtoKey EMPTY = new ParameterisedProtoKey(false, null, EMPTY_ARRAY);
    private final boolean method;
    private final ParameterisedTypeKey returnType;

    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public KeyList<ParameterisedTypeKey> getParameters() {
        return this;
    }

    private ParameterisedProtoKey(boolean z, ParameterisedTypeKey parameterisedTypeKey, Key[] keyArr) {
        super(keyArr);
        this.method = z;
        this.returnType = parameterisedTypeKey;
    }

    public boolean isMethod() {
        return this.method;
    }

    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public ParameterisedTypeKey getReturnType() {
        return this.returnType;
    }

    public ParameterisedProtoKey changeReturnType(ParameterisedTypeKey parameterisedTypeKey) {
        return ObjectsUtil.equals(getReturnType(), parameterisedTypeKey) ? this : create(isMethod(), parameterisedTypeKey, getElements());
    }

    public boolean isBlank() {
        return isEmpty() && getReturnType() == null;
    }

    public Iterator<TypeKey> getTypes() {
        Iterator<TypeKey> m187of;
        ParameterisedTypeKey returnType = getReturnType();
        if (returnType != null) {
            m187of = returnType.getTypes();
        } else {
            m187of = EmptyIterator.m187of();
        }
        return CombiningIterator.two(new IterableIterator<ParameterisedTypeKey, TypeKey>(iterator()) { // from class: com.reandroid.dex.key.ParameterisedProtoKey.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<TypeKey> iterator(ParameterisedTypeKey parameterisedTypeKey) {
                return parameterisedTypeKey.getTypes();
            }
        }, m187of);
    }

    @Override // com.reandroid.dex.key.ParameterisedKey
    public ProtoKey getRawType() {
        ParameterisedTypeKey returnType;
        TypeKey declaring;
        if (!isMethod() || (returnType = getReturnType()) == null || (declaring = returnType.getDeclaring()) == null) {
            return null;
        }
        int parametersCount = getParametersCount();
        TypeKey[] typeKeyArr = new TypeKey[parametersCount];
        for (int i = 0; i < parametersCount; i++) {
            typeKeyArr[i] = getParameter(i).getDeclaring();
        }
        return ProtoKey.create(declaring, typeKeyArr);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public ParameterisedTypeKey getParameter(int i) {
        return (ParameterisedTypeKey) get(i);
    }

    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public int getParametersCount() {
        return size();
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public ParameterisedProtoKey replaceKey(Key key, Key key2) {
        ParameterisedProtoKey parameterisedProtoKey = (ParameterisedProtoKey) super.replaceKey(key, key2);
        ParameterisedTypeKey returnType = parameterisedProtoKey.getReturnType();
        return returnType != null ? parameterisedProtoKey.changeReturnType(returnType.replaceKey(key, key2)) : parameterisedProtoKey;
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleOne(getRawType(), super.contents());
    }

    /* JADX WARN: Multi-variable type inference failed */
    void buildSignature(DalvikSignatureBuilder dalvikSignatureBuilder) {
        ParameterisedTypeKey returnType = getReturnType();
        if (isBlank()) {
            return;
        }
        if (returnType != null && returnType.isInnerType()) {
            dalvikSignatureBuilder.flushPending();
        }
        boolean isMethod = isMethod();
        dalvikSignatureBuilder.append(isMethod ? '(' : Typography.less);
        dalvikSignatureBuilder.flushPending();
        int size = size();
        for (int i = 0; i < size; i++) {
            ((ParameterisedTypeKey) get(i)).buildSignature(dalvikSignatureBuilder);
        }
        dalvikSignatureBuilder.append(isMethod ? ')' : Typography.greater);
        if (returnType != null) {
            returnType.buildSignature(dalvikSignatureBuilder);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    void appendString(StringBuilder sb, boolean z) {
        ParameterisedTypeKey returnType = getReturnType();
        if (isBlank()) {
            return;
        }
        boolean isMethod = isMethod();
        sb.append(isMethod ? '(' : Typography.less);
        int size = size();
        for (int i = 0; i < size; i++) {
            ((ParameterisedTypeKey) get(i)).appendString(sb, z);
        }
        sb.append(isMethod ? ')' : Typography.greater);
        if (returnType != null) {
            returnType.appendString(sb, z);
        }
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (obj == null) {
            return -1;
        }
        if (!(obj instanceof ParameterisedProtoKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        ParameterisedProtoKey parameterisedProtoKey = (ParameterisedProtoKey) obj;
        int compare = CompareUtil.compare(getReturnType(), parameterisedProtoKey.getReturnType());
        return compare == 0 ? super.compareElements(parameterisedProtoKey) : compare;
    }

    @Override // com.reandroid.dex.key.ArrayKey
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ParameterisedProtoKey)) {
            return false;
        }
        ParameterisedProtoKey parameterisedProtoKey = (ParameterisedProtoKey) obj;
        return ObjectsUtil.equals(getReturnType(), parameterisedProtoKey.getReturnType()) && equalsElements(parameterisedProtoKey);
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public int hashCode() {
        return (ObjectsUtil.hash(getReturnType()) * 31) + getHashCode();
    }

    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    public String toString() {
        StringBuilder sb = new StringBuilder();
        appendString(sb, false);
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.reandroid.dex.key.ArrayKey, com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public ParameterisedProtoKey newInstance2(Key[] keyArr) {
        boolean isMethod = isMethod();
        ParameterisedTypeKey returnType = getReturnType();
        if (keyArr.length == 0) {
            if (!isMethod && returnType == null) {
                return EMPTY;
            }
            keyArr = EMPTY_ARRAY;
        }
        return new ParameterisedProtoKey(isMethod, returnType, keyArr);
    }

    public static ParameterisedProtoKey create(boolean z, ParameterisedTypeKey parameterisedTypeKey, Key[] keyArr) {
        if (keyArr == null || keyArr.length == 0) {
            if (parameterisedTypeKey == null) {
                return EMPTY;
            }
            keyArr = EMPTY_ARRAY;
        }
        return new ParameterisedProtoKey(z, parameterisedTypeKey, keyArr);
    }

    public static ParameterisedProtoKey read(SmaliReader smaliReader) throws IOException {
        char readASCII = smaliReader.readASCII();
        if (readASCII != '<' && readASCII != '(') {
            smaliReader.position(smaliReader.position() - 1);
            throw new SmaliParseException("Expecting '<' or '(", smaliReader);
        }
        char c = readASCII == '<' ? Typography.greater : ')';
        ArrayCollection arrayCollection = null;
        while (!smaliReader.finished() && smaliReader.get() != c) {
            if (arrayCollection == null) {
                arrayCollection = new ArrayCollection();
            }
            arrayCollection.add(ParameterisedTypeKey.read(smaliReader));
        }
        SmaliParseException.expect(smaliReader, c);
        return create(c == ')', (c == ')' || (!smaliReader.finished() && smaliReader.get() == 46)) ? ParameterisedTypeKey.read(smaliReader) : null, arrayCollection != null ? (Key[]) arrayCollection.toArrayFill(new Key[arrayCollection.size()]) : null);
    }
}
