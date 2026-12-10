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
public class MethodHandleKey implements Key {
    private final MethodHandleType handleType;
    private final Key member;

    private MethodHandleKey(MethodHandleType methodHandleType, Key key) {
        this.handleType = methodHandleType;
        this.member = key;
    }

    public MethodHandleType getHandleType() {
        return this.handleType;
    }

    public Key getMember() {
        return this.member;
    }

    public MethodHandleKey changeMember(Key key) {
        return getMember().equals(key) ? this : create(getHandleType(), key);
    }

    @Override // com.reandroid.dex.key.Key
    public TypeKey getDeclaring() {
        return getMember().getDeclaring();
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleOne(this, getMember().contents());
    }

    @Override // com.reandroid.dex.key.Key
    public MethodHandleKey replaceKey(Key key, Key key2) {
        if (equals(key)) {
            return (MethodHandleKey) key2;
        }
        return changeMember(getMember().replaceKey(key, key2));
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        append(smaliWriter, true);
    }

    public void append(SmaliWriter smaliWriter, boolean z) throws IOException {
        if (z) {
            getHandleType().append(smaliWriter);
        }
        smaliWriter.append('@');
        getMember().append(smaliWriter);
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof MethodHandleKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        MethodHandleKey methodHandleKey = (MethodHandleKey) obj;
        int compare = CompareUtil.compare(getHandleType(), methodHandleKey.getHandleType());
        return compare != 0 ? compare : CompareUtil.compare(getMember(), methodHandleKey.getMember());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MethodHandleKey)) {
            return false;
        }
        MethodHandleKey methodHandleKey = (MethodHandleKey) obj;
        return ObjectsUtil.equals(getHandleType(), methodHandleKey.getHandleType()) && ObjectsUtil.equals(getMember(), methodHandleKey.getMember());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getHandleType(), Integer.valueOf(getMember().hashCode()));
    }

    public String toString() {
        return getHandleType() + "@" + getMember();
    }

    public static MethodHandleKey create(MethodHandleType methodHandleType, Key key) {
        if (methodHandleType == null || key == null) {
            return null;
        }
        return new MethodHandleKey(methodHandleType, key);
    }

    public static MethodHandleKey read(SmaliReader smaliReader) throws IOException {
        MethodHandleType read = MethodHandleType.read(smaliReader);
        if (read == null) {
            return null;
        }
        SmaliParseException.expect(smaliReader, '@');
        return read(read, smaliReader);
    }

    public static MethodHandleKey read(MethodHandleType methodHandleType, SmaliReader smaliReader) throws IOException {
        Key read;
        if (methodHandleType.isField()) {
            read = FieldKey.read(smaliReader);
        } else {
            read = MethodKey.read(smaliReader);
        }
        return new MethodHandleKey(methodHandleType, read);
    }
}
