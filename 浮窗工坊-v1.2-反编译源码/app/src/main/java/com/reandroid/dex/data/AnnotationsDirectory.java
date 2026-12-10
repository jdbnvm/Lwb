package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IndirectInteger;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.common.DefIndex;
import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.key.AnnotationGroupKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.AnnotationsKey;
import com.reandroid.dex.key.DataKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.reference.DataItemIndirectReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class AnnotationsDirectory extends DataItem implements KeyReference {
    private static final Creator<DirectoryEntry<FieldDef, AnnotationSet>> CREATOR_FIELDS = new Creator() { // from class: com.reandroid.dex.data.AnnotationsDirectory$$ExternalSyntheticLambda2
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return AnnotationsDirectory.lambda$static$2();
        }
    };
    private static final Creator<DirectoryEntry<MethodDef, AnnotationSet>> CREATOR_METHODS = new Creator() { // from class: com.reandroid.dex.data.AnnotationsDirectory$$ExternalSyntheticLambda3
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return AnnotationsDirectory.lambda$static$3();
        }
    };
    private static final Creator<DirectoryEntry<MethodDef, AnnotationGroup>> CREATOR_PARAMS = new Creator() { // from class: com.reandroid.dex.data.AnnotationsDirectory$$ExternalSyntheticLambda4
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return AnnotationsDirectory.lambda$static$4();
        }
    };
    private final DirectoryMap<FieldDef, AnnotationSet> fieldsAnnotationMap;
    private final Header header;
    private final DataKey<AnnotationsDirectory> mKey;
    private final DirectoryMap<MethodDef, AnnotationSet> methodsAnnotationMap;
    private final DirectoryMap<MethodDef, AnnotationGroup> parametersAnnotationMap;

    public AnnotationsDirectory() {
        super(4);
        Header header = new Header();
        this.header = header;
        DirectoryMap<FieldDef, AnnotationSet> directoryMap = new DirectoryMap<>(header.fieldCount, CREATOR_FIELDS);
        this.fieldsAnnotationMap = directoryMap;
        DirectoryMap<MethodDef, AnnotationSet> directoryMap2 = new DirectoryMap<>(header.methodCount, CREATOR_METHODS);
        this.methodsAnnotationMap = directoryMap2;
        DirectoryMap<MethodDef, AnnotationGroup> directoryMap3 = new DirectoryMap<>(header.parameterCount, CREATOR_PARAMS);
        this.parametersAnnotationMap = directoryMap3;
        this.mKey = new DataKey<>(this);
        addChildBlock(0, header);
        addChildBlock(1, directoryMap);
        addChildBlock(2, directoryMap2);
        addChildBlock(3, directoryMap3);
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public DataKey<AnnotationsDirectory> getKey() {
        return this.mKey;
    }

    @Override // com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        merge((AnnotationsDirectory) ((DataKey) key).getItem());
    }

    @Override // com.reandroid.dex.common.SectionItem
    public SectionType<AnnotationsDirectory> getSectionType() {
        return SectionType.ANNOTATION_DIRECTORY;
    }

    @Override // com.reandroid.dex.common.SectionItem
    public boolean isBlank() {
        return isEmpty();
    }

    public boolean isEmpty() {
        AnnotationSet item = this.header.classAnnotation.getItem();
        return (item == null || item.isEmpty()) && this.fieldsAnnotationMap.isEmpty() && this.methodsAnnotationMap.isEmpty() && this.parametersAnnotationMap.isEmpty();
    }

    public void sortFields() {
        this.fieldsAnnotationMap.sort();
    }

    public void sortMethods() {
        this.methodsAnnotationMap.sort();
        this.parametersAnnotationMap.sort();
    }

    public void link(Def<?> def) {
        if (def instanceof FieldDef) {
            this.fieldsAnnotationMap.link((FieldDef) def);
        } else if (def instanceof MethodDef) {
            MethodDef methodDef = (MethodDef) def;
            this.methodsAnnotationMap.link(methodDef);
            this.parametersAnnotationMap.link(methodDef);
        }
    }

    public void clear(DefIndex defIndex) {
        if (defIndex instanceof ClassId) {
            this.header.classAnnotation.setKey(null);
            return;
        }
        if (defIndex instanceof FieldDef) {
            this.fieldsAnnotationMap.remove((DirectoryMap<FieldDef, AnnotationSet>) defIndex);
        } else if (defIndex instanceof MethodDef) {
            MethodDef methodDef = (MethodDef) defIndex;
            this.methodsAnnotationMap.remove((DirectoryMap<MethodDef, AnnotationSet>) methodDef);
            this.parametersAnnotationMap.remove((DirectoryMap<MethodDef, AnnotationGroup>) methodDef);
        }
    }

    public AnnotationSetKey get(DefIndex defIndex) {
        Iterator<AnnotationsKey<?>> m187of;
        if (defIndex instanceof ClassId) {
            AnnotationSetKey annotationSetKey = (AnnotationSetKey) this.header.classAnnotation.getKey();
            return annotationSetKey == null ? AnnotationSetKey.empty() : annotationSetKey;
        }
        if (defIndex instanceof FieldDef) {
            m187of = this.fieldsAnnotationMap.getValueKeys((FieldDef) defIndex);
        } else if (defIndex instanceof MethodDef) {
            m187of = this.methodsAnnotationMap.getValueKeys((MethodDef) defIndex);
        } else {
            if (defIndex instanceof MethodParameterDef) {
                return getParameter((MethodParameterDef) defIndex);
            }
            m187of = EmptyIterator.m187of();
        }
        return AnnotationSetKey.combine((Iterator) ObjectsUtil.cast(m187of));
    }

    public void put(DefIndex defIndex, AnnotationSetKey annotationSetKey) {
        if (annotationSetKey != null && annotationSetKey.isEmpty()) {
            annotationSetKey = null;
        }
        if (defIndex instanceof ClassId) {
            this.header.classAnnotation.setKey(annotationSetKey);
            return;
        }
        if (defIndex instanceof FieldDef) {
            this.fieldsAnnotationMap.put((DirectoryMap<FieldDef, AnnotationSet>) defIndex, annotationSetKey);
        } else if (defIndex instanceof MethodDef) {
            this.methodsAnnotationMap.put((DirectoryMap<MethodDef, AnnotationSet>) defIndex, annotationSetKey);
        } else if (defIndex instanceof MethodParameterDef) {
            setParameter((MethodParameterDef) defIndex, annotationSetKey);
        }
    }

    public void remove(DefIndex defIndex) {
        put(defIndex, null);
    }

    public AnnotationItemKey getAnnotation(DefIndex defIndex, TypeKey typeKey) {
        AnnotationItem annotationItem = getAnnotationItem(defIndex, typeKey);
        if (annotationItem != null) {
            return annotationItem.getKey();
        }
        return null;
    }

    public Key getAnnotationValue(DefIndex defIndex, TypeKey typeKey, String str) {
        AnnotationElement annotationElement;
        AnnotationItem annotationItem = getAnnotationItem(defIndex, typeKey);
        if (annotationItem == null || (annotationElement = annotationItem.get(str)) == null) {
            return null;
        }
        return annotationElement.getValue();
    }

    private AnnotationItem getAnnotationItem(DefIndex defIndex, TypeKey typeKey) {
        Iterator<AnnotationSet> m187of;
        if (defIndex instanceof ClassId) {
            AnnotationSet item = this.header.classAnnotation.getItem();
            if (item != null) {
                return item.get(typeKey);
            }
            return null;
        }
        if (defIndex instanceof FieldDef) {
            m187of = this.fieldsAnnotationMap.getValues((DirectoryMap<FieldDef, AnnotationSet>) defIndex);
        } else if (defIndex instanceof MethodDef) {
            m187of = this.methodsAnnotationMap.getValues((DirectoryMap<MethodDef, AnnotationSet>) defIndex);
        } else if (defIndex instanceof MethodParameterDef) {
            MethodParameterDef methodParameterDef = (MethodParameterDef) defIndex;
            final int definitionIndex = methodParameterDef.getDefinitionIndex();
            m187of = ComputeIterator.m186of(this.parametersAnnotationMap.getValues((DirectoryMap<MethodDef, AnnotationGroup>) methodParameterDef.getMethodDef()), new Function() { // from class: com.reandroid.dex.data.AnnotationsDirectory$$ExternalSyntheticLambda1
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    AnnotationSet item2;
                    item2 = ((AnnotationGroup) obj).getItem(definitionIndex);
                    return item2;
                }
            });
        } else {
            m187of = EmptyIterator.m187of();
        }
        while (m187of.hasNext()) {
            AnnotationItem annotationItem = m187of.next().get(typeKey);
            if (annotationItem != null) {
                return annotationItem;
            }
        }
        return null;
    }

    public AnnotationSetKey getParameter(MethodParameterDef methodParameterDef) {
        final int definitionIndex = methodParameterDef.getDefinitionIndex();
        return AnnotationSetKey.combine(ComputeIterator.m186of(this.parametersAnnotationMap.getValues((DirectoryMap<MethodDef, AnnotationGroup>) methodParameterDef.getMethodDef()), new Function() { // from class: com.reandroid.dex.data.AnnotationsDirectory$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                AnnotationSetKey itemKey;
                itemKey = ((AnnotationGroup) obj).getItemKey(definitionIndex);
                return itemKey;
            }
        }));
    }

    public void setParameter(MethodParameterDef methodParameterDef, AnnotationSetKey annotationSetKey) {
        setParameters(methodParameterDef.getMethodDef(), getParameters(methodParameterDef.getMethodDef()).set(methodParameterDef.getDefinitionIndex(), annotationSetKey));
    }

    public AnnotationGroupKey getParameters(MethodDef methodDef) {
        return AnnotationGroupKey.combine(ComputeIterator.m186of(this.parametersAnnotationMap.getValues((DirectoryMap<MethodDef, AnnotationGroup>) methodDef), new Function() { // from class: com.reandroid.dex.data.AnnotationsDirectory$$ExternalSyntheticLambda5
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((AnnotationGroup) obj).getKey();
            }
        }));
    }

    public void setParameters(MethodDef methodDef, AnnotationGroupKey annotationGroupKey) {
        this.parametersAnnotationMap.put((DirectoryMap<MethodDef, AnnotationGroup>) methodDef, (annotationGroupKey == null || annotationGroupKey.isBlank()) ? null : annotationGroupKey.setParametersCount(methodDef.getParametersCount()));
    }

    public boolean contains(DefIndex defIndex) {
        if (defIndex instanceof ClassId) {
            AnnotationSet item = this.header.classAnnotation.getItem();
            return (item == null || item.isEmpty()) ? false : true;
        }
        if (defIndex instanceof FieldDef) {
            return this.fieldsAnnotationMap.contains((DirectoryMap<FieldDef, AnnotationSet>) defIndex);
        }
        if (defIndex instanceof MethodDef) {
            return this.methodsAnnotationMap.contains((DirectoryMap<MethodDef, AnnotationSet>) defIndex);
        }
        if (defIndex instanceof MethodParameterDef) {
            Iterator<AnnotationGroup> values = this.parametersAnnotationMap.getValues((DirectoryMap<MethodDef, AnnotationGroup>) ((MethodParameterDef) defIndex).getMethodDef());
            int definitionIndex = defIndex.getDefinitionIndex();
            while (values.hasNext()) {
                if (!values.next().isEmptyAt(definitionIndex)) {
                    return true;
                }
            }
        }
        return false;
    }

    public void replaceKeys(Key key, Key key2) {
        AnnotationSet item = this.header.classAnnotation.getItem();
        if (item != null) {
            item.replaceKeys(key, key2);
        }
        Iterator<AnnotationSet> values = this.fieldsAnnotationMap.getValues();
        while (values.hasNext()) {
            values.next().replaceKeys(key, key2);
        }
        Iterator<AnnotationSet> values2 = this.methodsAnnotationMap.getValues();
        while (values2.hasNext()) {
            values2.next().replaceKeys(key, key2);
        }
        Iterator<AnnotationGroup> values3 = this.parametersAnnotationMap.getValues();
        while (values3.hasNext()) {
            values3.next().replaceKeys(key, key2);
        }
    }

    @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        this.header.editInternal(block);
        this.fieldsAnnotationMap.editInternal();
        this.parametersAnnotationMap.editInternal();
    }

    @Override // com.reandroid.dex.data.DataItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        Iterator<IdItem> usedIds;
        AnnotationSet item = this.header.classAnnotation.getItem();
        if (item == null) {
            usedIds = EmptyIterator.m187of();
        } else {
            usedIds = item.usedIds();
        }
        return CombiningIterator.four(usedIds, new IterableIterator<AnnotationSet, IdItem>(this.fieldsAnnotationMap.getValues()) { // from class: com.reandroid.dex.data.AnnotationsDirectory.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(AnnotationSet annotationSet) {
                return annotationSet.usedIds();
            }
        }, new IterableIterator<AnnotationSet, IdItem>(this.methodsAnnotationMap.getValues()) { // from class: com.reandroid.dex.data.AnnotationsDirectory.2
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(AnnotationSet annotationSet) {
                return annotationSet.usedIds();
            }
        }, new IterableIterator<AnnotationGroup, IdItem>(this.parametersAnnotationMap.getValues()) { // from class: com.reandroid.dex.data.AnnotationsDirectory.3
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(AnnotationGroup annotationGroup) {
                return annotationGroup.usedIds();
            }
        });
    }

    @Override // com.reandroid.dex.common.SectionItemContainer
    protected void onPreRefresh() {
        this.header.refresh();
        super.onPreRefresh();
    }

    public void merge(AnnotationsDirectory annotationsDirectory) {
        if (annotationsDirectory == this) {
            return;
        }
        this.header.merge(annotationsDirectory.header);
        this.fieldsAnnotationMap.merge(annotationsDirectory.fieldsAnnotationMap);
        this.methodsAnnotationMap.merge(annotationsDirectory.methodsAnnotationMap);
        this.parametersAnnotationMap.merge(annotationsDirectory.parametersAnnotationMap);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            AnnotationsDirectory annotationsDirectory = (AnnotationsDirectory) obj;
            if (ObjectsUtil.equals(this.header, annotationsDirectory.header) && ObjectsUtil.equals(this.fieldsAnnotationMap, annotationsDirectory.fieldsAnnotationMap) && ObjectsUtil.equals(this.methodsAnnotationMap, annotationsDirectory.methodsAnnotationMap) && ObjectsUtil.equals(this.parametersAnnotationMap, annotationsDirectory.parametersAnnotationMap)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((((((this.header.hashCode() + 31) * 31) + this.fieldsAnnotationMap.hashCode()) * 31) + this.methodsAnnotationMap.hashCode()) * 31) + this.parametersAnnotationMap.hashCode();
    }

    public String toString() {
        return this.header + ", fields=" + this.fieldsAnnotationMap + ", methods=" + this.methodsAnnotationMap + ", parameters=" + this.parametersAnnotationMap;
    }

    static class Header extends SectionItem implements BlockRefresh {
        final DataItemIndirectReference<AnnotationSet> classAnnotation;
        final IndirectInteger fieldCount;
        final IndirectInteger methodCount;
        final IndirectInteger parameterCount;

        public Header() {
            super(16);
            this.classAnnotation = new DataItemIndirectReference<>(SectionType.ANNOTATION_SET, this, 0, UsageMarker.USAGE_ANNOTATION);
            this.fieldCount = new IndirectInteger(this, 4);
            this.methodCount = new IndirectInteger(this, 8);
            this.parameterCount = new IndirectInteger(this, 12);
        }

        public boolean isEmpty() {
            return this.classAnnotation.get() == 0 && this.fieldCount.get() == 0 && this.methodCount.get() == 0 && this.parameterCount.get() == 0;
        }

        @Override // com.reandroid.arsc.item.BlockItem, com.reandroid.arsc.base.Block
        public void onReadBytes(BlockReader blockReader) throws IOException {
            super.onReadBytes(blockReader);
            cacheItems();
        }

        private void cacheItems() {
            this.classAnnotation.pullItem();
            this.classAnnotation.addUniqueUser(this);
        }

        @Override // com.reandroid.arsc.base.BlockRefresh
        public void refresh() {
            this.classAnnotation.refresh();
            this.classAnnotation.addUniqueUser(this);
        }

        public void merge(Header header) {
            this.classAnnotation.setKey(header.classAnnotation.getKey());
        }

        @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.common.EditableItem
        public void editInternal(Block block) {
            this.classAnnotation.getUniqueItem(this);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            return ObjectsUtil.equals(this.classAnnotation.getItem(), ((Header) obj).classAnnotation.getItem());
        }

        public int hashCode() {
            return ObjectsUtil.hash(this.classAnnotation.getItem()) + 31;
        }

        public String toString() {
            return "class=" + this.classAnnotation + ", fields=" + this.fieldCount + ", methods=" + this.methodCount + ", parameters=" + this.parameterCount;
        }
    }

    static /* synthetic */ DirectoryEntry lambda$static$2() {
        return new DirectoryEntry(SectionType.ANNOTATION_SET);
    }

    static /* synthetic */ DirectoryEntry lambda$static$3() {
        return new DirectoryEntry(SectionType.ANNOTATION_SET);
    }

    static /* synthetic */ DirectoryEntry lambda$static$4() {
        return new DirectoryEntry(SectionType.ANNOTATION_GROUP);
    }
}
