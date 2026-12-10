package com.reandroid.dex.key;

import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class BootstrapMethodKey implements Key {
    private final ArrayKey<?> arguments;
    private final MethodHandleKey methodHandle;

    private BootstrapMethodKey(ArrayKey<?> arrayKey, MethodHandleKey methodHandleKey) {
        this.arguments = arrayKey;
        this.methodHandle = methodHandleKey;
    }

    public ArrayKey<?> getArguments() {
        return this.arguments;
    }

    public MethodHandleKey getMethodHandle() {
        return this.methodHandle;
    }

    public BootstrapMethodKey changeArguments(ArrayKey<?> arrayKey) {
        return arrayKey.equals(getArguments()) ? this : create(arrayKey, getMethodHandle());
    }

    public BootstrapMethodKey changeMethodHandle(MethodHandleKey methodHandleKey) {
        return methodHandleKey.equals(getMethodHandle()) ? this : create(getArguments(), methodHandleKey);
    }

    @Override // com.reandroid.dex.key.Key
    public Iterator<? extends Key> contents() {
        return CombiningIterator.singleTwo(this, getArguments().contents(), getMethodHandle().contents());
    }

    @Override // com.reandroid.dex.key.Key
    public BootstrapMethodKey replaceKey(Key key, Key key2) {
        if (equals(key)) {
            return (BootstrapMethodKey) key2;
        }
        return changeArguments(getArguments().replaceKey(key, key2)).changeMethodHandle(getMethodHandle().replaceKey(key, key2));
    }

    @Override // com.reandroid.dex.key.Key, java.lang.Comparable
    public int compareTo(Object obj) {
        if (obj == this) {
            return 0;
        }
        if (!(obj instanceof BootstrapMethodKey)) {
            return StringsUtil.compareToString(this, obj);
        }
        BootstrapMethodKey bootstrapMethodKey = (BootstrapMethodKey) obj;
        int compare = CompareUtil.compare(getMethodHandle(), bootstrapMethodKey.getMethodHandle());
        return compare == 0 ? CompareUtil.compare(getArguments(), bootstrapMethodKey.getArguments()) : compare;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof BootstrapMethodKey)) {
            return false;
        }
        BootstrapMethodKey bootstrapMethodKey = (BootstrapMethodKey) obj;
        return ObjectsUtil.equals(getMethodHandle(), bootstrapMethodKey.getMethodHandle()) && ObjectsUtil.equals(getArguments(), bootstrapMethodKey.getArguments());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getMethodHandle(), getArguments());
    }

    public String toString() {
        return getArguments() + " @" + getMethodHandle();
    }

    public static BootstrapMethodKey create(ArrayKey<?> arrayKey, MethodHandleKey methodHandleKey) {
        if (methodHandleKey == null) {
            return null;
        }
        if (arrayKey == null) {
            arrayKey = ArrayKey.empty();
        }
        return new BootstrapMethodKey(arrayKey, methodHandleKey);
    }

    public static BootstrapMethodKey create(MethodHandleKey methodHandleKey, Key... keyArr) {
        if (methodHandleKey == null) {
            return null;
        }
        return create((ArrayKey<?>) ArrayKey.create(keyArr), methodHandleKey);
    }
}
