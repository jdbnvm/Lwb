package com.reandroid.dex.key;

import com.reandroid.dex.key.TypeDescriptorKey;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class TypeDescriptorList<T extends TypeDescriptorKey> extends KeyList<T> {
    private static final TypeDescriptorList<?> EMPTY = new TypeDescriptorList<>(EMPTY_ARRAY);

    public TypeDescriptorList(Key[] keyArr) {
        super(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public TypeDescriptorList<T> replaceKey(Key key, Key key2) {
        return (TypeDescriptorList) ObjectsUtil.cast(super.replaceKey(key, key2));
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof TypeDescriptorList)) {
            return StringsUtil.compareToString(this, obj);
        }
        return compareElements((TypeDescriptorList) obj);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof TypeDescriptorList) {
            return equalsElements((TypeDescriptorList) obj);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public TypeDescriptorList<T> newInstance2(Key[] keyArr) {
        return create(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList
    public String toString() {
        return StringsUtil.join((Iterator<?>) iterator(), (Object) null);
    }

    public static <T extends TypeDescriptorKey> TypeDescriptorList<T> empty() {
        return (TypeDescriptorList) ObjectsUtil.cast(EMPTY);
    }

    public static <T extends TypeDescriptorKey> TypeDescriptorList<T> create(Key... keyArr) {
        Key[] removeNulls = removeNulls(keyArr);
        if (removeNulls.length == 0) {
            return empty();
        }
        return new TypeDescriptorList<>(removeNulls);
    }
}
