package com.reandroid.dex.key;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Comparator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class ArrayKey<T extends Key> extends KeyList<T> {
    private static final ArrayKey<?> EMPTY = new ArrayKey<>(EMPTY_ARRAY);

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.KeyList
    public /* bridge */ /* synthetic */ KeyList add(Key key) {
        return add((ArrayKey<T>) key);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.KeyList
    public /* bridge */ /* synthetic */ KeyList remove(Key key) {
        return remove((ArrayKey<T>) key);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.KeyList
    public /* bridge */ /* synthetic */ KeyList set(int i, Key key) {
        return set(i, (int) key);
    }

    protected ArrayKey(Key[] keyArr) {
        super(keyArr);
    }

    public int getInt(int i) {
        return ArrayKeyHelper.getInt(this, i);
    }

    public String getString(int i) {
        return ArrayKeyHelper.getString(this, i);
    }

    @Override // com.reandroid.dex.key.KeyList
    public ArrayKey<T> add(T t) {
        return (ArrayKey) super.add((ArrayKey<T>) t);
    }

    @Override // com.reandroid.dex.key.KeyList
    public ArrayKey<T> remove(T t) {
        return (ArrayKey) super.remove((ArrayKey<T>) t);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: remove */
    public ArrayKey<T> remove2(int i) {
        return (ArrayKey) super.remove2(i);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: removeIf */
    public ArrayKey<T> removeIf2(Predicate<? super T> predicate) {
        return (ArrayKey) super.removeIf2((Predicate) predicate);
    }

    @Override // com.reandroid.dex.key.KeyList
    public ArrayKey<T> set(int i, T t) {
        return (ArrayKey) super.set(i, (int) t);
    }

    @Override // com.reandroid.dex.key.KeyList
    public ArrayKey<T> setSize(int i, Key key) {
        return (ArrayKey) super.setSize(i, key);
    }

    @Override // com.reandroid.dex.key.KeyList
    public ArrayKey<T> sort(Comparator<? super T> comparator) {
        return (ArrayKey) super.sort((Comparator) comparator);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public ArrayKey<T> clearDuplicates2() {
        return (ArrayKey) super.clearDuplicates2();
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public ArrayKey<T> clearDuplicates2(Comparator<? super T> comparator) {
        return (ArrayKey) super.clearDuplicates2((Comparator) comparator);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public ArrayKey<T> newInstance2(Key[] keyArr) {
        if (getClass() != ArrayKey.class) {
            throw new RuntimeException("Method not implemented");
        }
        return create(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public Object[] asObject() {
        return (Object[]) super.asObject();
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        append(smaliWriter, ", ");
    }

    public void append(SmaliWriter smaliWriter, String str) throws IOException {
        int size = size();
        int i = 0;
        boolean z = false;
        while (i < size) {
            T t = get(i);
            if (z) {
                smaliWriter.append((CharSequence) str);
            }
            if (t == null) {
                smaliWriter.append("# null");
            } else {
                t.append(smaliWriter);
            }
            i++;
            z = true;
        }
    }

    @Override // com.reandroid.dex.key.KeyList
    public String toString() {
        return toString(", ");
    }

    public String toString(String str) {
        StringWriter stringWriter = new StringWriter();
        SmaliWriter smaliWriter = new SmaliWriter(stringWriter);
        try {
            append(smaliWriter, str);
            smaliWriter.close();
            return stringWriter.toString();
        } catch (IOException e) {
            return "# " + e.toString();
        }
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public ArrayKey<T> replaceKey(Key key, Key key2) {
        return (ArrayKey) super.replaceKey(key, key2);
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof ArrayKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        return compareElements((ArrayKey) obj);
    }

    @Override // com.reandroid.dex.key.KeyList
    public int hashCode() {
        return getHashCode();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof ArrayKey) {
            return equalsElements((ArrayKey) obj);
        }
        return false;
    }

    public static <E extends Key> ArrayKey<E> empty() {
        return (ArrayKey<E>) EMPTY;
    }

    public static <E extends Key> ArrayKey<E> create(Key... keyArr) {
        if (keyArr == null || keyArr.length == 0) {
            return empty();
        }
        return new ArrayKey<>(keyArr);
    }

    public static <E extends Key> ArrayKey<E> read(SmaliReader smaliReader, char c) throws IOException {
        return create(readElements(smaliReader, c));
    }

    public static Key[] readElements(SmaliReader smaliReader, char c) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.getASCII(smaliReader.position()) == c) {
            smaliReader.readASCII();
            return EMPTY_ARRAY;
        }
        ArrayCollection arrayCollection = new ArrayCollection();
        while (true) {
            arrayCollection.add(KeyUtil.readKey(smaliReader));
            smaliReader.skipWhitespacesOrComment();
            if (smaliReader.getASCII(smaliReader.position()) != c) {
                SmaliParseException.expect(smaliReader, ',');
            } else {
                SmaliParseException.expect(smaliReader, c);
                return (Key[]) arrayCollection.toArrayFill(new Key[arrayCollection.size()]);
            }
        }
    }

    public static <E extends Key> ArrayKey<E> parse(String str) {
        throw new RuntimeException("ArrayKey.parse not implemented");
    }
}
