package com.reandroid.dex.key;

import com.reandroid.dex.program.MethodProgram;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.NumbersUtil;
import com.reandroid.utils.collection.ArrayUtil;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class AnnotationGroupKey extends AnnotationsKey<AnnotationSetKey> {
    private static final AnnotationGroupKey EMPTY = new AnnotationGroupKey(EMPTY_ARRAY);

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public AnnotationGroupKey clearDuplicates2(Comparator<? super AnnotationSetKey> comparator) {
        return this;
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: sorted */
    public AnnotationGroupKey sorted2() {
        return this;
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public /* bridge */ /* synthetic */ KeyList clearDuplicates2(Comparator comparator) {
        return clearDuplicates2((Comparator<? super AnnotationSetKey>) comparator);
    }

    private AnnotationGroupKey(Key[] keyArr) {
        super(keyArr, false);
    }

    @Override // com.reandroid.dex.key.AnnotationsKey
    public boolean isBlank() {
        int size = size();
        for (int i = 0; i < size; i++) {
            if (!get(i).isEmpty()) {
                return false;
            }
        }
        return true;
    }

    public AnnotationGroupKey setParametersCount(int i) {
        if (i == 0 || isBlank()) {
            return empty();
        }
        return setSize(i);
    }

    public AnnotationGroupKey setSize(int i) {
        int size = size();
        if (i == size) {
            return this;
        }
        if (i == 0) {
            return empty();
        }
        Key[] keyArr = new Key[i];
        int min = NumbersUtil.min(size, i);
        for (int i2 = 0; i2 < min; i2++) {
            keyArr[i2] = get(i2);
        }
        AnnotationSetKey annotationSetKey = null;
        while (min < i) {
            if (annotationSetKey == null) {
                annotationSetKey = AnnotationSetKey.empty();
            }
            keyArr[min] = annotationSetKey;
            min++;
        }
        return createNonNull(keyArr);
    }

    @Override // com.reandroid.dex.key.AnnotationsKey
    /* renamed from: merge */
    public AnnotationsKey<AnnotationSetKey> merge2(AnnotationsKey<? extends AnnotationSetKey> annotationsKey) {
        if (annotationsKey != null && annotationsKey != this && !annotationsKey.isBlank()) {
            if (isBlank()) {
                return (AnnotationGroupKey) annotationsKey;
            }
            int size = annotationsKey.size();
            for (int i = 0; i < size; i++) {
                this = this.merge(i, annotationsKey.get(i));
            }
        }
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v1, types: [com.reandroid.dex.key.AnnotationSetKey] */
    @Override // com.reandroid.dex.key.AnnotationsKey
    public AnnotationGroupKey merge(int i, AnnotationSetKey annotationSetKey) {
        return set(i, (AnnotationSetKey) getOrEmpty(i).merge2((AnnotationsKey<? extends AnnotationItemKey>) annotationSetKey));
    }

    public AnnotationSetKey getOrEmpty(int i) {
        AnnotationSetKey annotationSetKey = get(i);
        return annotationSetKey == null ? AnnotationSetKey.empty() : annotationSetKey;
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationSetKey get(int i) {
        return (AnnotationSetKey) super.get(i);
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationGroupKey add(AnnotationSetKey annotationSetKey) {
        return (AnnotationGroupKey) super.add((AnnotationGroupKey) annotationSetKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationGroupKey remove(AnnotationSetKey annotationSetKey) {
        return (AnnotationGroupKey) super.remove((AnnotationGroupKey) annotationSetKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: remove */
    public AnnotationGroupKey remove2(int i) {
        return (AnnotationGroupKey) super.remove2(i);
    }

    public AnnotationGroupKey clearAt(int i) {
        return i >= size() ? this : set(i, AnnotationSetKey.empty());
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationGroupKey set(int i, AnnotationSetKey annotationSetKey) {
        if (annotationSetKey == null) {
            annotationSetKey = AnnotationSetKey.empty();
        }
        int size = size();
        if (i < size) {
            return checkBlank((AnnotationGroupKey) super.set(i, (int) annotationSetKey));
        }
        if (annotationSetKey.isEmpty() && isBlank()) {
            return empty();
        }
        int i2 = i + 1;
        Key[] keyArr = new Key[i2];
        for (int i3 = 0; i3 < size; i3++) {
            keyArr[i3] = get(i3);
        }
        AnnotationSetKey empty = AnnotationSetKey.empty();
        while (size < i2) {
            keyArr[size] = empty;
            size++;
        }
        keyArr[i] = annotationSetKey;
        return createNonNull(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public AnnotationGroupKey clearDuplicates2() {
        Key[] elements = getElements();
        int length = elements.length;
        Key[] keyArr = null;
        for (int i = 0; i < length; i++) {
            AnnotationSetKey annotationSetKey = (AnnotationSetKey) elements[i];
            AnnotationSetKey clearDuplicates2 = annotationSetKey.clearDuplicates2();
            if (annotationSetKey != clearDuplicates2) {
                if (keyArr == null) {
                    keyArr = (Key[]) elements.clone();
                }
                keyArr[i] = clearDuplicates2;
            }
        }
        if (keyArr == null) {
            return checkBlank(this);
        }
        return checkBlank(createNonNull(keyArr));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public AnnotationGroupKey newInstance2(Key[] keyArr) {
        return createKey(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public AnnotationGroupKey replaceKey(Key key, Key key2) {
        return (AnnotationGroupKey) super.replaceKey(key, key2);
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        if (size == 0) {
            return;
        }
        TypeKey[] typeKeyArr = new TypeKey[size];
        ArrayUtil.fill(typeKeyArr, TypeKey.TYPE_I);
        append(false, ProtoKey.create(TypeKey.TYPE_V, typeKeyArr), smaliWriter);
    }

    public void append(MethodProgram methodProgram, SmaliWriter smaliWriter) throws IOException {
        append(methodProgram.isStatic(), methodProgram.getProtoKey(), smaliWriter);
    }

    public void append(boolean z, ProtoKey protoKey, SmaliWriter smaliWriter) throws IOException {
        if (isBlank()) {
            return;
        }
        int min = NumbersUtil.min(size(), protoKey.getParametersCount());
        int i = !z ? 1 : 0;
        for (int i2 = 0; i2 < min; i2++) {
            AnnotationSetKey annotationSetKey = get(i2);
            if (!annotationSetKey.isEmpty()) {
                smaliWriter.newLine();
                SmaliDirective.PARAM.append(smaliWriter);
                smaliWriter.append('p');
                smaliWriter.appendInteger(protoKey.getRegister(i2) + i);
                smaliWriter.appendComment(protoKey.getParameter(i2).getTypeName());
                smaliWriter.indentPlus();
                annotationSetKey.append(smaliWriter);
                smaliWriter.indentMinus();
                SmaliDirective.PARAM.appendEnd(smaliWriter);
            }
        }
    }

    @Override // com.reandroid.dex.key.KeyList
    public String toString() {
        return SmaliWriter.toStringSafe(this, false);
    }

    public static AnnotationGroupKey empty() {
        return EMPTY;
    }

    public static AnnotationGroupKey empty(int i) {
        if (i == 0) {
            return EMPTY;
        }
        return createKey(new Key[i]);
    }

    /* renamed from: of */
    public static AnnotationGroupKey m128of(AnnotationSetKey... annotationSetKeyArr) {
        return createKey(annotationSetKeyArr);
    }

    public static AnnotationGroupKey combine(Iterator<AnnotationGroupKey> it) {
        AnnotationGroupKey annotationGroupKey = empty();
        while (it.hasNext()) {
            annotationGroupKey = annotationGroupKey.merge2((AnnotationsKey<? extends AnnotationSetKey>) it.next());
        }
        return annotationGroupKey;
    }

    private static AnnotationGroupKey checkBlank(AnnotationGroupKey annotationGroupKey) {
        return (annotationGroupKey == null || annotationGroupKey.isBlank()) ? empty() : annotationGroupKey;
    }

    private static AnnotationGroupKey createKey(Key[] keyArr) {
        if (keyArr == null || keyArr.length == 0) {
            return empty();
        }
        int length = keyArr.length;
        AnnotationSetKey annotationSetKey = null;
        for (int i = 0; i < length; i++) {
            if (keyArr[i] == null) {
                if (annotationSetKey == null) {
                    annotationSetKey = AnnotationSetKey.empty();
                }
                keyArr[i] = annotationSetKey;
            }
        }
        return createNonNull(keyArr);
    }

    private static AnnotationGroupKey createNonNull(Key[] keyArr) {
        return new AnnotationGroupKey(keyArr);
    }
}
