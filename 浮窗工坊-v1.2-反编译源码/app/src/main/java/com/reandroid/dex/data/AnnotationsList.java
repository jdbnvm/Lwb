package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.IntegerItem;
import com.reandroid.dex.base.DexPositionAlign;
import com.reandroid.dex.data.DataItem;
import com.reandroid.dex.key.AnnotationsKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.reference.IntegerDataReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ComputeIterator;
import java.util.Comparator;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public abstract class AnnotationsList<T extends DataItem> extends DataItem implements Iterable<T> {
    private final DexPositionAlign positionAlign;
    private final CountedBlockList<IntegerDataReference<T>> referenceList;

    static /* synthetic */ boolean lambda$remove$0(DataItem dataItem, DataItem dataItem2) {
        return dataItem2 == dataItem;
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public abstract AnnotationsKey<?> getKey();

    public AnnotationsList(SectionType<T> sectionType, int i, DexPositionAlign dexPositionAlign) {
        super(3);
        this.positionAlign = dexPositionAlign;
        IntegerItem integerItem = new IntegerItem();
        CountedBlockList<IntegerDataReference<T>> countedBlockList = new CountedBlockList<>(new ReferenceCreator(sectionType, i), integerItem);
        this.referenceList = countedBlockList;
        addChildBlock(0, integerItem);
        addChildBlock(1, countedBlockList);
        addChildBlock(2, dexPositionAlign);
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [com.reandroid.dex.key.Key] */
    public void setKey(Key key) {
        AnnotationsKey annotationsKey = (AnnotationsKey) key;
        int size = annotationsKey.size();
        setSize(size);
        for (int i = 0; i < size; i++) {
            setItemKeyAt(i, annotationsKey.get(i));
        }
    }

    boolean equalsKey(AnnotationsKey<?> annotationsKey) {
        int size = annotationsKey.size();
        if (size != size()) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            if (!ObjectsUtil.equals(getItemKey(i), annotationsKey.get(i))) {
                return false;
            }
        }
        return true;
    }

    public int size() {
        return this.referenceList.size();
    }

    public void setSize(int i) {
        this.referenceList.setSize(i);
    }

    public void clear() {
        setSize(0);
    }

    private void ensureSize(int i) {
        this.referenceList.ensureSize(i);
    }

    private IntegerDataReference<T> createNext() {
        return this.referenceList.createNext();
    }

    private IntegerDataReference<T> getReference(int i) {
        return this.referenceList.get(i);
    }

    private IntegerDataReference<T> getOrCreateReference(int i) {
        ensureSize(i + 1);
        return this.referenceList.get(i);
    }

    public T addNewItem(Key key) {
        IntegerDataReference<T> createNext = createNext();
        createNext.setKey(key);
        return createNext.getItem();
    }

    public T addNewItem() {
        return createNext().getOrCreate();
    }

    public T getOrCreateAt(int i) {
        return getOrCreateReference(i).getOrCreate();
    }

    public Key getItemKey(int i) {
        IntegerDataReference<T> reference = getReference(i);
        if (reference != null) {
            return reference.getKey();
        }
        return null;
    }

    public T setItemKeyAt(int i, Key key) {
        IntegerDataReference<T> orCreateReference = getOrCreateReference(i);
        orCreateReference.setKey(key);
        return orCreateReference.getItem();
    }

    public void clearAt(int i) {
        IntegerDataReference<T> reference = getReference(i);
        if (reference != null) {
            reference.setItem((IntegerDataReference<T>) null);
        }
    }

    void getItemKeys(Key[] keyArr) {
        int length = keyArr.length;
        for (int i = 0; i < length; i++) {
            keyArr[i] = getItemKey(i);
        }
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem
    public void removeSelf() {
        clear();
        super.removeSelf();
    }

    public void remove(final T t) {
        removeIf(new Predicate() { // from class: com.reandroid.dex.data.AnnotationsList$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return AnnotationsList.lambda$remove$0(DataItem.this, (DataItem) obj);
            }
        });
    }

    public boolean removeIf(final Predicate<? super T> predicate) {
        return this.referenceList.removeIf(new Predicate() { // from class: com.reandroid.dex.data.AnnotationsList$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((IntegerDataReference) obj).getItem());
                return test;
            }
        });
    }

    static /* synthetic */ boolean lambda$removeNulls$2(IntegerDataReference integerDataReference) {
        return integerDataReference.getItem() == null;
    }

    void removeNulls() {
        this.referenceList.removeIf(new Predicate() { // from class: com.reandroid.dex.data.AnnotationsList$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return AnnotationsList.lambda$removeNulls$2((IntegerDataReference) obj);
            }
        });
    }

    @Override // java.lang.Iterable
    public Iterator<T> iterator() {
        return ComputeIterator.m186of(this.referenceList.iterator(), new Function() { // from class: com.reandroid.dex.data.AnnotationsList$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((IntegerDataReference) obj).getItem();
            }
        });
    }

    public T getItem(int i) {
        IntegerDataReference<T> reference = getReference(i);
        if (reference != null) {
            return reference.getItem();
        }
        return null;
    }

    public boolean isEmpty() {
        return !iterator().hasNext();
    }

    public boolean sort(final Comparator<? super T> comparator) {
        removeNulls();
        return this.referenceList.sort(new Comparator() { // from class: com.reandroid.dex.data.AnnotationsList$$ExternalSyntheticLambda2
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = comparator.compare(((IntegerDataReference) obj).getItem(), ((IntegerDataReference) obj2).getItem());
                return compare;
            }
        });
    }

    @Override // com.reandroid.dex.common.SectionItemContainer
    protected void onPreRefresh() {
        super.onPreRefresh();
        removeNulls();
    }

    @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        int size = size();
        for (int i = 0; i < size; i++) {
            getReference(i).editInternal(this);
        }
    }

    public DexPositionAlign getPositionAlign() {
        return this.positionAlign;
    }

    protected boolean elementsAreEqual(T t, T t2) {
        return ObjectsUtil.equals(t, t2);
    }

    public int hashCode() {
        int size = size();
        int i = 1;
        for (int i2 = 0; i2 < size; i2++) {
            T item = getItem(i2);
            i = (i * 31) + (item == null ? 0 : item.hashCode());
        }
        return i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        AnnotationsList annotationsList = (AnnotationsList) obj;
        int size = size();
        if (size != annotationsList.size()) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            if (!elementsAreEqual(getItem(i), (DataItem) ObjectsUtil.cast(annotationsList.getItem(i)))) {
                return false;
            }
        }
        return true;
    }

    static class ReferenceCreator<T extends DataItem> implements Creator<IntegerDataReference<T>> {
        private final SectionType<T> sectionType;
        private final int usageType;

        ReferenceCreator(SectionType<T> sectionType, int i) {
            this.sectionType = sectionType;
            this.usageType = i;
        }

        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public IntegerDataReference<T> newInstance() {
            return new IntegerDataReference<>(this.sectionType, this.usageType);
        }
    }
}
