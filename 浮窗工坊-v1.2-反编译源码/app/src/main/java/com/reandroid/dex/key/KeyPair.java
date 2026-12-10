package com.reandroid.dex.key;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.FilterIterator;
import java.io.IOException;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class KeyPair<T1 extends Key, T2 extends Key> implements SmaliFormat, Comparable<KeyPair<Key, Key>> {
    private T1 first;
    private T2 second;

    public KeyPair(T1 t1, T2 t2) {
        this.first = t1;
        this.second = t2;
    }

    public KeyPair(T1 t1) {
        this(t1, null);
    }

    public KeyPair() {
        this(null, null);
    }

    public T1 getFirst() {
        return this.first;
    }

    public void setFirst(T1 t1) {
        this.first = t1;
    }

    public T2 getSecond() {
        return this.second;
    }

    public void setSecond(T2 t2) {
        this.second = t2;
    }

    public KeyPair<T2, T1> flip() {
        return new KeyPair<>(getSecond(), getFirst());
    }

    public boolean isValid() {
        T2 second;
        if (getFirst() == null || (second = getSecond()) == null) {
            return false;
        }
        return !r0.equals(second);
    }

    public boolean isInstance(Class<?> cls) {
        T1 first = getFirst();
        if (first != null && !cls.isInstance(first)) {
            return false;
        }
        T1 first2 = getFirst();
        return ((first2 != null && !cls.isInstance(first2)) || first == null || first2 == null) ? false : true;
    }

    public int getDeclaringInnerDepth() {
        TypeKey declaring = getDeclaring();
        if (declaring != null) {
            return declaring.getInnerDepth();
        }
        return -1;
    }

    public TypeKey getDeclaring() {
        T1 first = getFirst();
        if (first != null) {
            return first.getDeclaring();
        }
        return null;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        T1 first = getFirst();
        if (first == null) {
            first = NullValueKey.INSTANCE;
        }
        first.append(smaliWriter);
        smaliWriter.append(' ');
        smaliWriter.append('=');
        smaliWriter.append(' ');
        T2 second = getSecond();
        if (second == null) {
            second = NullValueKey.INSTANCE;
        }
        second.append(smaliWriter);
    }

    public KeyPair<T1, T2> dualChecking() {
        return new DualChecking(this);
    }

    @Override // java.lang.Comparable
    public int compareTo(KeyPair<Key, Key> keyPair) {
        if (keyPair == null) {
            return -1;
        }
        if (keyPair == this) {
            return 0;
        }
        int compare = CompareUtil.compare(getFirst(), keyPair.getFirst());
        return compare == 0 ? CompareUtil.compare(getSecond(), keyPair.getSecond()) : compare;
    }

    public boolean equalsBoth(KeyPair<?, ?> keyPair) {
        if (this == keyPair) {
            return true;
        }
        return ObjectsUtil.equals(getFirst(), keyPair.getFirst()) && ObjectsUtil.equals(getSecond(), keyPair.getSecond());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof KeyPair) {
            return ObjectsUtil.equals(getFirst(), ((KeyPair) obj).getFirst());
        }
        return false;
    }

    public int hashCode() {
        return ObjectsUtil.hash(getFirst());
    }

    public String toString() {
        return getFirst() + " = " + getSecond();
    }

    public static KeyPair<?, ?> parse(String str) {
        byte b;
        if (str == null) {
            return null;
        }
        SmaliReader m157of = SmaliReader.m157of(str);
        m157of.skipWhitespaces();
        if (m157of.finished() || (b = m157of.get()) == 35 || b == 47 || m157of.indexOfBeforeLineEnd('=') < 0) {
            return null;
        }
        try {
            return read(m157of);
        } catch (IOException unused) {
            return null;
        }
    }

    public static KeyPair<?, ?> read(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        Key readOrNull = PackageKey.readOrNull(smaliReader);
        if (readOrNull == null) {
            readOrNull = KeyUtil.readKey(smaliReader);
        }
        smaliReader.skipWhitespaces();
        SmaliParseException.expect(smaliReader, '=');
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.finished()) {
            throw new SmaliParseException("Finished reading but expecting second key", smaliReader);
        }
        Key readOrNull2 = PackageKey.readOrNull(smaliReader);
        if (readOrNull2 == null) {
            readOrNull2 = KeyUtil.readKey(smaliReader);
        }
        if (readOrNull == NullValueKey.INSTANCE) {
            readOrNull = null;
        }
        if (readOrNull2 == NullValueKey.INSTANCE) {
            readOrNull2 = null;
        }
        KeyPair<?, ?> keyPair = new KeyPair<>(readOrNull, readOrNull2);
        return ((readOrNull instanceof PackageKey) || (readOrNull2 instanceof PackageKey)) ? keyPair.dualChecking() : keyPair;
    }

    public static <T extends Key, R extends Key> KeyPair<T, R> read(SmaliDirective smaliDirective, SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        Key readKey = readKey(smaliDirective, smaliReader);
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, '=');
        smaliReader.skipWhitespaces();
        Key readSecondKey = readSecondKey(readKey, smaliDirective, smaliReader);
        if (readKey == NullValueKey.INSTANCE) {
            readKey = null;
        }
        if (readSecondKey == NullValueKey.INSTANCE) {
            readSecondKey = null;
        }
        KeyPair<T1, T2> keyPair = new KeyPair<>(readKey, readSecondKey);
        if ((readKey instanceof PackageKey) || (readSecondKey instanceof PackageKey)) {
            keyPair = keyPair.dualChecking();
        }
        return (KeyPair) ObjectsUtil.cast(keyPair);
    }

    private static Key readSecondKey(Key key, SmaliDirective smaliDirective, SmaliReader smaliReader) throws IOException {
        if (smaliReader.finished()) {
            throw new SmaliParseException("Finished reading", smaliReader);
        }
        if ((key instanceof NamedTypeKey) && smaliReader.get() == 34) {
            return ((NamedTypeKey) key).changeName(StringKey.read(smaliReader));
        }
        return readKey(smaliDirective, smaliReader);
    }

    private static Key readKey(SmaliDirective smaliDirective, SmaliReader smaliReader) throws IOException {
        if (smaliReader.finished()) {
            throw new SmaliParseException("Finished reading", smaliReader);
        }
        PackageKey readOrNull = PackageKey.readOrNull(smaliReader);
        if (readOrNull != null) {
            return readOrNull;
        }
        if (smaliReader.get() == 110) {
            return NullValueKey.read(smaliReader);
        }
        if (smaliDirective == SmaliDirective.CLASS) {
            return TypeKey.read(smaliReader);
        }
        if (smaliDirective == SmaliDirective.FIELD) {
            return FieldKey.read(smaliReader);
        }
        if (smaliDirective == SmaliDirective.METHOD) {
            return MethodKey.read(smaliReader);
        }
        throw new IllegalArgumentException("Unimplemented directive: " + smaliDirective);
    }

    public static <E extends Key> Iterator<KeyPair<E, E>> instancesOf(final Class<E> cls, Iterator<KeyPair<?, ?>> it) {
        return (Iterator) ObjectsUtil.cast(FilterIterator.m191of(it, new Predicate() { // from class: com.reandroid.dex.key.KeyPair$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean isInstance;
                isInstance = ((KeyPair) obj).isInstance(cls);
                return isInstance;
            }
        }));
    }

    public static <E1 extends Key, E2 extends Key> Iterator<KeyPair<E2, E1>> flip(Iterator<KeyPair<E1, E2>> it) {
        return ComputeIterator.m186of(it, new Function() { // from class: com.reandroid.dex.key.KeyPair$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((KeyPair) obj).flip();
            }
        });
    }

    public static <E1 extends Key, E2 extends Key> List<KeyPair<E2, E1>> flip(Collection<KeyPair<E1, E2>> collection) {
        ArrayCollection arrayCollection = new ArrayCollection(collection.size());
        arrayCollection.addAll(flip(collection.iterator()));
        return arrayCollection;
    }

    public static class DualChecking<T1 extends Key, T2 extends Key> extends KeyPair<T1, T2> {
        private final KeyPair<T1, T2> mBase;

        @Override // com.reandroid.dex.key.KeyPair
        public KeyPair<T1, T2> dualChecking() {
            return this;
        }

        @Override // com.reandroid.dex.key.KeyPair, java.lang.Comparable
        public /* bridge */ /* synthetic */ int compareTo(KeyPair<Key, Key> keyPair) {
            return super.compareTo(keyPair);
        }

        public DualChecking(KeyPair<T1, T2> keyPair) {
            this.mBase = keyPair;
        }

        public KeyPair<T1, T2> getBase() {
            return this.mBase;
        }

        @Override // com.reandroid.dex.key.KeyPair
        public T1 getFirst() {
            return getBase().getFirst();
        }

        @Override // com.reandroid.dex.key.KeyPair
        public T2 getSecond() {
            return getBase().getSecond();
        }

        @Override // com.reandroid.dex.key.KeyPair
        public void setFirst(T1 t1) {
            getBase().setFirst(t1);
        }

        @Override // com.reandroid.dex.key.KeyPair
        public void setSecond(T2 t2) {
            getBase().setSecond(t2);
        }

        @Override // com.reandroid.dex.key.KeyPair
        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof KeyPair)) {
                return false;
            }
            KeyPair keyPair = (KeyPair) obj;
            return ObjectsUtil.equals(getFirst(), keyPair.getFirst()) && ObjectsUtil.equals(getFirst(), keyPair.getFirst());
        }

        @Override // com.reandroid.dex.key.KeyPair
        public int hashCode() {
            return ObjectsUtil.hash(getFirst(), getSecond());
        }
    }
}
