package com.reandroid.dex.p012id;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.item.IndirectInteger;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.common.DefIndex;
import com.reandroid.dex.common.IdDefinition;
import com.reandroid.dex.common.SectionTool;
import com.reandroid.dex.dalvik.DalvikEnclosing;
import com.reandroid.dex.dalvik.DalvikMemberClass;
import com.reandroid.dex.data.AnnotationsDirectory;
import com.reandroid.dex.data.ClassData;
import com.reandroid.dex.data.Def;
import com.reandroid.dex.data.EncodedArray;
import com.reandroid.dex.data.FieldDef;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.data.TypeList;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.program.ClassProgram;
import com.reandroid.dex.reference.DataItemIndirectReference;
import com.reandroid.dex.reference.TypeListReference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliClass;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.InstanceIterator;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class ClassId extends IdItem implements ClassProgram, IdDefinition<TypeId>, DefIndex, Comparable<ClassId> {
    private static final int SIZE = 32;
    private final IndirectInteger accessFlagValue;
    private final DataItemIndirectReference<AnnotationsDirectory> annotationsDirectory;
    private final DataItemIndirectReference<ClassData> classData;
    private final ClassTypeId classTypeId;
    private final TypeListReference interfaces;
    private final SourceFile sourceFile;
    private final DataItemIndirectReference<EncodedArray> staticValues;
    private final SuperClassId superClassId;

    @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.base.UsageMarker
    public void clearUsageType() {
    }

    public ClassId() {
        super(32);
        this.classTypeId = new ClassTypeId(this, 0);
        this.accessFlagValue = new IndirectInteger(this, 4);
        this.superClassId = new SuperClassId(this, 8);
        this.interfaces = new TypeListReference(this, 12, USAGE_INTERFACE);
        this.sourceFile = new SourceFile(this, 16);
        this.annotationsDirectory = new DataItemIndirectReference<>(SectionType.ANNOTATION_DIRECTORY, this, 20, UsageMarker.USAGE_DEFINITION);
        this.classData = new DataItemIndirectReference<>(SectionType.CLASS_DATA, this, 24, UsageMarker.USAGE_DEFINITION);
        this.staticValues = new DataItemIndirectReference<>(SectionType.ENCODED_ARRAY, this, 28, UsageMarker.USAGE_STATIC_VALUES);
        addUsageType(UsageMarker.USAGE_DEFINITION);
    }

    @Override // com.reandroid.dex.common.EditableItem
    public void edit() {
        editInternal(this);
    }

    @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        this.annotationsDirectory.editInternal(this);
        this.classData.editInternal(this);
        this.staticValues.editInternal(this);
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem
    public SectionType<ClassId> getSectionType() {
        return SectionType.CLASS_ID;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem, com.reandroid.dex.key.KeyItem
    public TypeKey getKey() {
        TypeId id = getId();
        return (TypeKey) checkKey(id != null ? id.getKey() : null);
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.key.KeyReference
    public void setKey(Key key) {
        TypeKey key2 = getKey();
        if (ObjectsUtil.equals(key2, key)) {
            return;
        }
        this.classTypeId.setKey(key);
        keyChanged(key2);
    }

    @Override // com.reandroid.dex.common.DefIndex
    public int getDefinitionIndex() {
        return getIndex();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationSetKey getAnnotation() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.get(this);
        }
        return AnnotationSetKey.empty();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void setAnnotation(AnnotationSetKey annotationSetKey) {
        writeAnnotation(annotationSetKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void clearAnnotations() {
        writeAnnotation(AnnotationSetKey.empty());
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotations() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.contains(this);
        }
        return false;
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

    private void writeAnnotation(AnnotationSetKey annotationSetKey) {
        if (annotationSetKey == null || annotationSetKey.isEmpty()) {
            if (hasAnnotations()) {
                getOrCreateUniqueAnnotationsDirectory().remove(this);
                return;
            }
            return;
        }
        getOrCreateUniqueAnnotationsDirectory().put(this, annotationSetKey);
    }

    @Deprecated
    public String getName() {
        TypeId id = getId();
        if (id != null) {
            return id.getName();
        }
        return null;
    }

    @Deprecated
    public void setName(String str) {
        setKey(new TypeKey(str));
    }

    public ClassTypeId getClassTypeId() {
        return this.classTypeId;
    }

    @Override // com.reandroid.dex.common.IdDefinition
    public TypeId getId() {
        return (TypeId) getClassTypeId().getItem();
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public int getAccessFlagsValue() {
        return this.accessFlagValue.get();
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public void setAccessFlagsValue(int i) {
        this.accessFlagValue.set(i);
    }

    public void setId(TypeId typeId) {
        this.classTypeId.setItem((ClassTypeId) typeId);
    }

    public SuperClassId getSuperClassId() {
        return this.superClassId;
    }

    public TypeId getSuperClassType() {
        return (TypeId) getSuperClassId().getItem();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public TypeKey getSuperClassKey() {
        return getSuperClassId().getKey();
    }

    public void setSuperClass(TypeKey typeKey) {
        this.superClassId.setKey(typeKey);
    }

    public SourceFile getSourceFileReference() {
        return this.sourceFile;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public String getSourceFileName() {
        return getSourceFileReference().getString();
    }

    public void setSourceFile(String str) {
        getSourceFileReference().setString(str);
    }

    public Iterator<TypeKey> getInstanceKeys() {
        return CombiningIterator.singleOne(getSuperClassKey(), getInterfacesKey().iterator());
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public TypeListKey getInterfacesKey() {
        TypeListKey key = this.interfaces.getKey();
        return key == null ? TypeListKey.empty() : key;
    }

    public TypeList getInterfaceTypeList() {
        return (TypeList) this.interfaces.getItem();
    }

    public TypeListReference getInterfacesReference() {
        return this.interfaces;
    }

    public void setInterfaces(TypeListKey typeListKey) {
        this.interfaces.setKey(typeListKey);
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<FieldDef> declaredFields() {
        return CombiningIterator.two(getStaticFields(), getInstanceFields());
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<FieldDef> getStaticFields() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getStaticFields();
        }
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<FieldDef> getInstanceFields() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getInstanceFields();
        }
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getInstanceFieldsCount() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getInstanceFieldsCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getStaticFieldsCount() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getStaticFieldsCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasStaticFields() {
        return getStaticFieldsCount() != 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasInstanceFields() {
        return getInstanceFieldsCount() != 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<MethodDef> getDirectMethods() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getDirectMethods();
        }
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<MethodDef> getVirtualMethods() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getVirtualMethods();
        }
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<MethodDef> declaredMethods() {
        return CombiningIterator.two(getDirectMethods(), getVirtualMethods());
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getDirectMethodsCount() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getDirectMethodsCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getVirtualMethodsCount() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.getVirtualMethodsCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasDirectMethods() {
        return getDirectMethodsCount() != 0;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasVirtualMethods() {
        return getVirtualMethodsCount() != 0;
    }

    public TypeKey getDalvikEnclosing() {
        DalvikEnclosing<?> m113of = DalvikEnclosing.m113of(this);
        if (m113of != null) {
            return m113of.getEnclosingClass();
        }
        return null;
    }

    public Iterator<TypeKey> getDalvikMemberClasses() {
        DalvikMemberClass m117of = DalvikMemberClass.m117of(this);
        if (m117of != null) {
            return m117of.getMembers();
        }
        return EmptyIterator.m187of();
    }

    public AnnotationsDirectory getUniqueAnnotationsDirectory() {
        return this.annotationsDirectory.getUniqueItem(this);
    }

    public AnnotationsDirectory getOrCreateUniqueAnnotationsDirectory() {
        return this.annotationsDirectory.getOrCreateUniqueItem(this);
    }

    public AnnotationsDirectory getAnnotationsDirectory() {
        return this.annotationsDirectory.getItem();
    }

    public void setAnnotationsDirectory(AnnotationsDirectory annotationsDirectory) {
        this.annotationsDirectory.setItem((DataItemIndirectReference<AnnotationsDirectory>) annotationsDirectory);
    }

    public ClassData getOrCreateClassData() {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData;
        }
        ClassData classData2 = (ClassData) getOrCreateSection(SectionType.CLASS_DATA).createItem();
        setClassData(classData2);
        return classData2;
    }

    public Def<?> getDef(Key key) {
        ClassData classData = getClassData();
        if (classData != null) {
            return classData.get(key);
        }
        return null;
    }

    public ClassData getClassData() {
        ClassData item = this.classData.getItem();
        linkClassData(item);
        return item;
    }

    public void setClassData(ClassData classData) {
        this.classData.setItem((DataItemIndirectReference<ClassData>) classData);
        linkClassData(classData);
    }

    public EncodedArray getStaticValuesEncodedArray() {
        EncodedArray item = this.staticValues.getItem();
        if (item != null) {
            item.addUniqueUser(this);
        }
        return item;
    }

    public ArrayValueKey getStaticValues() {
        return (ArrayValueKey) this.staticValues.getKey();
    }

    public void setStaticValues(ArrayValueKey arrayValueKey) {
        this.staticValues.setKey(arrayValueKey);
        this.staticValues.addUniqueUser(this);
    }

    public void setStaticValues(EncodedArray encodedArray) {
        this.staticValues.setItem((DataItemIndirectReference<EncodedArray>) encodedArray);
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        this.annotationsDirectory.addUniqueUser(this);
        this.classData.addUniqueUser(this);
        this.staticValues.addUniqueUser(this);
        this.classTypeId.refresh();
        this.superClassId.refresh();
        this.interfaces.refresh();
        this.sourceFile.refresh();
        this.annotationsDirectory.refresh();
        this.classData.refresh();
        this.staticValues.refresh();
    }

    @Override // com.reandroid.dex.p012id.IdItem
    void cacheItems() {
        this.classTypeId.pullItem();
        this.superClassId.pullItem();
        this.interfaces.pullItem();
        this.sourceFile.pullItem();
        this.annotationsDirectory.pullItem();
        this.classData.pullItem();
        this.staticValues.pullItem();
        this.annotationsDirectory.addUniqueUser(this);
        this.classData.addUniqueUser(this);
        this.staticValues.addUniqueUser(this);
        linkClassData(this.classData.getItem());
    }

    private void linkClassData(ClassData classData) {
        if (classData != null) {
            classData.setClassId(this);
        }
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.SectionItem
    public void removeSelf() {
        super.removeSelf();
        this.classTypeId.unlink();
        this.superClassId.unlink();
        this.sourceFile.unlink();
        this.classData.unlink();
        this.annotationsDirectory.unlink();
        this.staticValues.unlink();
    }

    @Override // com.reandroid.dex.common.SectionItem, com.reandroid.dex.common.IdDefinition
    public boolean isRemoved() {
        return super.isRemoved();
    }

    public void replaceKeys(Key key, Key key2) {
        this.classTypeId.replaceKeys(key, key2);
        this.superClassId.replaceKeys(key, key2);
        if (getAnnotationsDirectory() != null) {
            getUniqueAnnotationsDirectory().replaceKeys(key, key2);
        }
        this.interfaces.replaceKeys(key, key2);
        ClassData classData = getClassData();
        if (classData != null) {
            classData.replaceKeys(key, key2);
        }
    }

    @Override // com.reandroid.dex.common.IdUsageIterator
    public boolean uses(Key key) {
        if (key != null && !key.equals(getKey())) {
            if (getSuperClassKey().uses(key) || getInterfacesKey().uses(key)) {
                return true;
            }
            AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
            if (annotationsDirectory != null && annotationsDirectory.uses(key)) {
                return true;
            }
            ClassData classData = getClassData();
            if (classData != null && classData.uses(key)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.p012id.IdItem, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        return listUsedIds().iterator();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ArrayCollection<IdItem> listUsedIds() {
        ArrayCollection<IdItem> arrayCollection = new ArrayCollection<>(200);
        arrayCollection.add(this.classTypeId.getItem());
        arrayCollection.add(this.superClassId.getItem());
        arrayCollection.add(this.sourceFile.getItem());
        arrayCollection.addAll(this.interfaces.iterator());
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            arrayCollection.addAll(annotationsDirectory.usedIds());
        }
        ClassData classData = getClassData();
        if (classData != null) {
            arrayCollection.addAll(classData.usedIds());
        }
        EncodedArray staticValuesEncodedArray = getStaticValuesEncodedArray();
        if (staticValuesEncodedArray != null) {
            arrayCollection.addAll(staticValuesEncodedArray.usedIds());
        }
        int size = arrayCollection.size();
        for (int i = 0; i < size; i++) {
            arrayCollection.addAll(arrayCollection.get(i).usedIds());
        }
        return arrayCollection;
    }

    public void merge(ClassId classId) {
        if (classId != this) {
            this.accessFlagValue.set(classId.accessFlagValue.get());
            this.superClassId.setKey(classId.superClassId.getKey());
            this.sourceFile.setKey(classId.sourceFile.getKey());
            this.interfaces.setKey(classId.interfaces.getKey());
            this.annotationsDirectory.setKey(classId.annotationsDirectory.getKey());
            EncodedArray staticValuesEncodedArray = classId.getStaticValuesEncodedArray();
            if (staticValuesEncodedArray != null) {
                this.staticValues.getOrCreate().merge(staticValuesEncodedArray);
            }
            ClassData classData = classId.getClassData();
            if (classData != null) {
                getOrCreateClassData().merge(classData);
            }
        }
    }

    public void fromSmali(SmaliClass smaliClass) throws IOException {
        setKey(smaliClass.getKey());
        setAccessFlagsValue(smaliClass.getAccessFlagsValue());
        setSuperClass(smaliClass.getSuperClassKey());
        setSourceFile(smaliClass.getSourceFileName());
        setInterfaces(smaliClass.getInterfacesKey());
        if (smaliClass.hasClassData()) {
            getOrCreateClassData().fromSmali(smaliClass);
        }
        if (smaliClass.hasAnnotation()) {
            setAnnotation(smaliClass.getAnnotationSetKey());
        }
    }

    public SmaliClass toSmali() {
        SmaliClass smaliClass = new SmaliClass();
        smaliClass.setKey(getKey());
        smaliClass.setAccessFlags(InstanceIterator.m194of(getAccessFlags(), AccessFlag.class));
        smaliClass.setSuperClass(getSuperClassKey());
        smaliClass.setSourceFile(getSourceFileReference().getKey());
        smaliClass.setInterfaces(getInterfacesReference().getKey());
        smaliClass.setAnnotation(getAnnotation());
        ClassData classData = getClassData();
        if (classData != null) {
            classData.toSmali(smaliClass);
        }
        return smaliClass;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        ClassData classData = getClassData();
        getClassTypeId().append(smaliWriter);
        getSuperClassId().append(smaliWriter);
        getSourceFileReference().append(smaliWriter);
        getInterfacesKey().appendInterfaces(smaliWriter);
        getAnnotation().appendClass(smaliWriter);
        if (classData != null) {
            smaliWriter.newLine();
            classData.append(smaliWriter);
        }
    }

    @Override // java.lang.Comparable
    public int compareTo(ClassId classId) {
        if (classId == null) {
            return -1;
        }
        if (classId == this) {
            return 0;
        }
        return SectionTool.compareIdx(getId(), classId.getId());
    }

    public String toString() {
        if (isReading()) {
            return ".class " + getKey();
        }
        return SmaliWriter.toStringSafe(this);
    }
}
