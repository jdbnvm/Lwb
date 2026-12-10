package com.reandroid.dex.data;

import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.key.AnnotationGroupKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.IterableIterator;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class AnnotationGroup extends AnnotationsList<AnnotationSet> implements KeyReference {
    @Override // com.reandroid.dex.data.AnnotationsList
    void removeNulls() {
    }

    public AnnotationGroup() {
        super(SectionType.ANNOTATION_SET, UsageMarker.USAGE_ANNOTATION, null);
    }

    @Override // com.reandroid.dex.data.AnnotationsList, com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public AnnotationGroupKey getKey() {
        AnnotationGroupKey m128of;
        int size = size();
        if (size == 0) {
            m128of = AnnotationGroupKey.empty();
        } else {
            AnnotationSetKey[] annotationSetKeyArr = new AnnotationSetKey[size];
            getItemKeys(annotationSetKeyArr);
            m128of = AnnotationGroupKey.m128of(annotationSetKeyArr);
        }
        return (AnnotationGroupKey) checkKey(m128of);
    }

    @Override // com.reandroid.dex.data.AnnotationsList, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        super.setKey(key);
    }

    @Override // com.reandroid.dex.data.AnnotationsList
    public AnnotationSetKey getItemKey(int i) {
        return (AnnotationSetKey) super.getItemKey(i);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.reandroid.dex.data.AnnotationsList
    public AnnotationSet setItemKeyAt(int i, Key key) {
        if (key != null && ((AnnotationSetKey) key).isEmpty()) {
            key = null;
        }
        return (AnnotationSet) super.setItemKeyAt(i, key);
    }

    @Override // com.reandroid.dex.common.SectionItem
    public boolean isBlank() {
        int size = size();
        for (int i = 0; i < size; i++) {
            AnnotationSet item = getItem(i);
            if (item != null && !item.isEmpty()) {
                return false;
            }
        }
        return true;
    }

    public boolean isEmptyAt(int i) {
        AnnotationSet item = getItem(i);
        return item == null || item.isEmpty();
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<AnnotationGroup> getSectionType() {
        return SectionType.ANNOTATION_GROUP;
    }

    public void replaceKeys(Key key, Key key2) {
        Iterator<AnnotationSet> it = iterator();
        while (it.hasNext()) {
            it.next().replaceKeys(key, key2);
        }
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return new IterableIterator<AnnotationSet, IdItem>(iterator()) { // from class: com.reandroid.dex.data.AnnotationGroup.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(AnnotationSet annotationSet) {
                return annotationSet.usedIds();
            }
        };
    }

    public void merge(AnnotationGroup annotationGroup) {
        int size = annotationGroup.size();
        for (int i = 0; i < size; i++) {
            addNewItem(annotationGroup.getItemKey(i));
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.reandroid.dex.data.AnnotationsList
    public boolean elementsAreEqual(AnnotationSet annotationSet, AnnotationSet annotationSet2) {
        if (annotationSet == null) {
            return annotationSet2 == null || annotationSet2.isEmpty();
        }
        if (annotationSet2 == null) {
            return annotationSet.isEmpty();
        }
        return annotationSet.equals(annotationSet2);
    }

    public String toString() {
        return size() + " [" + StringsUtil.join(iterator(), ", ") + "]";
    }
}
