package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.base.Ule128Item;
import com.reandroid.dex.common.DefIndex;
import com.reandroid.dex.common.EditableItem;
import com.reandroid.dex.common.HiddenApiFlag;
import com.reandroid.dex.common.IdDefinition;
import com.reandroid.dex.common.IdUsageIterator;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MemberKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.MemberProgram;
import com.reandroid.dex.sections.Section;
import com.reandroid.dex.sections.SectionList;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliDef;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.MultiMap;
import com.reandroid.utils.collection.SingleIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class Def<T extends IdItem> extends FixedDexContainerWithTool implements IdDefinition<T>, MemberProgram, EditableItem, Comparable<Def<T>>, SmaliRegion, DefIndex, IdUsageIterator {
    private final Ule128Item accessFlags;
    private HiddenApiFlagValue hiddenApiFlagValue;
    private int mCachedIndex;
    private boolean mCachedIndexUpdated;
    private T mDefId;
    private final Ule128Item relativeId;
    private final SectionType<T> sectionType;

    @Override // com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
    }

    public abstract void fromSmali(Smali smali);

    @Override // com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public abstract MemberKey getKey();

    public abstract SmaliDef toSmali();

    public Def(int i, SectionType<T> sectionType) {
        super(i + 2);
        this.sectionType = sectionType;
        Ule128Item ule128Item = new Ule128Item(true);
        this.relativeId = ule128Item;
        Ule128Item ule128Item2 = new Ule128Item();
        this.accessFlags = ule128Item2;
        addChild(0, ule128Item);
        addChild(1, ule128Item2);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationSetKey getAnnotation() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory == null) {
            return AnnotationSetKey.empty();
        }
        return annotationsDirectory.get(this);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void setAnnotation(AnnotationSetKey annotationSetKey) {
        if (annotationSetKey == null || annotationSetKey.isEmpty()) {
            AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
            if (annotationsDirectory == null || !annotationsDirectory.contains(this)) {
                return;
            }
            getOrCreateUniqueAnnotationsDirectory().put(this, null);
            return;
        }
        getOrCreateUniqueAnnotationsDirectory().put(this, annotationSetKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void clearAnnotations() {
        setAnnotation(AnnotationSetKey.empty());
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotations() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        return annotationsDirectory != null && annotationsDirectory.contains(this);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationItemKey getAnnotation(TypeKey typeKey) {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.getAnnotation(this, typeKey);
        }
        return null;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public Key getAnnotationValue(TypeKey typeKey, String str) {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.getAnnotationValue(this, typeKey, str);
        }
        return null;
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public Iterator<HiddenApiFlag> getHiddenApiFlags() {
        HiddenApiFlagValue hiddenApiFlag = getHiddenApiFlag();
        if (hiddenApiFlag != null) {
            return hiddenApiFlag.iterator();
        }
        return EmptyIterator.m187of();
    }

    public void addHiddenApiFlags(Iterator<HiddenApiFlag> it) {
        while (it.hasNext()) {
            addHiddenApiFlag(it.next());
        }
    }

    public void addHiddenApiFlag(HiddenApiFlag hiddenApiFlag) {
        if (hiddenApiFlag != null) {
            getOrCreateHiddenApiFlagValue().add(hiddenApiFlag);
        }
    }

    public void removeHiddenApiFlag(HiddenApiFlag hiddenApiFlag) {
        HiddenApiFlagValue hiddenApiFlag2;
        if (hiddenApiFlag == null || (hiddenApiFlag2 = getHiddenApiFlag()) == null) {
            return;
        }
        hiddenApiFlag2.remove(hiddenApiFlag);
    }

    public void removeHiddenApiFlags() {
        HiddenApiFlagValue hiddenApiFlag = getHiddenApiFlag();
        if (hiddenApiFlag != null) {
            hiddenApiFlag.clear();
        }
    }

    public HiddenApiFlagValue getOrCreateHiddenApiFlagValue() {
        HiddenApiFlagValue hiddenApiFlag = getHiddenApiFlag();
        if (hiddenApiFlag != null) {
            return hiddenApiFlag;
        }
        Section<T1> orCreateSection = getOrCreateSection(SectionType.HIDDEN_API);
        HiddenApiRestrictions hiddenApiRestrictions = (HiddenApiRestrictions) orCreateSection.get(0);
        if (hiddenApiRestrictions == null) {
            hiddenApiRestrictions = (HiddenApiRestrictions) orCreateSection.createItem();
        }
        return hiddenApiRestrictions.getFlagValue(getKey());
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public int getHiddenApiFlagsValue() {
        HiddenApiFlagValue hiddenApiFlag = getHiddenApiFlag();
        if (hiddenApiFlag != null) {
            return hiddenApiFlag.get();
        }
        return HiddenApiFlag.NO_RESTRICTION;
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public void setHiddenApiFlagsValue(int i) {
        if (i == HiddenApiFlag.NO_RESTRICTION) {
            removeHiddenApiFlags();
        } else {
            getOrCreateHiddenApiFlagValue().set(i);
        }
    }

    public HiddenApiFlagValue getHiddenApiFlag() {
        return this.hiddenApiFlagValue;
    }

    public void linkHiddenApiFlagValueInternal(HiddenApiFlagValue hiddenApiFlagValue) {
        this.hiddenApiFlagValue = hiddenApiFlagValue;
    }

    public void removeSelf() {
        DefArray<Def<T>> parentArray = getParentArray();
        if (parentArray != null) {
            parentArray.remove((DefArray<Def<T>>) this);
        }
    }

    @Override // com.reandroid.dex.common.IdDefinition
    public boolean isRemoved() {
        T id;
        return getParent() == null || (id = getId()) == null || id.isRemoved();
    }

    void onRemove() {
        HiddenApiFlagValue hiddenApiFlag = getHiddenApiFlag();
        if (hiddenApiFlag != null) {
            linkHiddenApiFlagValueInternal(null);
            hiddenApiFlag.removeSelf();
        }
        this.mCachedIndexUpdated = true;
        this.mDefId = null;
        this.relativeId.set(0);
    }

    public void setKey(Key key) {
        setItem(key);
    }

    public AnnotationsDirectory getAnnotationsDirectory() {
        ClassId classId = getClassId();
        if (classId != null) {
            return classId.getAnnotationsDirectory();
        }
        return null;
    }

    public AnnotationsDirectory getOrCreateUniqueAnnotationsDirectory() {
        ClassId classId = getClassId();
        if (classId != null) {
            return classId.getOrCreateUniqueAnnotationsDirectory();
        }
        return null;
    }

    public ClassId getClassId() {
        TypeKey defining;
        MultiMap pool;
        ClassId classId;
        ClassData classData;
        ClassId classId2;
        DefArray<Def<T>> parentArray = getParentArray();
        if (parentArray != null && (classId2 = parentArray.getClassId()) != null) {
            return classId2;
        }
        SectionList sectionList = getSectionList();
        if (sectionList == null || sectionList.isReading() || (defining = getDefining()) == null || (pool = getPool(SectionType.CLASS_ID)) == null || (classId = (ClassId) pool.get(defining)) == null || (classData = getClassData()) == null) {
            return null;
        }
        classData.setClassId(classId);
        return classId;
    }

    public TypeKey getDefining() {
        MemberKey key = getKey();
        if (key != null) {
            return key.getDeclaring();
        }
        return null;
    }

    public int getRelativeIdValue() {
        return this.relativeId.get();
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public int getAccessFlagsValue() {
        return this.accessFlags.get();
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public void setAccessFlagsValue(int i) {
        this.accessFlags.set(i);
    }

    @Override // com.reandroid.dex.common.IdDefinition
    public T getId() {
        return this.mDefId;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void setItem(Key key) {
        IdItem id = getId();
        if (id == null || !key.equals(id.getKey())) {
            setItem((Def<T>) getOrCreateSection(this.sectionType).getOrCreate(key));
        }
    }

    void setItem(T t) {
        this.mDefId = t;
        updateIndex();
    }

    @Override // com.reandroid.dex.common.DefIndex
    public int getDefinitionIndex() {
        if (!this.mCachedIndexUpdated) {
            this.mCachedIndexUpdated = true;
            this.mCachedIndex = calculateDefinitionIndex();
        }
        return this.mCachedIndex;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private int calculateDefinitionIndex() {
        Def def;
        DefArray<Def<T>> parentArray = getParentArray();
        if (parentArray != null && (def = (Def) parentArray.get(getIndex() - 1)) != null) {
            return getRelativeIdValue() + def.getDefinitionIndex();
        }
        return this.relativeId.get();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private int getPreviousIdIndex() {
        Def def;
        DefArray<Def<T>> parentArray = getParentArray();
        if (parentArray == null || (def = (Def) parentArray.get(getIndex() - 1)) == null) {
            return 0;
        }
        return def.getDefinitionIndex();
    }

    private ClassData getClassData() {
        DefArray<Def<T>> parentArray = getParentArray();
        if (parentArray != null) {
            return parentArray.getClassData();
        }
        return null;
    }

    private DefArray<Def<T>> getParentArray() {
        return (DefArray) getParent();
    }

    @Override // com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        cacheItem();
    }

    private void cacheItem() {
        T t = (T) getSectionItem(this.sectionType, getDefinitionIndex());
        this.mDefId = t;
        if (t != null) {
            t.addUsageType(IdItem.USAGE_DEFINITION);
        }
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        updateIndex();
        updateHiddenApiFlag();
    }

    private void updateIndex() {
        resetIndex();
        T t = (T) this.mDefId.getReplace();
        this.mDefId = t;
        this.relativeId.set(t.getIndex() - getPreviousIdIndex());
        t.addUsageType(IdItem.USAGE_DEFINITION);
    }

    void resetIndex() {
        this.mCachedIndexUpdated = false;
    }

    private void updateHiddenApiFlag() {
        HiddenApiFlagValue hiddenApiFlagValue = this.hiddenApiFlagValue;
        if (hiddenApiFlagValue == null || !hiddenApiFlagValue.isRemoved()) {
            return;
        }
        this.hiddenApiFlagValue = null;
    }

    public void replaceKeys(Key key, Key key2) {
        Key key3 = getKey();
        Key replaceKey = key3.replaceKey(key, key2);
        if (key3 != replaceKey) {
            setItem(replaceKey);
        }
    }

    @Override // com.reandroid.dex.common.IdDefinition, com.reandroid.dex.common.IdUsageIterator
    public boolean uses(Key key) {
        MemberKey key2 = getKey();
        if (key.equals(key2)) {
            return false;
        }
        return key2.uses(key);
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return SingleIterator.m208of(getId());
    }

    public void merge(Def<?> def) {
        setItem(def.getKey());
        setAccessFlagsValue(def.getAccessFlagsValue());
        HiddenApiFlagValue hiddenApiFlag = def.getHiddenApiFlag();
        if (hiddenApiFlag != null) {
            addHiddenApiFlag(hiddenApiFlag.getRestriction());
            addHiddenApiFlag(hiddenApiFlag.getDomain());
        }
    }

    @Override // java.lang.Comparable
    public int compareTo(Def<T> def) {
        if (def == null) {
            return -1;
        }
        return SectionTool.compareIdx(getId(), def.getId());
    }
}
