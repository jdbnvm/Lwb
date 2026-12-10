package com.reandroid.dex.key;

import com.reandroid.dex.key.Key;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayIterator;
import com.reandroid.utils.collection.ArraySort;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public abstract class KeyList<T extends Key> implements Key, Iterable<T> {
    static final Key[] EMPTY_ARRAY = new Key[0];
    private final Key[] elements;
    private int mHash;
    private final Key[] sortedElements;

    abstract KeyList<T> newInstance(Key[] keyArr);

    public KeyList(Key[] keyArr, boolean z) {
        this.elements = keyArr;
        this.sortedElements = z ? sortElements(keyArr) : null;
    }

    public KeyList(Key[] keyArr) {
        this(keyArr, false);
    }

    public T get(int i) {
        Key[] keyArr = this.elements;
        if (i < 0 || i >= keyArr.length) {
            return null;
        }
        return (T) keyArr[i];
    }

    public int size() {
        return this.elements.length;
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    @Override // java.lang.Iterable
    public Iterator<T> iterator() {
        return ArrayIterator.m179of(this.elements);
    }

    public Iterator<T> iterator(Predicate<? super T> predicate) {
        return ArrayIterator.m181of(this.elements, predicate);
    }

    public <T1 extends Key> Iterator<T1> iterator(Class<T1> cls) {
        return InstanceIterator.m194of(iterator(), cls);
    }

    public int indexOf(Object obj) {
        Key[] keyArr = this.elements;
        int length = keyArr.length;
        for (int i = 0; i < length; i++) {
            if (ObjectsUtil.equals(keyArr[i], obj)) {
                return i;
            }
        }
        return -1;
    }

    public boolean contains(Object obj) {
        for (Key key : this.elements) {
            if (ObjectsUtil.equals(key, obj)) {
                return true;
            }
        }
        return false;
    }

    public KeyList<T> setSize(int i, Key key) {
        if (i == size() || key == null) {
            return this;
        }
        Key[] keyArr = this.elements;
        int min = NumbersUtil.min(i, keyArr.length);
        Key[] newArray = newArray(i);
        for (int i2 = 0; i2 < min; i2++) {
            newArray[i2] = keyArr[i2];
        }
        while (min < i) {
            newArray[min] = key;
            min++;
        }
        return newInstance(newArray);
    }

    public KeyList<T> set(int i, T t) {
        if (ObjectsUtil.equals(t, get(i))) {
            return this;
        }
        Key[] keyArr = (Key[]) this.elements.clone();
        keyArr[i] = t;
        return newInstance(keyArr);
    }

    public KeyList<T> add(T t) {
        Key[] keyArr = this.elements;
        int length = keyArr.length;
        Key[] newArray = newArray(length + 1);
        for (int i = 0; i < length; i++) {
            newArray[i] = keyArr[i];
        }
        newArray[length] = t;
        return newInstance(newArray);
    }

    public KeyList<T> add(int i, T t) {
        if (t == null) {
            return this;
        }
        Key[] keyArr = this.elements;
        int length = keyArr.length;
        if (i > length) {
            i = length;
        }
        int i2 = length + 1;
        Key[] newArray = newArray(i2);
        if (i < 0) {
            i = 0;
        }
        for (int i3 = 0; i3 < i; i3++) {
            newArray[i3] = keyArr[i3];
        }
        newArray[i] = t;
        while (true) {
            i++;
            if (i < i2) {
                newArray[i] = keyArr[i - 1];
            } else {
                return newInstance(newArray);
            }
        }
    }

    public KeyList<T> remove(T t) {
        return remove(indexOf(t));
    }

    public KeyList<T> remove(int i) {
        Key[] keyArr;
        int length;
        if (i < 0 || i >= (length = (keyArr = this.elements).length)) {
            return this;
        }
        if (length == 1) {
            return newInstance(newArray(0));
        }
        Key[] newArray = newArray(length - 1);
        int i2 = 0;
        for (int i3 = 0; i3 < length; i3++) {
            if (i3 != i) {
                newArray[i2] = keyArr[i3];
                i2++;
            }
        }
        return newInstance(newArray);
    }

    public KeyList<T> removeIf(Predicate<? super T> predicate) {
        Key[] keyArr = this.elements;
        int length = keyArr.length;
        if (length != 0) {
            Key[] keyArr2 = null;
            int i = 0;
            for (int i2 = 0; i2 < length; i2++) {
                Key key = keyArr[i2];
                if (predicate.test(key)) {
                    if (keyArr2 == null) {
                        keyArr2 = (Key[]) keyArr.clone();
                        i = i2;
                    }
                } else if (keyArr2 != null) {
                    keyArr2[i] = key;
                    i++;
                }
            }
            if (keyArr2 != null) {
                Key[] newArray = newArray(i);
                int length2 = newArray.length;
                for (int i3 = 0; i3 < length2; i3++) {
                    newArray[i3] = keyArr2[i3];
                }
                return newInstance(newArray);
            }
        }
        return this;
    }

    public T getDuplicate() {
        Key[] sortedElements = getSortedElements();
        int length = sortedElements.length;
        if (length < 2) {
            return null;
        }
        Key key = sortedElements[0];
        int i = 1;
        while (i < length) {
            T t = (T) sortedElements[i];
            if (ObjectsUtil.equals(key, t)) {
                return t;
            }
            i++;
            key = t;
        }
        return null;
    }

    public KeyList<T> clearDuplicates() {
        return clearDuplicates(CompareUtil.getComparableComparator());
    }

    public KeyList<T> clearDuplicates(Comparator<? super T> comparator) {
        Key[] sortedElements = getSortedElements();
        if (sortedElements.length >= 2) {
            Key[] sortElements = sortElements(sortedElements, comparator);
            if (sortElements == null) {
                sortElements = getSortedElements();
            }
            Comparator comparator2 = (Comparator) ObjectsUtil.cast(comparator);
            int length = sortElements.length;
            Key key = sortElements[0];
            int i = 1;
            Key[] keyArr = null;
            while (i < length) {
                Key key2 = sortElements[i];
                if (comparator2.compare(key, key2) == 0) {
                    if (keyArr == null) {
                        keyArr = (Key[]) sortElements.clone();
                    }
                    keyArr[i] = null;
                }
                i++;
                key = key2;
            }
            if (keyArr != null) {
                return newInstance(removeNulls(keyArr));
            }
        }
        return this;
    }

    public KeyList<T> sorted() {
        Key[] keyArr = this.sortedElements;
        return keyArr == null ? this : newInstance(keyArr);
    }

    public KeyList<T> sort(Comparator<? super T> comparator) {
        Key[] keyArr = this.elements;
        int length = keyArr.length;
        if (length >= 2) {
            Key key = keyArr[0];
            int i = 1;
            while (i < length) {
                Key key2 = keyArr[i];
                if (comparator.compare(key, key2) > 0) {
                    Key[] keyArr2 = (Key[]) keyArr.clone();
                    ArraySort.sort(keyArr2, comparator);
                    return newInstance(keyArr2);
                }
                i++;
                key = key2;
            }
        }
        return this;
    }

    private Key[] getSortedElements() {
        Key[] keyArr = this.sortedElements;
        return keyArr == null ? this.elements : keyArr;
    }

    Key[] getElements() {
        return this.elements;
    }

    private Key[] newArray(int i) {
        if (i == 0) {
            return EMPTY_ARRAY;
        }
        return new Key[i];
    }

    @Override // com.reandroid.dex.key.Key
    public Object asObject() {
        int size = size();
        Object[] objArr = new Object[size];
        for (int i = 0; i < size; i++) {
            objArr[i] = get(i).asObject();
        }
        return objArr;
    }

    @Override // com.reandroid.dex.key.Key
    public KeyList<T> replaceKey(Key key, Key key2) {
        if (equals(key)) {
            return (KeyList) ObjectsUtil.cast(key2);
        }
        return replaceElements(key, key2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    KeyList<T> replaceElements(Key key, Key key2) {
        int size = size();
        KeyList<T> keyList = this;
        for (int i = 0; i < size; i++) {
            T t = get(i);
            if (t != null) {
                keyList = (KeyList<T>) ((KeyList) keyList).set(i, (int) ObjectsUtil.cast(t.replaceKey(key, key2)));
            }
        }
        return (KeyList<T>) keyList;
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleOne(this, new IterableIterator<T, Key>(iterator()) { // from class: com.reandroid.dex.key.KeyList.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<Key> iterator(T t) {
                return (Iterator) ObjectsUtil.cast(t.contents());
            }
        });
    }

    @Override // com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendAll(iterator());
    }

    int compareElements(KeyList<?> keyList) {
        return CompareUtil.compare(getSortedElements(), keyList.getSortedElements());
    }

    boolean equalsElements(KeyList<?> keyList) {
        return ObjectsUtil.equalsArray(getSortedElements(), keyList.getSortedElements());
    }

    int getHashCode() {
        int i = this.mHash;
        if (i != 0) {
            return i;
        }
        int computeHash = computeHash();
        this.mHash = computeHash;
        return computeHash;
    }

    int computeHash() {
        return ObjectsUtil.hashElements(getSortedElements());
    }

    public int hashCode() {
        return getHashCode();
    }

    public String toString() {
        return SmaliWriter.toStringSafe(this);
    }

    public static <T1 extends Key> boolean equalsIgnoreEmpty(KeyList<T1> keyList, KeyList<T1> keyList2) {
        if (keyList == keyList2) {
            return true;
        }
        if (keyList == null || keyList.isEmpty()) {
            return keyList2 == null || keyList2.isEmpty();
        }
        if (keyList2 == null || keyList2.isEmpty()) {
            return keyList.isEmpty();
        }
        return keyList.equalsElements(keyList2);
    }

    private static <T extends Key> T[] sortElements(T[] tArr) {
        return (T[]) sortElements(tArr, CompareUtil.getComparableComparator());
    }

    private static <T extends Key, E extends Key> T[] sortElements(T[] tArr, Comparator<? super E> comparator) {
        if (tArr != null && tArr.length >= 2) {
            int length = tArr.length;
            T t = tArr[0];
            Comparator comparator2 = (Comparator) ObjectsUtil.cast(comparator);
            int i = 1;
            while (i < length) {
                T t2 = tArr[i];
                if (comparator2.compare(t, t2) > 0) {
                    T[] tArr2 = (T[]) ((Key[]) tArr.clone());
                    ArraySort.sort(tArr2, comparator2);
                    return tArr2;
                }
                i++;
                t = t2;
            }
        }
        return null;
    }

    static Key[] removeNulls(Key[] keyArr) {
        if (keyArr == null || keyArr.length == 0) {
            return EMPTY_ARRAY;
        }
        int length = keyArr.length;
        int i = 0;
        for (Key key : keyArr) {
            if (key != null) {
                i++;
            }
        }
        if (i == length) {
            return keyArr;
        }
        if (i == 0) {
            return EMPTY_ARRAY;
        }
        Key[] keyArr2 = new Key[i];
        int i2 = 0;
        for (Key key2 : keyArr) {
            if (key2 != null) {
                keyArr2[i2] = key2;
                i2++;
            }
        }
        return keyArr2;
    }
}
