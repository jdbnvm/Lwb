package com.reandroid.dex.key;

import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import java.io.IOException;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class AnnotationSetKey extends AnnotationsKey<AnnotationItemKey> {
    private static final AnnotationSetKey EMPTY = new AnnotationSetKey(EMPTY_ARRAY);

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public /* bridge */ /* synthetic */ KeyList clearDuplicates2(Comparator comparator) {
        return clearDuplicates2((Comparator<? super AnnotationItemKey>) comparator);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: removeIf */
    public /* bridge */ /* synthetic */ KeyList removeIf2(Predicate predicate) {
        return removeIf2((Predicate<? super AnnotationItemKey>) predicate);
    }

    private AnnotationSetKey(Key[] keyArr) {
        super(keyArr, true);
    }

    public Iterator<TypeKey> getTypes() {
        return ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.dex.key.AnnotationSetKey$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((AnnotationItemKey) obj).getType();
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v2, types: [com.reandroid.dex.key.AnnotationItemKey] */
    public AnnotationSetKey removeElementIf(TypeKey typeKey, Predicate<? super AnnotationElementKey> predicate) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        return annotationItemKey == null ? this : set(indexOf(annotationItemKey), (AnnotationItemKey) annotationItemKey.removeIf2(predicate));
    }

    public AnnotationSetKey removeElement(TypeKey typeKey, String str) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        return annotationItemKey == null ? this : set(indexOf(annotationItemKey), annotationItemKey.remove(str));
    }

    public AnnotationSetKey changeType(TypeKey typeKey, TypeKey typeKey2) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        return annotationItemKey == null ? this : set(indexOf(annotationItemKey), annotationItemKey.changeType(typeKey2)).sorted2();
    }

    public AnnotationSetKey renameElement(TypeKey typeKey, String str, String str2) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        return annotationItemKey == null ? this : set(indexOf(annotationItemKey), annotationItemKey.rename(str, str2));
    }

    public AnnotationSetKey setAnnotation(TypeKey typeKey, String str, Key key) {
        AnnotationSetKey orCreate = getOrCreate(typeKey);
        AnnotationItemKey annotationItemKey = orCreate.get(typeKey);
        return orCreate.set(orCreate.indexOf(annotationItemKey), annotationItemKey.setValue(str, key));
    }

    public AnnotationSetKey getOrCreate(TypeKey typeKey, String str) {
        AnnotationSetKey orCreate = getOrCreate(typeKey);
        AnnotationItemKey annotationItemKey = orCreate.get(typeKey);
        return orCreate.set(orCreate.indexOf(annotationItemKey), annotationItemKey.getOrCreate(str));
    }

    public AnnotationSetKey setVisibility(TypeKey typeKey, AnnotationVisibility annotationVisibility) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        return annotationItemKey == null ? this : set(indexOf(annotationItemKey), annotationItemKey.changeVisibility(annotationVisibility));
    }

    public AnnotationSetKey getOrCreate(TypeKey typeKey) {
        return get(typeKey) != null ? this : add(AnnotationItemKey.create(AnnotationVisibility.BUILD, typeKey, new AnnotationElementKey[0])).sorted2();
    }

    public Key getAnnotationValue(TypeKey typeKey, String str) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        if (annotationItemKey != null) {
            return annotationItemKey.get(str);
        }
        return null;
    }

    public boolean containsElement(TypeKey typeKey, String str) {
        AnnotationItemKey annotationItemKey = get(typeKey);
        if (annotationItemKey != null) {
            return annotationItemKey.containsElement(str);
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean contains(TypeKey typeKey) {
        int size = size();
        for (int i = 0; i < size; i++) {
            AnnotationItemKey annotationItemKey = (AnnotationItemKey) get(i);
            if (annotationItemKey != null && ObjectsUtil.equals(typeKey, annotationItemKey.getType())) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public AnnotationItemKey get(TypeKey typeKey) {
        int size = size();
        for (int i = 0; i < size; i++) {
            AnnotationItemKey annotationItemKey = (AnnotationItemKey) get(i);
            if (annotationItemKey != null && ObjectsUtil.equals(typeKey, annotationItemKey.getType())) {
                return annotationItemKey;
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.key.AnnotationsKey
    /* renamed from: merge, reason: merged with bridge method [inline-methods] */
    public AnnotationsKey<AnnotationItemKey> merge2(AnnotationsKey<? extends AnnotationItemKey> annotationsKey) {
        if (annotationsKey != null && annotationsKey != this && !annotationsKey.isEmpty()) {
            if (isEmpty()) {
                return (AnnotationSetKey) annotationsKey;
            }
            int size = annotationsKey.size();
            for (int i = 0; i < size; i++) {
                this = this.add(annotationsKey.get(i));
            }
        }
        return this;
    }

    @Override // com.reandroid.dex.key.AnnotationsKey
    public AnnotationSetKey merge(int i, AnnotationItemKey annotationItemKey) {
        return add(annotationItemKey);
    }

    public AnnotationSetKey addAll(Iterator<? extends AnnotationItemKey> it) {
        while (it.hasNext()) {
            this = this.add(it.next());
        }
        return this;
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationSetKey add(AnnotationItemKey annotationItemKey) {
        return annotationItemKey == null ? this : remove(annotationItemKey.getType()).addUnchecked(annotationItemKey).sorted2();
    }

    private AnnotationSetKey addUnchecked(AnnotationItemKey annotationItemKey) {
        return (AnnotationSetKey) super.add((AnnotationSetKey) annotationItemKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationSetKey remove(AnnotationItemKey annotationItemKey) {
        return (AnnotationSetKey) super.remove((AnnotationSetKey) annotationItemKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: remove */
    public AnnotationSetKey remove2(int i) {
        return (AnnotationSetKey) super.remove2(i);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: removeIf */
    public AnnotationSetKey removeIf2(Predicate<? super AnnotationItemKey> predicate) {
        return (AnnotationSetKey) super.removeIf2((Predicate) predicate);
    }

    public AnnotationSetKey remove(final TypeKey typeKey) {
        return removeIf2(new Predicate() { // from class: com.reandroid.dex.key.AnnotationSetKey$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsType;
                equalsType = ((AnnotationItemKey) obj).equalsType(TypeKey.this);
                return equalsType;
            }
        });
    }

    @Override // com.reandroid.dex.key.KeyList
    public AnnotationSetKey set(int i, AnnotationItemKey annotationItemKey) {
        return (AnnotationSetKey) super.set(i, (int) annotationItemKey);
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: sorted */
    public AnnotationSetKey sorted2() {
        return (AnnotationSetKey) super.sorted2();
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public AnnotationSetKey clearDuplicates2() {
        return (AnnotationSetKey) super.clearDuplicates2();
    }

    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: clearDuplicates */
    public AnnotationSetKey clearDuplicates2(Comparator<? super AnnotationItemKey> comparator) {
        return (AnnotationSetKey) super.clearDuplicates2((Comparator) comparator);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.key.KeyList
    /* renamed from: newInstance */
    public AnnotationSetKey newInstance2(Key[] keyArr) {
        return createKey(keyArr);
    }

    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key
    public AnnotationSetKey replaceKey(Key key, Key key2) {
        return (AnnotationSetKey) super.replaceKey(key, key2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void appendClass(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        if (size != 0) {
            smaliWriter.newLine();
            smaliWriter.newLine();
            smaliWriter.appendCommentNewLine("annotations");
            for (int i = 0; i < size; i++) {
                if (i != 0) {
                    smaliWriter.newLine();
                }
                smaliWriter.newLine();
                ((AnnotationItemKey) get(i)).append(smaliWriter);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.key.KeyList, com.reandroid.dex.key.Key, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        int size = size();
        for (int i = 0; i < size; i++) {
            smaliWriter.newLine();
            ((AnnotationItemKey) get(i)).append(smaliWriter);
        }
    }

    public static AnnotationSetKey empty() {
        return EMPTY;
    }

    /* renamed from: of */
    public static AnnotationSetKey m129of(AnnotationItemKey... annotationItemKeyArr) {
        return createKey(annotationItemKeyArr);
    }

    private static AnnotationSetKey createKey(Key[] keyArr) {
        if (keyArr == null || keyArr.length == 0) {
            return empty();
        }
        Key[] removeNulls = removeNulls(keyArr);
        if (removeNulls.length == 0) {
            return empty();
        }
        return new AnnotationSetKey(removeNulls);
    }

    public static AnnotationSetKey create(Iterator<AnnotationItemKey> it) {
        ArrayCollection arrayCollection = null;
        while (it.hasNext()) {
            AnnotationItemKey next = it.next();
            if (arrayCollection == null) {
                arrayCollection = new ArrayCollection();
            }
            arrayCollection.add(next);
        }
        if (arrayCollection == null) {
            return empty();
        }
        return createKey((Key[]) arrayCollection.toArrayFill(new Key[arrayCollection.size()]));
    }

    public static AnnotationSetKey combine(Iterator<AnnotationSetKey> it) {
        AnnotationSetKey annotationSetKey = empty();
        while (it.hasNext()) {
            annotationSetKey = annotationSetKey.merge2((AnnotationsKey<? extends AnnotationItemKey>) it.next());
        }
        return annotationSetKey;
    }
}
