package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.container.CountedBlockList;
import com.reandroid.arsc.item.ByteItem;
import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.dex.reference.Ule128IdItemReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliAnnotationItem;
import com.reandroid.dex.value.DexValueType;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class AnnotationItem extends DataItem implements Comparable<AnnotationItem>, Iterable<AnnotationElement>, KeyReference, SmaliRegion {
    private final CountedBlockList<AnnotationElement> elementList;
    private final boolean mValueEntry;
    private final Ule128IdItemReference<TypeId> typeId;
    private final ByteItem visibility;

    public AnnotationItem(boolean z) {
        super(z ? 3 : 4);
        this.mValueEntry = z;
        ByteItem byteItem = z ? null : new ByteItem();
        this.visibility = byteItem;
        Ule128IdItemReference<TypeId> ule128IdItemReference = new Ule128IdItemReference<>(SectionType.TYPE_ID, UsageMarker.USAGE_ANNOTATION);
        this.typeId = ule128IdItemReference;
        Ule128Item ule128Item = new Ule128Item();
        CountedBlockList<AnnotationElement> countedBlockList = new CountedBlockList<>(AnnotationElement.CREATOR, ule128Item);
        this.elementList = countedBlockList;
        int i = 0;
        if (!z) {
            addChildBlock(0, byteItem);
            i = 1;
        }
        addChildBlock(i, ule128IdItemReference);
        addChildBlock(i + 1, ule128Item);
        addChildBlock(i + 2, countedBlockList);
    }

    public AnnotationItem() {
        this(false);
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public AnnotationItemKey getKey() {
        AnnotationItemKey annotationItemKey = (AnnotationItemKey) getLastKey();
        if (annotationItemKey != null && equalsKey(annotationItemKey)) {
            return annotationItemKey;
        }
        int size = size();
        AnnotationElementKey[] annotationElementKeyArr = size == 0 ? null : new AnnotationElementKey[size];
        for (int i = 0; i < size; i++) {
            annotationElementKeyArr[i] = get(i).getKey();
        }
        return (AnnotationItemKey) checkKey(AnnotationItemKey.create(getVisibility(), getType(), annotationElementKeyArr));
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        AnnotationItemKey annotationItemKey = (AnnotationItemKey) key;
        setVisibility(annotationItemKey.getVisibility());
        setType(annotationItemKey.getType());
        int size = annotationItemKey.size();
        CountedBlockList<AnnotationElement> countedBlockList = this.elementList;
        countedBlockList.setSize(size);
        for (int i = 0; i < size; i++) {
            countedBlockList.get(i).setKey(annotationItemKey.get(i));
        }
    }

    private boolean equalsKey(AnnotationItemKey annotationItemKey) {
        int size;
        if (!ObjectsUtil.equals(getVisibility(), annotationItemKey.getVisibility()) || !ObjectsUtil.equals(getType(), annotationItemKey.getType()) || (size = size()) != annotationItemKey.size()) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            AnnotationElement annotationElement = get(i);
            if (annotationElement == null || !annotationItemKey.get(i).equals(annotationElement.getKey())) {
                return false;
            }
        }
        return true;
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<AnnotationItem> getSectionType() {
        return SectionType.ANNOTATION_ITEM;
    }

    public void remove(AnnotationElement annotationElement) {
        this.elementList.remove((CountedBlockList<AnnotationElement>) annotationElement);
    }

    public void remove(int i) {
        this.elementList.remove(i);
    }

    public void clear() {
        this.elementList.clearChildes();
    }

    public AnnotationElement getOrCreate(String str) {
        AnnotationElement annotationElement = get(str);
        if (annotationElement != null) {
            return annotationElement;
        }
        AnnotationElement newElement = newElement();
        newElement.setName(str);
        newElement.getOrCreateValue(DexValueType.NULL);
        return newElement;
    }

    public AnnotationElement newElement() {
        return this.elementList.createNext();
    }

    public boolean contains(String str) {
        return get(str) != null;
    }

    public AnnotationElement get(String str) {
        CountedBlockList<AnnotationElement> countedBlockList = this.elementList;
        int size = countedBlockList.size();
        for (int i = 0; i < size; i++) {
            AnnotationElement annotationElement = countedBlockList.get(i);
            if (ObjectsUtil.equals(annotationElement.getName(), str)) {
                return annotationElement;
            }
        }
        return null;
    }

    public void add(String str, Key key) {
        AnnotationElement annotationElement = get(str);
        if (annotationElement == null) {
            annotationElement = newElement();
        }
        annotationElement.setName(str);
        annotationElement.setValue(key);
        sort();
    }

    public void add(AnnotationElementKey annotationElementKey) {
        AnnotationElement annotationElement = get(annotationElementKey.getName());
        if (annotationElement == null) {
            annotationElement = newElement();
        }
        annotationElement.setKey(annotationElementKey);
        sort();
    }

    public int size() {
        return this.elementList.size();
    }

    public boolean isEmpty() {
        return this.elementList.size() == 0;
    }

    public AnnotationElement get(int i) {
        return this.elementList.get(i);
    }

    @Override // java.lang.Iterable
    public Iterator<AnnotationElement> iterator() {
        return this.elementList.iterator();
    }

    public boolean isValueEntry() {
        return this.mValueEntry;
    }

    public AnnotationVisibility getVisibility() {
        if (isValueEntry()) {
            return null;
        }
        return AnnotationVisibility.valueOf(this.visibility.get());
    }

    public void setVisibility(AnnotationVisibility annotationVisibility) {
        setVisibility(annotationVisibility != null ? annotationVisibility.getValue() : 0);
    }

    public void setVisibility(int i) {
        ByteItem byteItem = this.visibility;
        if (byteItem != null) {
            byteItem.set((byte) i);
        }
    }

    public int getVisibilityValue() {
        ByteItem byteItem = this.visibility;
        if (byteItem == null) {
            return -1;
        }
        return byteItem.get();
    }

    public TypeKey getType() {
        return (TypeKey) this.typeId.getKey();
    }

    public TypeId getTypeId() {
        return this.typeId.getItem();
    }

    public void setType(TypeKey typeKey) {
        this.typeId.setKey(typeKey);
    }

    public void sort() {
        this.elementList.sort(CompareUtil.getComparableComparator());
    }

    public void replaceKeys(Key key, Key key2) {
        AnnotationItemKey key3 = getKey();
        AnnotationItemKey replaceKey = key3.replaceKey(key, key2);
        if (key3 != replaceKey) {
            setKey(replaceKey);
        }
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        if (getType().getTypeName().startsWith("Ldalvik/annotation/")) {
            return EmptyIterator.m187of();
        }
        return CombiningIterator.singleOne(getTypeId(), new IterableIterator<AnnotationElement, IdItem>(iterator()) { // from class: com.reandroid.dex.data.AnnotationItem.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(AnnotationElement annotationElement) {
                return annotationElement.usedIds();
            }
        });
    }

    @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        super.editInternal(block);
    }

    public AnnotatedProgram asAnnotated() {
        return new WarpedAnnotation(this);
    }

    public void merge(AnnotationItem annotationItem) {
        if (annotationItem != this) {
            setVisibility(annotationItem.getVisibilityValue());
            setType(annotationItem.getType());
            CountedBlockList<AnnotationElement> countedBlockList = this.elementList;
            int size = annotationItem.size();
            countedBlockList.setSize(size);
            for (int i = 0; i < size; i++) {
                countedBlockList.get(i).merge(annotationItem.get(i));
            }
        }
    }

    public void fromSmali(SmaliAnnotationItem smaliAnnotationItem) {
        setType(smaliAnnotationItem.getType());
        setVisibility(smaliAnnotationItem.getVisibility());
        CountedBlockList<AnnotationElement> countedBlockList = this.elementList;
        int size = smaliAnnotationItem.size();
        countedBlockList.setSize(size);
        for (int i = 0; i < size; i++) {
            countedBlockList.get(i).fromSmali(smaliAnnotationItem.get(i));
        }
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getSmaliDirective().append(smaliWriter);
        smaliWriter.appendOptional(getVisibility());
        getTypeId().append(smaliWriter);
        smaliWriter.indentPlus();
        smaliWriter.appendAllWithDoubleNewLine(iterator());
        smaliWriter.indentMinus();
        getSmaliDirective().appendEnd(smaliWriter);
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        if (isValueEntry()) {
            return SmaliDirective.SUB_ANNOTATION;
        }
        return SmaliDirective.ANNOTATION;
    }

    @Override // java.lang.Comparable
    public int compareTo(AnnotationItem annotationItem) {
        if (annotationItem == null) {
            return -1;
        }
        if (annotationItem == this) {
            return 0;
        }
        int compareIdx = SectionTool.compareIdx(getTypeId(), annotationItem.getTypeId());
        return compareIdx != 0 ? compareIdx : CompareUtil.compare(getVisibilityValue(), annotationItem.getVisibilityValue());
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        AnnotationItem annotationItem = (AnnotationItem) obj;
        if (ObjectsUtil.equals(getType(), annotationItem.getType()) && getVisibilityValue() == annotationItem.getVisibilityValue()) {
            return this.elementList.equals(annotationItem.elementList);
        }
        return false;
    }

    public int hashCode() {
        return ObjectsUtil.hash(getVisibility(), getType(), this.elementList);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("@");
        sb.append(getType());
        Iterator<AnnotationElement> it = iterator();
        boolean z = false;
        while (it.hasNext()) {
            AnnotationElement next = it.next();
            if (z) {
                sb.append(", ");
            } else {
                sb.append('(');
            }
            sb.append(next);
            z = true;
        }
        if (z) {
            sb.append(')');
        }
        return sb.toString();
    }

    static class WarpedAnnotation implements AnnotatedProgram {
        private final AnnotationItem mItem;

        public WarpedAnnotation(AnnotationItem annotationItem) {
            this.mItem = annotationItem;
        }

        private AnnotationItemKey getItemKey() {
            if (this.mItem.isRemoved()) {
                return null;
            }
            return this.mItem.getKey();
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public AnnotationSetKey getAnnotation() {
            AnnotationItemKey itemKey = getItemKey();
            return itemKey != null ? AnnotationSetKey.m129of(itemKey) : AnnotationSetKey.empty();
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r3v3, types: [com.reandroid.dex.key.Key] */
        @Override // com.reandroid.dex.program.AnnotatedProgram
        public void setAnnotation(AnnotationSetKey annotationSetKey) {
            if (annotationSetKey.isEmpty()) {
                return;
            }
            if (this.mItem.isRemoved()) {
                throw new IllegalArgumentException("AnnotationItem was removed");
            }
            if (annotationSetKey.size() > 1) {
                throw new IllegalArgumentException("Multiple AnnotationItem");
            }
            this.mItem.setKey(annotationSetKey.get(0));
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public void clearAnnotations() {
            this.mItem.removeSelf();
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public boolean hasAnnotations() {
            return !this.mItem.isRemoved();
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public boolean hasAnnotation(TypeKey typeKey) {
            AnnotationItemKey itemKey = getItemKey();
            return itemKey != null && itemKey.getType().equals(typeKey);
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public AnnotationItemKey getAnnotation(TypeKey typeKey) {
            AnnotationItemKey itemKey = getItemKey();
            if (itemKey == null || !itemKey.getType().equals(typeKey)) {
                return null;
            }
            return itemKey;
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public boolean removeAnnotation(TypeKey typeKey) {
            AnnotationItemKey itemKey = getItemKey();
            if (itemKey == null || !itemKey.getType().equals(typeKey)) {
                return false;
            }
            clearAnnotations();
            return true;
        }

        @Override // com.reandroid.dex.program.AnnotatedProgram
        public boolean removeAnnotationIf(Predicate<? super AnnotationItemKey> predicate) {
            AnnotationItemKey itemKey = getItemKey();
            if (itemKey == null || !predicate.test(itemKey)) {
                return false;
            }
            clearAnnotations();
            return true;
        }
    }
}
