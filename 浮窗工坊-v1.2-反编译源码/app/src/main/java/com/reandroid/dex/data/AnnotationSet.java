package com.reandroid.dex.data;

import com.reandroid.dex.base.DexPositionAlign;
import com.reandroid.dex.base.PositionAlignedItem;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.common.FullRefresh;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.AnnotationsKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliAnnotationItem;
import com.reandroid.dex.smali.model.SmaliAnnotationSet;
import com.reandroid.dex.value.DexValueBlock;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class AnnotationSet extends AnnotationsList<AnnotationItem> implements KeyReference, SmaliFormat, PositionAlignedItem, FullRefresh, AnnotatedProgram {
    public AnnotationSet() {
        super(SectionType.ANNOTATION_ITEM, UsageMarker.USAGE_ANNOTATION, new DexPositionAlign());
    }

    public boolean remove(final TypeKey typeKey) {
        return removeIf(new Predicate() { // from class: com.reandroid.dex.data.AnnotationSet$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = ObjectsUtil.equals(TypeKey.this, ((AnnotationItem) obj).getType());
                return equals;
            }
        });
    }

    public boolean remove(final AnnotationItemKey annotationItemKey) {
        return removeIf(new Predicate() { // from class: com.reandroid.dex.data.AnnotationSet$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = ObjectsUtil.equals(AnnotationItemKey.this, ((AnnotationItem) obj).getKey());
                return equals;
            }
        });
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean removeAnnotationIf(final Predicate<? super AnnotationItemKey> predicate) {
        return removeIf(new Predicate() { // from class: com.reandroid.dex.data.AnnotationSet$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((AnnotationItem) obj).getKey());
                return test;
            }
        });
    }

    @Override // com.reandroid.dex.common.SectionItem
    public boolean isBlank() {
        return isEmpty();
    }

    @Override // com.reandroid.dex.data.AnnotationsList, com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public AnnotationSetKey getKey() {
        AnnotationItemKey[] annotationItemKeyArr;
        AnnotationSetKey annotationSetKey = (AnnotationSetKey) getLastKey();
        if (annotationSetKey != null && equalsKey(annotationSetKey)) {
            return annotationSetKey;
        }
        int size = size();
        if (size == 0) {
            annotationItemKeyArr = null;
        } else {
            annotationItemKeyArr = new AnnotationItemKey[size];
            getItemKeys(annotationItemKeyArr);
        }
        return (AnnotationSetKey) checkKey(AnnotationSetKey.m129of(annotationItemKeyArr));
    }

    @Override // com.reandroid.dex.data.AnnotationsList, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        super.setKey(key);
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<AnnotationSet> getSectionType() {
        return SectionType.ANNOTATION_SET;
    }

    @Override // com.reandroid.dex.data.AnnotationsList
    public AnnotationItemKey getItemKey(int i) {
        return (AnnotationItemKey) super.getItemKey(i);
    }

    public DexValueBlock<?> getValue(TypeKey typeKey, String str) {
        AnnotationElement element = getElement(typeKey, str);
        if (element != null) {
            return element.getValueBlock();
        }
        return null;
    }

    public AnnotationElement getElement(TypeKey typeKey, String str) {
        AnnotationItem annotationItem = get(typeKey);
        if (annotationItem != null) {
            return annotationItem.get(str);
        }
        return null;
    }

    public AnnotationItem get(TypeKey typeKey) {
        Iterator<AnnotationItem> it = iterator();
        while (it.hasNext()) {
            AnnotationItem next = it.next();
            if (typeKey.equals(next.getType())) {
                return next;
            }
        }
        return null;
    }

    public Iterator<AnnotationItem> getAll(final TypeKey typeKey) {
        return FilterIterator.m191of(iterator(), new Predicate() { // from class: com.reandroid.dex.data.AnnotationSet$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = TypeKey.this.equals(((AnnotationItem) obj).getType());
                return equals;
            }
        });
    }

    public boolean contains(TypeKey typeKey) {
        Iterator<AnnotationItem> it = iterator();
        while (it.hasNext()) {
            if (typeKey.equals(it.next().getType())) {
                return true;
            }
        }
        return false;
    }

    public AnnotationItem getOrCreate(TypeKey typeKey) {
        AnnotationItem annotationItem = get(typeKey);
        return annotationItem != null ? annotationItem : addNewItem(typeKey);
    }

    public AnnotationItem getOrCreate(TypeKey typeKey, String str) {
        AnnotationItem annotationItem = get(typeKey, str);
        return annotationItem != null ? annotationItem : addNew(typeKey, str);
    }

    private AnnotationItem addNewItem(TypeKey typeKey) {
        AnnotationItem addNewItem = addNewItem();
        addNewItem.setType(typeKey);
        return addNewItem;
    }

    private AnnotationItem addNew(TypeKey typeKey, String str) {
        AnnotationItem orCreate = getOrCreate(typeKey);
        orCreate.getOrCreate(str);
        return orCreate;
    }

    public AnnotationItem get(TypeKey typeKey, String str) {
        Iterator<AnnotationItem> it = iterator();
        while (it.hasNext()) {
            AnnotationItem next = it.next();
            if (typeKey.equals(next.getType()) && next.contains(str)) {
                return next;
            }
        }
        return null;
    }

    public AnnotationItem getOrCreate(AnnotationItemKey annotationItemKey) {
        AnnotationItem annotationItem = get(annotationItemKey);
        return annotationItem == null ? addNewItem(annotationItemKey) : annotationItem;
    }

    public AnnotationItem get(AnnotationItemKey annotationItemKey) {
        Iterator<AnnotationItem> it = iterator();
        while (it.hasNext()) {
            AnnotationItem next = it.next();
            if (annotationItemKey.equals(next.getKey())) {
                return next;
            }
        }
        return null;
    }

    public void replaceKeys(Key key, Key key2) {
        Iterator<AnnotationItem> it = iterator();
        while (it.hasNext()) {
            it.next().replaceKeys(key, key2);
        }
    }

    @Override // com.reandroid.dex.common.FullRefresh
    public void refreshFull() {
        sort();
    }

    public boolean sort() {
        return super.sort(CompareUtil.getComparableComparator());
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationSetKey getAnnotation() {
        return getKey();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void setAnnotation(AnnotationSetKey annotationSetKey) {
        setKey(annotationSetKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void clearAnnotations() {
        clear();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotations() {
        return !isEmpty();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotation(TypeKey typeKey) {
        return contains(typeKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationItemKey getAnnotation(TypeKey typeKey) {
        AnnotationItem annotationItem = get(typeKey);
        if (annotationItem != null) {
            return annotationItem.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public Key getAnnotationValue(TypeKey typeKey, String str) {
        DexValueBlock<?> value = getValue(typeKey, str);
        if (value != null) {
            return value.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean removeAnnotation(TypeKey typeKey) {
        return remove(typeKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void addAnnotation(AnnotationItemKey annotationItemKey) {
        remove(annotationItemKey.getType());
        addNewItem().setKey(annotationItemKey);
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return new IterableIterator<AnnotationItem, IdItem>(iterator()) { // from class: com.reandroid.dex.data.AnnotationSet.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(AnnotationItem annotationItem) {
                return annotationItem.usedIds();
            }
        };
    }

    public void merge(AnnotationSet annotationSet) {
        if (annotationSet != this) {
            Iterator<AnnotationItem> it = annotationSet.iterator();
            while (it.hasNext()) {
                addNewItem(it.next().getKey());
            }
        }
    }

    public void fromSmali(SmaliAnnotationSet smaliAnnotationSet) {
        Iterator<SmaliAnnotationItem> it = smaliAnnotationSet.iterator();
        while (it.hasNext()) {
            getOrCreate(it.next().getKey());
        }
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.appendAllWithDoubleNewLine(iterator());
    }

    public String toString() {
        if (getOffsetReference() == null) {
            return super.toString();
        }
        if (size() == 0) {
            return "@EMPTY";
        }
        return StringsUtil.join(iterator(), ", ");
    }

    public static class EmptyAnnotationSet extends AnnotationSet {
        @Override // com.reandroid.dex.data.AnnotationSet, com.reandroid.dex.data.AnnotationsList
        public /* bridge */ /* synthetic */ Key getItemKey(int i) {
            return super.getItemKey(i);
        }

        @Override // com.reandroid.dex.data.AnnotationSet, com.reandroid.dex.data.AnnotationsList, com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
        public /* bridge */ /* synthetic */ AnnotationsKey getKey() {
            return super.getKey();
        }

        @Override // com.reandroid.dex.data.AnnotationSet, com.reandroid.dex.data.AnnotationsList, com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
        public /* bridge */ /* synthetic */ Key getKey() {
            return super.getKey();
        }

        public EmptyAnnotationSet() {
            addUsageType(UsageMarker.USAGE_ANNOTATION);
        }

        @Override // com.reandroid.dex.data.AnnotationSet, com.reandroid.dex.common.SectionItem
        public boolean isBlank() {
            return isRemoved();
        }

        @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItemContainer
        protected void onRefreshed() {
            super.onRefreshed();
            if (getSection(getSectionType()).getCount() == 1) {
                addUsageType(UsageMarker.USAGE_ANNOTATION);
            }
        }

        @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.base.UsageMarker
        public void clearUsageType() {
            if (getSection(getSectionType()).getCount() != 1) {
                super.clearUsageType();
            }
        }
    }
}
