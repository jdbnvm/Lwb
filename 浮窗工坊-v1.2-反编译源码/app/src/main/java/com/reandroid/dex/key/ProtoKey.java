package com.reandroid.dex.key;

import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ProtoKey implements ProtoDescriptorKey {
    private final TypeListKey parameters;
    private final TypeKey returnType;

    private ProtoKey(TypeListKey typeListKey, TypeKey typeKey) {
        this.parameters = typeListKey;
        this.returnType = typeKey;
    }

    public int getRegister(int i) {
        int parametersCount = getParametersCount();
        if (i >= parametersCount) {
            i = parametersCount;
        }
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            i2 = getParameter(i3).isWide() ? i2 + 2 : i2 + 1;
        }
        return i2;
    }

    public int getParameterIndex(int i) {
        int parametersCount = getParametersCount();
        int i2 = 0;
        for (int i3 = 0; i3 < parametersCount; i3++) {
            if (i2 == i) {
                return i3;
            }
            i2 = getParameter(i3).isWide() ? i2 + 2 : i2 + 1;
        }
        return -1;
    }

    public ProtoKey removeParameter(int i) {
        return changeParameters(getParameters().remove2(i));
    }

    public ProtoKey changeParameters(TypeListKey typeListKey) {
        return TypeListKey.equalsIgnoreEmpty(getParameters(), typeListKey) ? this : create(typeListKey, getReturnType());
    }

    public ProtoKey changeParameter(int i, TypeKey typeKey) {
        return changeParameters(getParameters().set(i, typeKey));
    }

    public ProtoKey changeReturnType(TypeKey typeKey) {
        return getReturnType().equals(typeKey) ? this : create(getParameters(), typeKey);
    }

    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public TypeKey getReturnType() {
        return this.returnType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public TypeKey getParameter(int i) {
        return (TypeKey) getParameters().get(i);
    }

    @Override // com.reandroid.dex.key.ProtoDescriptorKey
    public TypeListKey getParameters() {
        return this.parameters;
    }

    public Iterator<TypeKey> iterator() {
        return getParameters().iterator();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String getShorty() {
        TypeListKey parameters = getParameters();
        int size = parameters.size() + 1;
        char[] cArr = new char[size];
        cArr[0] = getReturnType().shorty();
        for (int i = 1; i < size; i++) {
            cArr[i] = ((TypeKey) parameters.get(i - 1)).shorty();
        }
        return new String(cArr);
    }

    public String getDetailedShorty() {
        return getDetailedShorty(null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String getDetailedShorty(Predicate<TypeKey> predicate) {
        StringBuilder sb = new StringBuilder();
        getReturnType().appendDetailedShorty(sb, predicate);
        TypeListKey parameters = getParameters();
        int size = parameters.size();
        for (int i = 0; i < size; i++) {
            ((TypeKey) parameters.get(i)).appendDetailedShorty(sb, predicate);
        }
        return sb.toString();
    }

    public int getParameterRegistersCount() {
        Iterator<TypeKey> it = iterator();
        int i = 0;
        while (it.hasNext()) {
            i = it.next().isWide() ? i + 2 : i + 1;
        }
        return i;
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<Key> contents() {
        return CombiningIterator.singleThree(this, SingleIterator.m208of(StringKey.create(getShorty())), iterator(), SingleIterator.m208of(getReturnType()));
    }

    @Override // com.reandroid.dex.key.Key
    public ProtoKey replaceKey(Key key, Key key2) {
        if (key.equals(this)) {
            return (ProtoKey) key2;
        }
        return changeReturnType(getReturnType().replaceKey(key, key2)).changeParameters(getParameters().replaceKey(key, key2));
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append('(');
        smaliWriter.appendAll(iterator(), false);
        smaliWriter.append(')');
        getReturnType().append(smaliWriter);
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof ProtoKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        ProtoKey protoKey = (ProtoKey) obj;
        int compare = CompareUtil.compare(getReturnType(), protoKey.getReturnType());
        return compare != 0 ? compare : CompareUtil.compare(getParameters(), protoKey.getParameters());
    }

    public boolean equalsReturnType(TypeKey typeKey) {
        return getReturnType().equals(typeKey);
    }

    public boolean equalsReturnType(ProtoKey protoKey) {
        if (protoKey == null) {
            return false;
        }
        if (protoKey == this) {
            return true;
        }
        return getReturnType().equals(protoKey.getReturnType());
    }

    public boolean equalsParameters(TypeListKey typeListKey) {
        return TypeListKey.equalsIgnoreEmpty(getParameters(), typeListKey);
    }

    public boolean equalsParameters(ProtoKey protoKey) {
        if (protoKey == null) {
            return false;
        }
        if (protoKey == this) {
            return true;
        }
        return TypeListKey.equalsIgnoreEmpty(getParameters(), protoKey.getParameters());
    }

    public boolean equals(TypeKey typeKey, TypeListKey typeListKey) {
        if (!getReturnType().equals(typeKey)) {
            return false;
        }
        TypeListKey parameters = getParameters();
        if (typeListKey == null) {
            return parameters.isEmpty();
        }
        return parameters.equals(typeListKey);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ProtoKey)) {
            return false;
        }
        ProtoKey protoKey = (ProtoKey) obj;
        return ObjectsUtil.equals(getReturnType(), protoKey.getReturnType()) && ObjectsUtil.equals(getParameters(), protoKey.getParameters());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getParameters(), getReturnType());
    }

    public String toString() {
        return getParameters().toString() + getReturnType();
    }

    public static ProtoKey create(TypeKey typeKey, TypeKey... typeKeyArr) {
        return create(TypeListKey.create((Key[]) typeKeyArr), typeKey);
    }

    public static ProtoKey create(TypeListKey typeListKey, TypeKey typeKey) {
        if (typeKey == null) {
            return null;
        }
        if (typeListKey == null) {
            typeListKey = TypeListKey.empty();
        }
        return new ProtoKey(typeListKey, typeKey);
    }

    public static ProtoKey emptyParameters(TypeKey typeKey) {
        return create(TypeListKey.empty(), typeKey);
    }

    public static ProtoKey parse(String str) {
        if (str == null) {
            return null;
        }
        return parse(str, 0);
    }

    public static ProtoKey parse(String str, int i) {
        int indexOf;
        TypeListKey parseParameters;
        TypeKey parseBinaryType;
        if (str.length() - i < 3 || str.charAt(i) != '(' || (indexOf = str.indexOf(41, i)) < 0 || (parseParameters = TypeListKey.parseParameters(str, i + 1, indexOf)) == null || (parseBinaryType = TypeKey.parseBinaryType(str, indexOf + 1, str.length())) == null) {
            return null;
        }
        return create(parseParameters, parseBinaryType);
    }

    public static ProtoKey read(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        TypeListKey readParameters = TypeListKey.readParameters(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        return create(readParameters, TypeKey.read(smaliReader));
    }
}
