package com.reandroid.dex.sections;

import com.reandroid.dex.base.IntegerPair;
import com.reandroid.dex.data.AnnotationSet;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.utils.collection.MultiMap;

/* loaded from: classes2.dex */
public class AnnotationSetSection extends DataSection<AnnotationSet> {
    public AnnotationSetSection(IntegerPair integerPair, SectionType<AnnotationSet> sectionType) {
        super(integerPair, sectionType);
    }

    @Override // com.reandroid.dex.sections.Section
    public boolean sort() {
        AnnotationSet emptySet = getEmptySet();
        if (emptySet == null || emptySet.getIndex() == 0) {
            return false;
        }
        getItemArray().moveTo(emptySet, 0);
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private AnnotationSet getEmptySet() {
        DataSectionArray<AnnotationSet> itemArray = getItemArray();
        AnnotationSet annotationSet = (AnnotationSet) itemArray.getFirst();
        if (annotationSet != null && annotationSet.isEmpty()) {
            return annotationSet;
        }
        MultiMap loadedPool = getLoadedPool();
        if (loadedPool != null) {
            return (AnnotationSet) loadedPool.get(AnnotationSetKey.empty());
        }
        int size = itemArray.size();
        for (int i = 0; i < size; i++) {
            AnnotationSet annotationSet2 = (AnnotationSet) itemArray.get(i);
            if (annotationSet2.isEmpty()) {
                return annotationSet2;
            }
        }
        return null;
    }

    @Override // com.reandroid.dex.sections.Section, com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        ensureNotEmpty();
    }

    private void ensureNotEmpty() {
        if (isEmpty()) {
            add(new AnnotationSet.EmptyAnnotationSet());
        }
    }
}
