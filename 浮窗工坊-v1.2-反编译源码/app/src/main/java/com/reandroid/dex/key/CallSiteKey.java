package com.reandroid.dex.key;

import com.reandroid.dex.common.MethodHandleType;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class CallSiteKey implements Key {
    private final BootstrapMethodKey bootstrap;
    private final NamedTypeKey nameAndType;

    private CallSiteKey(NamedTypeKey namedTypeKey, BootstrapMethodKey bootstrapMethodKey) {
        this.nameAndType = namedTypeKey;
        this.bootstrap = bootstrapMethodKey;
    }

    public NamedTypeKey getNameAndType() {
        return this.nameAndType;
    }

    public BootstrapMethodKey getBootstrap() {
        return this.bootstrap;
    }

    public MethodHandleKey getMethodHandle() {
        return getBootstrap().getMethodHandle();
    }

    public String getName() {
        return getNameAndType().getName();
    }

    public Key getType() {
        return getNameAndType().getType();
    }

    public ArrayKey<?> getArguments() {
        return getBootstrap().getArguments();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ArrayKey<?> toArrayKey() {
        ArrayKey<?> arguments = getArguments();
        int size = arguments.size();
        Key[] keyArr = new Key[size + 3];
        keyArr[0] = getMethodHandle();
        NamedTypeKey nameAndType = getNameAndType();
        keyArr[1] = nameAndType.getNameKey();
        keyArr[2] = nameAndType.getType();
        for (int i = 0; i < size; i++) {
            keyArr[i + 3] = arguments.get(i);
        }
        return ArrayKey.create(keyArr);
    }

    public CallSiteKey changeNamedKey(NamedTypeKey namedTypeKey) {
        return namedTypeKey.equals(getNameAndType()) ? this : create(namedTypeKey, getBootstrap());
    }

    public CallSiteKey changeBootstrap(BootstrapMethodKey bootstrapMethodKey) {
        return bootstrapMethodKey.equals(getBootstrap()) ? this : create(getNameAndType(), bootstrapMethodKey);
    }

    public CallSiteKey changeMethodHandle(MethodHandleKey methodHandleKey) {
        return changeBootstrap(getBootstrap().changeMethodHandle(methodHandleKey));
    }

    public CallSiteKey changeName(StringKey stringKey) {
        return changeNamedKey(getNameAndType().changeName(stringKey));
    }

    public CallSiteKey changeType(TypeDescriptorKey typeDescriptorKey) {
        return changeNamedKey(getNameAndType().changeType(typeDescriptorKey));
    }

    public CallSiteKey changeArguments(ArrayKey<?> arrayKey) {
        return changeBootstrap(getBootstrap().changeArguments(arrayKey));
    }

    /* JADX WARN: Type inference failed for: r5v0, types: [com.reandroid.dex.key.Key] */
    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append('(');
        getNameAndType().getNameKey().append(smaliWriter);
        smaliWriter.append(", ");
        getType().append(smaliWriter);
        ArrayKey<?> arguments = getArguments();
        int size = arguments.size();
        for (int i = 0; i < size; i++) {
            if (i != 0) {
                smaliWriter.append(", ");
            }
            arguments.get(i).append(smaliWriter);
        }
        smaliWriter.append(')');
        getMethodHandle().append(smaliWriter, false);
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleTwo(this, getNameAndType().contents(), getBootstrap().contents());
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof CallSiteKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        CallSiteKey callSiteKey = (CallSiteKey) obj;
        int compare = CompareUtil.compare(getBootstrap(), callSiteKey.getBootstrap());
        return compare == 0 ? CompareUtil.compare(getNameAndType(), callSiteKey.getNameAndType()) : compare;
    }

    public boolean equals(NamedTypeKey namedTypeKey, BootstrapMethodKey bootstrapMethodKey) {
        return getNameAndType().equals(namedTypeKey) && getBootstrap().equals(bootstrapMethodKey);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CallSiteKey)) {
            return false;
        }
        CallSiteKey callSiteKey = (CallSiteKey) obj;
        return ObjectsUtil.equals(getBootstrap(), callSiteKey.getBootstrap()) && ObjectsUtil.equals(getNameAndType(), callSiteKey.getNameAndType());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getBootstrap(), getNameAndType());
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("(");
        sb.append(getNameAndType().getNameKey());
        sb.append(", ");
        sb.append(getType());
        ArrayKey<?> arguments = getArguments();
        if (!arguments.isEmpty()) {
            sb.append(", ");
            sb.append(arguments.toString(", "));
        }
        sb.append(")@");
        MethodHandleKey methodHandle = getMethodHandle();
        if (methodHandle != null) {
            sb.append(methodHandle.getMember());
        } else {
            sb.append("null");
        }
        return sb.toString();
    }

    public static CallSiteKey create(NamedTypeKey namedTypeKey, BootstrapMethodKey bootstrapMethodKey) {
        if (namedTypeKey == null || bootstrapMethodKey == null) {
            return null;
        }
        return new CallSiteKey(namedTypeKey, bootstrapMethodKey);
    }

    public static CallSiteKey create(StringKey stringKey, TypeDescriptorKey typeDescriptorKey, BootstrapMethodKey bootstrapMethodKey) {
        if (stringKey == null || typeDescriptorKey == null || bootstrapMethodKey == null) {
            return null;
        }
        return create(NamedTypeKey.create(stringKey, typeDescriptorKey), bootstrapMethodKey);
    }

    public static CallSiteKey create(NamedTypeKey namedTypeKey, ArrayKey<?> arrayKey, MethodHandleKey methodHandleKey) {
        if (namedTypeKey == null || methodHandleKey == null) {
            return null;
        }
        return create(namedTypeKey, BootstrapMethodKey.create(arrayKey, methodHandleKey));
    }

    public static CallSiteKey create(StringKey stringKey, TypeDescriptorKey typeDescriptorKey, ArrayKey<?> arrayKey, MethodHandleKey methodHandleKey) {
        if (stringKey == null || typeDescriptorKey == null || methodHandleKey == null) {
            return null;
        }
        return create(stringKey, typeDescriptorKey, BootstrapMethodKey.create(arrayKey, methodHandleKey));
    }

    public static CallSiteKey read(SmaliReader smaliReader) throws IOException {
        MethodHandleType methodHandleType;
        smaliReader.skipWhitespaces();
        readCallSiteLabel(smaliReader);
        SmaliParseException.expect(smaliReader, '(');
        NamedTypeKey readCall = NamedTypeKey.readCall(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, ',');
        ArrayKey read = ArrayKey.read(smaliReader, ')');
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, '@');
        if (readCall.getType() instanceof TypeKey) {
            methodHandleType = MethodHandleType.STATIC_GET;
        } else {
            methodHandleType = MethodHandleType.INVOKE_STATIC;
        }
        return create(readCall, (ArrayKey<?>) read, MethodHandleKey.read(methodHandleType, smaliReader));
    }

    public static CallSiteKey parse(String str) {
        throw new RuntimeException("CallSiteKey.parse not implemented");
    }

    private static String readCallSiteLabel(SmaliReader smaliReader) throws IOException {
        int position = smaliReader.position();
        if (smaliReader.getASCII(position) == '(') {
            return null;
        }
        int indexOfBeforeLineEnd = smaliReader.indexOfBeforeLineEnd('(');
        if (indexOfBeforeLineEnd < 0) {
            throw new SmaliParseException("Expecting call site", smaliReader);
        }
        return smaliReader.readString(indexOfBeforeLineEnd - position);
    }
}
