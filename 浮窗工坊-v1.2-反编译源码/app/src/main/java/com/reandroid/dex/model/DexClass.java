package com.reandroid.dex.model;

import com.reandroid.common.ReflectionUtil;
import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.dalvik.DalvikInnerClass;
import com.reandroid.dex.data.ClassData;
import com.reandroid.dex.data.FieldDef;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.ClassProgram;
import com.reandroid.dex.program.FieldProgram;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliField;
import com.reandroid.dex.smali.model.SmaliMethod;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.InstanceIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.SingleIterator;
import com.reandroid.utils.collection.UniqueIterator;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DexClass extends DexDeclaration implements ClassProgram, Comparable<DexClass> {
    private final ClassId classId;
    private final DexLayout dexLayout;

    @Override // com.reandroid.dex.model.DexDeclaration
    public DexClass getDexClass() {
        return this;
    }

    public DexClass(DexLayout dexLayout, ClassId classId) {
        this.dexLayout = dexLayout;
        this.classId = classId;
    }

    public boolean usesNative() {
        if (isNative()) {
            return true;
        }
        Iterator<DexMethod> declaredMethods = declaredMethods();
        while (declaredMethods.hasNext()) {
            if (declaredMethods.next().isNative()) {
                return true;
            }
        }
        Iterator<DexField> declaredFields = declaredFields();
        while (declaredFields.hasNext()) {
            if (declaredFields.next().isNative()) {
                return true;
            }
        }
        return false;
    }

    public void replaceKeys(Key key, Key key2) {
        getId().replaceKeys(key, key2);
    }

    public Set<DexClass> getRequired() {
        return getRequired(null);
    }

    public Set<DexClass> getRequired(Predicate<TypeKey> predicate) {
        HashSet hashSet = new HashSet();
        hashSet.add(this);
        searchRequired(predicate, hashSet);
        return hashSet;
    }

    private void searchRequired(Predicate<TypeKey> predicate, Set<DexClass> set) {
        DexClassRepository classRepository = getClassRepository();
        Iterator<TypeKey> usedTypes = usedTypes();
        while (usedTypes.hasNext()) {
            TypeKey declaring = usedTypes.next().getDeclaring();
            if (predicate == null || predicate.test(declaring)) {
                DexClass dexClass = classRepository.getDexClass(declaring);
                if (dexClass != null && !set.contains(dexClass)) {
                    set.add(dexClass);
                    dexClass.searchRequired(predicate, set);
                }
            }
        }
    }

    public Iterator<TypeKey> usedTypes() {
        return InstanceIterator.m194of(new IterableIterator<Key, Key>(ComputeIterator.m186of(getId().usedIds(), new Function() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((IdItem) obj).getKey();
            }
        })) { // from class: com.reandroid.dex.model.DexClass.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<Key> iterator(Key key) {
                return key.contents();
            }
        }, TypeKey.class);
    }

    public DexMethod getStaticConstructor() {
        return getDeclaredMethod(MethodKey.CONSTRUCTOR_STATIC.changeDeclaring(getDefining()));
    }

    public DexField getField(FieldKey fieldKey) {
        DexField field;
        if (!isAccessibleTo(fieldKey.getDeclaring())) {
            return null;
        }
        DexField declaredField = getDeclaredField(fieldKey);
        if (declaredField != null) {
            return declaredField;
        }
        DexClass superClass = getSuperClass();
        if (superClass != null && (field = superClass.getField(fieldKey)) != null) {
            if (field.isAccessibleTo(getDefining())) {
                return field;
            }
            return null;
        }
        Iterator<DexClass> interfaceClasses = getInterfaceClasses();
        while (interfaceClasses.hasNext()) {
            DexField field2 = interfaceClasses.next().getField(fieldKey);
            if (field2 != null && field2.isAccessibleTo(getDefining())) {
                return field2;
            }
        }
        return null;
    }

    public DexField getDeclaredField(FieldKey fieldKey, boolean z) {
        if (z) {
            return getDeclaredField(fieldKey.getName());
        }
        return getDeclaredField(fieldKey);
    }

    public DexField getDeclaredField(FieldKey fieldKey) {
        Iterator<DexField> declaredFields = declaredFields();
        while (declaredFields.hasNext()) {
            DexField next = declaredFields.next();
            if (fieldKey.equalsIgnoreDeclaring(next.getKey())) {
                return next;
            }
        }
        return null;
    }

    public DexField getDeclaredField(String str) {
        Iterator<DexField> declaredFields = declaredFields();
        while (declaredFields.hasNext()) {
            DexField next = declaredFields.next();
            if (ObjectsUtil.equals(next.getName(), str)) {
                return next;
            }
        }
        return null;
    }

    public DexMethod getMethod(MethodKey methodKey) {
        DexMethod declaredMethod = getDeclaredMethod(methodKey);
        if (declaredMethod != null) {
            return declaredMethod;
        }
        Iterator<DexClass> superTypes = getSuperTypes();
        while (superTypes.hasNext()) {
            DexMethod declaredMethod2 = superTypes.next().getDeclaredMethod(methodKey);
            if (declaredMethod2 != null && declaredMethod2.isAccessibleTo(methodKey.getDeclaring())) {
                return declaredMethod2;
            }
        }
        return null;
    }

    public Iterator<DexMethod> getMethods(MethodKey methodKey) {
        return getMethods(methodKey, false);
    }

    public Iterator<DexMethod> getMethods(final MethodKey methodKey, final boolean z) {
        final TypeKey key = getKey();
        return CombiningIterator.two(getDeclaredMethods(methodKey), ComputeIterator.m186of(getSuperTypes(), new Function() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda4
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexClass.lambda$getMethods$0(MethodKey.this, z, key, (DexClass) obj);
            }
        }));
    }

    static /* synthetic */ DexMethod lambda$getMethods$0(MethodKey methodKey, boolean z, TypeKey typeKey, DexClass dexClass) {
        DexMethod declaredMethod = dexClass.getDeclaredMethod(methodKey);
        if (declaredMethod == null || declaredMethod.isPrivate()) {
            return null;
        }
        if (z || declaredMethod.isAccessibleTo(typeKey)) {
            return declaredMethod;
        }
        return null;
    }

    public Iterator<DexMethod> getExtending(final MethodKey methodKey) {
        return CombiningIterator.m184of(getDeclaredMethod(methodKey), ComputeIterator.m186of(getExtending(), new Function() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                Iterator extending;
                extending = ((DexClass) obj).getExtending(MethodKey.this);
                return extending;
            }
        }));
    }

    public Iterator<DexMethod> getImplementations(final MethodKey methodKey) {
        return CombiningIterator.m184of(getDeclaredMethod(methodKey), ComputeIterator.m186of(getImplementations(), new Function() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda5
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                Iterator implementations;
                implementations = ((DexClass) obj).getImplementations(MethodKey.this);
                return implementations;
            }
        }));
    }

    public Iterator<MethodKey> getOverridingKeys(MethodKey methodKey) {
        final MethodKey changeDeclaring = methodKey.changeDeclaring(getKey());
        return CombiningIterator.m185of(CombiningIterator.singleOne(changeDeclaring, SingleIterator.m208of(getBridging(methodKey))), ComputeIterator.m186of(getOverriding(), new Function() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda8
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                Iterator overridingKeys;
                overridingKeys = ((DexClass) obj).getOverridingKeys(MethodKey.this);
                return overridingKeys;
            }
        }));
    }

    private MethodKey getBridging(MethodKey methodKey) {
        DexMethod declaredMethod = getDeclaredMethod(methodKey, false);
        if (declaredMethod != null) {
            return declaredMethod.getBridging();
        }
        return null;
    }

    public boolean containsDeclaredMethod(MethodKey methodKey) {
        ClassData classData;
        return (methodKey == null || (classData = getClassData()) == null || classData.getMethod(methodKey) == null) ? false : true;
    }

    public DexMethod getDeclaredMethod(MethodKey methodKey) {
        return getDeclaredMethod(methodKey, false);
    }

    public DexMethod getDeclaredMethod(MethodKey methodKey, boolean z) {
        Iterator<DexMethod> declaredMethods = declaredMethods();
        while (declaredMethods.hasNext()) {
            DexMethod next = declaredMethods.next();
            MethodKey key = next.getKey();
            if (methodKey.equalsNameAndParameters(key) && (z || methodKey.equalsReturnType(key))) {
                return next;
            }
        }
        return null;
    }

    public Iterator<DexMethod> getDeclaredMethods(final MethodKey methodKey) {
        return FilterIterator.m191of(declaredMethods(), new Predicate() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda7
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equalsNameAndParameters;
                equalsNameAndParameters = MethodKey.this.equalsNameAndParameters(((DexMethod) obj).getKey());
                return equalsNameAndParameters;
            }
        });
    }

    public Iterator<DexClass> getOverridingAndSuperTypes() {
        return CombiningIterator.two(getOverriding(), getSuperTypes());
    }

    public Iterator<DexClass> getSuperTypes() {
        return new UniqueIterator(new IterableIterator<DexClass, DexClass>(CombiningIterator.two(SingleIterator.m208of(getSuperClass()), getInterfaceClasses())) { // from class: com.reandroid.dex.model.DexClass.2
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexClass> iterator(DexClass dexClass) {
                return CombiningIterator.two(SingleIterator.m208of(dexClass), dexClass.getSuperTypes());
            }
        }).exclude(this);
    }

    public Iterator<DexClass> getOverriding() {
        return CombiningIterator.two(getExtending(), getImplementations());
    }

    public Iterator<DexClass> getExtending() {
        return getDexLayout().searchExtending(getKey());
    }

    public Iterator<DexClass> getImplementations() {
        return getDexLayout().searchImplementations(getKey());
    }

    public DexClass getSuperClass() {
        return search(getSuperClassKey());
    }

    public boolean isInstance(TypeKey typeKey) {
        if (typeKey == null) {
            return false;
        }
        if (typeKey.equals(TypeKey.OBJECT)) {
            return true;
        }
        TypeKey superClassKey = getSuperClassKey();
        if (typeKey.equals(getKey()) || typeKey.equals(superClassKey)) {
            return true;
        }
        DexClass search = search(superClassKey);
        if (search != null && search.isInstance(typeKey) && search.isInstance(typeKey)) {
            return true;
        }
        TypeListKey interfacesKey = getInterfacesKey();
        if (interfacesKey.contains(typeKey)) {
            return true;
        }
        if (search == null && ReflectionUtil.isInstanceReflection(superClassKey, typeKey)) {
            return true;
        }
        Iterator<T> it = interfacesKey.iterator();
        while (it.hasNext()) {
            TypeKey typeKey2 = (TypeKey) it.next();
            DexClass search2 = search(typeKey2);
            if (search2 != null) {
                if (search2.isInstance(typeKey)) {
                    return true;
                }
            } else if (ReflectionUtil.isInstanceReflection(typeKey2, typeKey)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.program.ClassProgram
    @Deprecated
    public Iterator<? extends FieldProgram> getDeclaredFields() {
        return declaredFields();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<DexField> declaredFields() {
        return CombiningIterator.two(getStaticFields(), getInstanceFields());
    }

    public DexField getOrCreateStaticField(FieldKey fieldKey) {
        return initializeField(getOrCreateStatic(fieldKey));
    }

    public FieldDef getOrCreateStatic(FieldKey fieldKey) {
        return getOrCreateClassData().getOrCreateStatic(fieldKey);
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<DexField> getStaticFields() {
        return ComputeIterator.m186of(getId().getStaticFields(), new DexClass$$ExternalSyntheticLambda1(this));
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<DexField> getInstanceFields() {
        return ComputeIterator.m186of(getId().getInstanceFields(), new DexClass$$ExternalSyntheticLambda1(this));
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getStaticFieldsCount() {
        return getId().getStaticFieldsCount();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getInstanceFieldsCount() {
        return getId().getInstanceFieldsCount();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasStaticFields() {
        return getId().hasStaticFields();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasInstanceFields() {
        return getId().hasInstanceFields();
    }

    public DexField getOrCreateInstanceField(FieldKey fieldKey) {
        return initializeField(getOrCreateInstance(fieldKey));
    }

    public FieldDef getOrCreateInstance(FieldKey fieldKey) {
        return getOrCreateClassData().getOrCreateInstance(fieldKey);
    }

    public Iterator<DexMethod> getDeclaredMethods(Predicate<DexMethod> predicate) {
        Iterator<DexMethod> declaredMethods = declaredMethods();
        return predicate == null ? declaredMethods : FilterIterator.m191of(declaredMethods, predicate);
    }

    @Override // com.reandroid.dex.program.ClassProgram
    @Deprecated
    public Iterator<DexMethod> getDeclaredMethods() {
        return declaredMethods();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<DexMethod> declaredMethods() {
        return CombiningIterator.two(getDirectMethods(), getVirtualMethods());
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<DexMethod> getDirectMethods() {
        return ComputeIterator.m186of(getId().getDirectMethods(), new DexClass$$ExternalSyntheticLambda0(this));
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public Iterator<DexMethod> getVirtualMethods() {
        return ComputeIterator.m186of(getId().getVirtualMethods(), new DexClass$$ExternalSyntheticLambda0(this));
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getDirectMethodsCount() {
        return getId().getDirectMethodsCount();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public int getVirtualMethodsCount() {
        return getId().getVirtualMethodsCount();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasDirectMethods() {
        return getId().hasDirectMethods();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public boolean hasVirtualMethods() {
        return getId().hasVirtualMethods();
    }

    public DexMethod getOrCreateDirectMethod(MethodKey methodKey) {
        return initializeMethod(getOrCreateClassData().getOrCreateDirect(methodKey));
    }

    public DexMethod getOrCreateVirtualMethod(MethodKey methodKey) {
        return initializeMethod(getOrCreateClassData().getOrCreateVirtual(methodKey));
    }

    public DexMethod getOrCreateStaticMethod(MethodKey methodKey) {
        DexMethod orCreateDirectMethod = getOrCreateDirectMethod(methodKey);
        orCreateDirectMethod.addAccessFlag(AccessFlag.STATIC);
        return orCreateDirectMethod;
    }

    DexField initializeField(FieldDef fieldDef) {
        return new DexField(this, fieldDef);
    }

    DexMethod initializeMethod(MethodDef methodDef) {
        return new DexMethod(this, methodDef);
    }

    public Iterator<DexInstruction> getDexInstructions() {
        return getDexInstructions(null);
    }

    public Iterator<DexInstruction> getDexInstructions(Predicate<DexMethod> predicate) {
        return new IterableIterator<DexMethod, DexInstruction>(getDeclaredMethods(predicate)) { // from class: com.reandroid.dex.model.DexClass.3
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexInstruction> iterator(DexMethod dexMethod) {
                return dexMethod.getInstructions();
            }
        };
    }

    public void decode(SmaliWriter smaliWriter, File file) throws IOException {
        File file2 = new File(file, toFilePath());
        File parentFile = file2.getParentFile();
        if (parentFile != null && !parentFile.exists() && !parentFile.mkdirs()) {
            throw new IOException("Failed to create dir: " + parentFile);
        }
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        smaliWriter.setWriter(new OutputStreamWriter(fileOutputStream));
        append(smaliWriter);
        smaliWriter.close();
        fileOutputStream.close();
    }

    private String toFilePath() {
        String typeName = getDefining().getTypeName();
        return typeName.substring(1, typeName.length() - 1).replace('/', File.separatorChar) + ".smali";
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public DexLayout getDexLayout() {
        return this.dexLayout;
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public ClassId getId() {
        return this.classId;
    }

    @Override // com.reandroid.dex.model.DexDeclaration, com.reandroid.dex.model.AnnotatedDex, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public TypeKey getKey() {
        return getId().getKey();
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public ClassId getDefinition() {
        return getId();
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public TypeKey getSuperClassKey() {
        return getId().getSuperClassKey();
    }

    public void setSuperClass(TypeKey typeKey) {
        getId().setSuperClass(typeKey);
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public String getSourceFileName() {
        return getId().getSourceFileName();
    }

    public void setSourceFile(String str) {
        getId().setSourceFile(str);
    }

    public Iterator<DexClass> getInterfaceClasses() {
        return ComputeIterator.m186of(getInterfacesKey().iterator(), new Function() { // from class: com.reandroid.dex.model.DexClass$$ExternalSyntheticLambda6
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexClass.this.search((TypeKey) obj);
            }
        });
    }

    DexClass search(TypeKey typeKey) {
        return getClassRepository().getDexClass(typeKey);
    }

    public boolean containsInterface(TypeKey typeKey) {
        return getInterfacesKey().contains(typeKey);
    }

    @Override // com.reandroid.dex.program.ClassProgram
    public TypeListKey getInterfacesKey() {
        return getId().getInterfacesKey();
    }

    public void addInterface(TypeKey typeKey) {
        getId().setInterfaces(getInterfacesKey().remove(typeKey).add(typeKey));
    }

    public void removeInterface(TypeKey typeKey) {
        getId().setInterfaces(getInterfacesKey().remove(typeKey));
    }

    public void clearInterfaces() {
        getId().setInterfaces(TypeListKey.empty());
    }

    public void clearDebug() {
        Iterator<DexMethod> declaredMethods = declaredMethods();
        while (declaredMethods.hasNext()) {
            declaredMethods.next().clearDebug();
        }
    }

    public void fixDalvikInnerClassName() {
        String simpleInnerName;
        DalvikInnerClass m116of = DalvikInnerClass.m116of(this);
        if (m116of == null || !m116of.hasName() || (simpleInnerName = getKey().getSimpleInnerName()) == null) {
            return;
        }
        m116of.setName(simpleInnerName);
    }

    public Set<Key> fixAccessibility() {
        DexClassRepository classRepository = getClassRepository();
        HashSet hashSet = new HashSet();
        Iterator<Key> usedKeys = getId().usedKeys();
        while (usedKeys.hasNext()) {
            Key next = usedKeys.next();
            if (!hashSet.contains(next) && fixAccessibility(classRepository.getDexDeclaration(next))) {
                hashSet.add(next);
            }
        }
        fixMethodAccessibility(hashSet);
        return hashSet;
    }

    private void fixMethodAccessibility(Set<Key> set) {
        Iterator<DexMethod> declaredMethods = declaredMethods();
        while (declaredMethods.hasNext()) {
            DexMethod next = declaredMethods.next();
            if (!next.isPrivate()) {
                Iterator<DexMethod> methods = getMethods(next.getKey(), true);
                while (methods.hasNext()) {
                    DexMethod next2 = methods.next();
                    if (fixAccessibility(next2)) {
                        set.add(next2.getKey());
                    }
                }
                Iterator<DexMethod> extending = getExtending(next.getKey());
                while (methods.hasNext()) {
                    DexMethod next3 = extending.next();
                    MethodKey key = next3.getKey();
                    if (!set.contains(key) && fixAccessibility(next3)) {
                        set.add(key);
                    }
                }
            }
        }
    }

    private boolean fixAccessibility(DexDeclaration dexDeclaration) {
        if (dexDeclaration == null || dexDeclaration.isPrivate() || dexDeclaration.hasAccessFlag(AccessFlag.CONSTRUCTOR, AccessFlag.STATIC) || dexDeclaration.isAccessibleTo(this)) {
            return false;
        }
        dexDeclaration.addAccessFlag(AccessFlag.PUBLIC);
        return true;
    }

    public TypeKey getDalvikEnclosingClass() {
        TypeKey dalvikEnclosing = getId().getDalvikEnclosing();
        if (dalvikEnclosing != null) {
            return dalvikEnclosing.getDeclaring();
        }
        return null;
    }

    public String getDalvikInnerClassName() {
        DalvikInnerClass m116of = DalvikInnerClass.m116of(this);
        if (m116of != null) {
            return m116of.getName();
        }
        return null;
    }

    public void updateDalvikInnerClassName(String str) {
        DalvikInnerClass m116of = DalvikInnerClass.m116of(this);
        if (m116of != null) {
            m116of.setName(str);
        }
    }

    public void createDalvikInnerClassName(String str) {
        DalvikInnerClass.getOrCreate(this).setName(str);
    }

    ClassData getOrCreateClassData() {
        return getId().getOrCreateClassData();
    }

    ClassData getClassData() {
        return getId().getClassData();
    }

    @Override // com.reandroid.dex.model.Dex
    public void removeSelf() {
        getDefinition().removeSelf();
    }

    public void edit() {
        getId().edit();
    }

    @Override // java.lang.Comparable
    public int compareTo(DexClass dexClass) {
        return getKey().compareTo(dexClass.getKey());
    }

    @Override // com.reandroid.dex.model.Dex, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getId().append(smaliWriter);
    }

    public DexMethod parseMethod(SmaliReader smaliReader) throws IOException {
        DexMethod orCreateVirtualMethod;
        SmaliMethod smaliMethod = new SmaliMethod();
        smaliMethod.setDefining(getKey());
        smaliMethod.parse(smaliReader);
        MethodKey key = smaliMethod.getKey();
        if (smaliMethod.isDirect()) {
            orCreateVirtualMethod = getOrCreateDirectMethod(key);
        } else {
            orCreateVirtualMethod = getOrCreateVirtualMethod(key);
        }
        orCreateVirtualMethod.getDefinition().fromSmali(smaliMethod);
        return orCreateVirtualMethod;
    }

    public DexField parseField(SmaliReader smaliReader) throws IOException {
        DexField orCreateStaticField;
        SmaliField smaliField = new SmaliField();
        smaliField.setDefining(getKey());
        smaliField.parse(smaliReader);
        FieldKey key = smaliField.getKey();
        if (smaliField.isInstance()) {
            orCreateStaticField = getOrCreateInstanceField(key);
        } else {
            orCreateStaticField = getOrCreateStaticField(key);
        }
        orCreateStaticField.getDefinition().fromSmali(smaliField);
        return orCreateStaticField;
    }

    public DexField parseInterfaces(SmaliReader smaliReader) throws IOException {
        DexField orCreateStaticField;
        SmaliField smaliField = new SmaliField();
        smaliField.setDefining(getKey());
        smaliField.parse(smaliReader);
        FieldKey key = smaliField.getKey();
        if (smaliField.isInstance()) {
            orCreateStaticField = getOrCreateInstanceField(key);
        } else {
            orCreateStaticField = getOrCreateStaticField(key);
        }
        orCreateStaticField.getDefinition().fromSmali(smaliField);
        return orCreateStaticField;
    }

    public void writeSmali(SmaliWriter smaliWriter, File file) throws IOException {
        smaliWriter.setWriter(file);
        append(smaliWriter);
        smaliWriter.close();
    }

    public String toSmali() throws IOException {
        return SmaliWriter.toString(this);
    }

    public String toSmali(SmaliWriter smaliWriter) throws IOException {
        return SmaliWriter.toString(smaliWriter, this);
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public int hashCode() {
        return getKey().hashCode();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        DexClass dexClass = (DexClass) obj;
        if (isInSameFile(dexClass)) {
            return getKey().equals(dexClass.getKey());
        }
        return false;
    }

    @Override // com.reandroid.dex.model.DexDeclaration, com.reandroid.dex.model.Dex
    public String toString() {
        return SmaliWriter.toStringSafe(this);
    }
}
