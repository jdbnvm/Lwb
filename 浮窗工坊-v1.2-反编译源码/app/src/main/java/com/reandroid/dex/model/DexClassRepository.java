package com.reandroid.dex.model;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.common.FullRefresh;
import com.reandroid.dex.common.SectionItem;
import com.reandroid.dex.data.AnnotationItem;
import com.reandroid.dex.data.CodeItem;
import com.reandroid.dex.key.AnnotationGroupKey;
import com.reandroid.dex.key.CallSiteKey;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.MethodHandleKey;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.p012id.ClassId;
import com.reandroid.dex.p012id.MethodId;
import com.reandroid.dex.p012id.SourceFile;
import com.reandroid.dex.sections.Marker;
import com.reandroid.dex.sections.Section;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.SingleIterator;
import com.reandroid.utils.collection.UniqueIterator;
import java.util.Iterator;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public interface DexClassRepository extends FullRefresh, BlockRefresh {
    DexClassRepository getRootRepository();

    Iterator<DexClassModule> modules();

    default int getVersion() {
        Iterator<DexClassModule> modules = modules();
        int i = 0;
        while (modules.hasNext()) {
            int version = modules.next().getVersion();
            if (version > i) {
                i = version;
            }
        }
        return i;
    }

    default void setVersion(int i) {
        Iterator<DexClassModule> modules = modules();
        while (modules.hasNext()) {
            modules.next().setVersion(i);
        }
    }

    default int getCount(SectionType<?> sectionType) {
        Iterator<DexClassModule> modules = modules();
        int i = 0;
        while (modules.hasNext()) {
            i += modules.next().getCount(sectionType);
        }
        return i;
    }

    default int getDexClassesCount() {
        return getCount(SectionType.CLASS_ID);
    }

    default int shrink() {
        Iterator<DexClassModule> modules = modules();
        int i = 0;
        while (modules.hasNext()) {
            i += modules.next().shrink();
        }
        return i;
    }

    default DexClass getDexClass(TypeKey typeKey) {
        return searchClass(modules(), typeKey);
    }

    default DexClass searchClass(TypeKey typeKey) {
        return searchClass(getRootRepository().modules(), typeKey);
    }

    default DexClass searchClass(Iterator<DexClassModule> it, TypeKey typeKey) {
        while (it.hasNext()) {
            DexClass dexClass = it.next().getDexClass(typeKey);
            if (dexClass != null) {
                return dexClass;
            }
        }
        return null;
    }

    default Iterator<DexClass> getDexClasses(final Predicate<? super TypeKey> predicate) {
        return new IterableIterator<DexClassModule, DexClass>(modules()) { // from class: com.reandroid.dex.model.DexClassRepository.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexClass> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getDexClasses(predicate);
            }
        };
    }

    default Iterator<DexClass> getDexClassesCloned(final Predicate<? super TypeKey> predicate) {
        return new IterableIterator<DexClassModule, DexClass>(modules()) { // from class: com.reandroid.dex.model.DexClassRepository.2
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexClass> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getDexClassesCloned(predicate);
            }
        };
    }

    default Iterator<DexClass> searchExtending(final TypeKey typeKey) {
        UniqueIterator uniqueIterator = new UniqueIterator(new IterableIterator<DexClassModule, DexClass>(getRootRepository().modules()) { // from class: com.reandroid.dex.model.DexClassRepository.3
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexClass> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getExtendingClasses(typeKey);
            }
        });
        uniqueIterator.exclude(getDexClass(typeKey));
        return uniqueIterator;
    }

    default Iterator<DexClass> searchImplementations(final TypeKey typeKey) {
        UniqueIterator uniqueIterator = new UniqueIterator(new IterableIterator<DexClassModule, DexClass>(getRootRepository().modules()) { // from class: com.reandroid.dex.model.DexClassRepository.4
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexClass> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getImplementClasses(typeKey);
            }
        });
        uniqueIterator.exclude(getDexClass(typeKey));
        return uniqueIterator;
    }

    default <T extends SectionItem> Iterator<Section<T>> getSections(final SectionType<T> sectionType) {
        return new IterableIterator<DexClassModule, Section<T>>(modules()) { // from class: com.reandroid.dex.model.DexClassRepository.5
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<Section<T>> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getSections(sectionType);
            }
        };
    }

    default <T extends SectionItem> Iterator<T> getItems(SectionType<T> sectionType) {
        return new IterableIterator<Section<T>, T>(getSections(sectionType)) { // from class: com.reandroid.dex.model.DexClassRepository.6
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<T> iterator(Section<T> section) {
                return section.iterator();
            }
        };
    }

    default <T extends SectionItem> Iterator<T> getClonedItems(SectionType<T> sectionType) {
        return new IterableIterator<Section<T>, T>(getSections(sectionType)) { // from class: com.reandroid.dex.model.DexClassRepository.7
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<T> iterator(Section<T> section) {
                return section.clonedIterator();
            }
        };
    }

    default <T extends SectionItem> Iterator<T> getClonedItemsIf(SectionType<T> sectionType, Predicate<? super T> predicate) {
        return FilterIterator.m191of(getClonedItems(sectionType), predicate);
    }

    default <T extends SectionItem> Iterator<T> getClonedItemsIfKey(SectionType<T> sectionType, final Predicate<? super Key> predicate) {
        if (predicate == null) {
            return getClonedItems(sectionType);
        }
        return getClonedItemsIf(sectionType, new Predicate() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((SectionItem) obj).getKey());
                return test;
            }
        });
    }

    default <T extends SectionItem> Iterator<T> getItems(SectionType<T> sectionType, final Key key) {
        return new IterableIterator<Section<T>, T>(getSections(sectionType)) { // from class: com.reandroid.dex.model.DexClassRepository.8
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<T> iterator(Section<T> section) {
                return section.getAll(key);
            }
        };
    }

    default <T extends SectionItem> Iterator<T> getItemsIf(SectionType<T> sectionType, final Predicate<? super T> predicate) {
        return new IterableIterator<Section<T>, T>(getSections(sectionType)) { // from class: com.reandroid.dex.model.DexClassRepository.9
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<T> iterator(Section<T> section) {
                return section.iterator(predicate);
            }
        };
    }

    default <T extends SectionItem> Iterator<T> getItemsIfKey(SectionType<T> sectionType, final Predicate<? super Key> predicate) {
        if (predicate == null) {
            return getItems(sectionType);
        }
        return getItemsIf(sectionType, new Predicate() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((SectionItem) obj).getKey());
                return test;
            }
        });
    }

    default <T extends SectionItem> T getItem(SectionType<T> sectionType, int i) {
        Iterator<DexClassModule> modules = modules();
        while (modules.hasNext()) {
            T t = (T) modules.next().getItem(sectionType, i);
            if (t != null) {
                return t;
            }
        }
        return null;
    }

    default <T extends SectionItem> T getItem(SectionType<T> sectionType, Key key) {
        Iterator<DexClassModule> modules = modules();
        while (modules.hasNext()) {
            T t = (T) modules.next().getItem(sectionType, key);
            if (t != null) {
                return t;
            }
        }
        return null;
    }

    default boolean contains(SectionType<?> sectionType, Key key) {
        return getItems(sectionType, key).hasNext();
    }

    default boolean contains(Key key) {
        if (key == null) {
            return false;
        }
        if (key instanceof StringKey) {
            return contains(SectionType.STRING_ID, key);
        }
        if (key instanceof TypeKey) {
            return contains(SectionType.TYPE_ID, key);
        }
        if (key instanceof FieldKey) {
            return contains(SectionType.FIELD_ID, key);
        }
        if (key instanceof ProtoKey) {
            return contains(SectionType.PROTO_ID, key);
        }
        if (key instanceof MethodKey) {
            return contains(SectionType.METHOD_ID, key);
        }
        if (key instanceof TypeListKey) {
            return contains(SectionType.TYPE_LIST, key);
        }
        if (key instanceof MethodHandleKey) {
            return contains(SectionType.METHOD_HANDLE, key);
        }
        if (key instanceof CallSiteKey) {
            return contains(SectionType.CALL_SITE_ID, key);
        }
        if (key instanceof AnnotationGroupKey) {
            return contains(SectionType.ANNOTATION_GROUP, key);
        }
        throw new IllegalArgumentException("Unknown key type: " + key.getClass() + ", '" + key + "'");
    }

    default boolean containsClass(TypeKey typeKey) {
        return contains(SectionType.CLASS_ID, typeKey);
    }

    default <T1 extends SectionItem> boolean removeEntries(SectionType<T1> sectionType, Predicate<T1> predicate) {
        Iterator<DexClassModule> modules = modules();
        boolean z = false;
        while (modules.hasNext()) {
            if (modules.next().removeEntries(sectionType, predicate)) {
                z = true;
            }
        }
        return z;
    }

    default <T1 extends SectionItem> boolean removeEntriesWithKey(SectionType<T1> sectionType, Predicate<? super Key> predicate) {
        Iterator<DexClassModule> modules = modules();
        boolean z = false;
        while (modules.hasNext()) {
            if (modules.next().removeEntriesWithKey(sectionType, predicate)) {
                z = true;
            }
        }
        return z;
    }

    default <T1 extends SectionItem> boolean removeEntry(SectionType<T1> sectionType, Key key) {
        Iterator<DexClassModule> modules = modules();
        boolean z = false;
        while (modules.hasNext()) {
            if (modules.next().removeEntry(sectionType, key)) {
                z = true;
            }
        }
        return z;
    }

    default void clearPoolMap() {
        Iterator<DexClassModule> modules = modules();
        while (modules.hasNext()) {
            modules.next().clearPoolMap();
        }
    }

    default boolean sort() {
        Iterator<DexClassModule> modules = modules();
        boolean z = false;
        while (modules.hasNext()) {
            if (modules.next().sort()) {
                z = true;
            }
        }
        return z;
    }

    default Iterator<DexClass> findUserClasses(final Key key) {
        return UniqueIterator.m212of(getDexClasses(), new Predicate() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean uses;
                uses = ((DexClass) obj).uses(Key.this);
                return uses;
            }
        });
    }

    default Iterator<DexClass> getDexClasses() {
        return getDexClasses(null);
    }

    default Iterator<DexClass> getDexClassesCloned() {
        return getDexClassesCloned(null);
    }

    default Iterator<DexClass> getPackageClasses(String str) {
        return getPackageClasses(str, true);
    }

    default Iterator<DexClass> getPackageClasses(final String str, final boolean z) {
        return getDexClasses(new Predicate() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda5
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean isPackage;
                isPackage = ((TypeKey) obj).isPackage(str, z);
                return isPackage;
            }
        });
    }

    default DexMethod getDeclaredMethod(MethodKey methodKey) {
        DexClass dexClass = getDexClass(methodKey.getDeclaring());
        if (dexClass == null) {
            return null;
        }
        DexMethod declaredMethod = dexClass.getDeclaredMethod(methodKey, false);
        return declaredMethod == null ? dexClass.getDeclaredMethod(methodKey, true) : declaredMethod;
    }

    default DexMethod getDeclaredMethod(MethodKey methodKey, boolean z) {
        DexClass dexClass = getDexClass(methodKey.getDeclaring());
        if (dexClass != null) {
            return dexClass.getDeclaredMethod(methodKey, z);
        }
        return null;
    }

    default DexField getDeclaredField(FieldKey fieldKey, boolean z) {
        DexClass dexClass = getDexClass(fieldKey.getDeclaring());
        if (dexClass != null) {
            return dexClass.getDeclaredField(fieldKey, z);
        }
        return null;
    }

    default DexField getDeclaredField(FieldKey fieldKey) {
        DexClass dexClass = getDexClass(fieldKey.getDeclaring());
        if (dexClass != null) {
            return dexClass.getDeclaredField(fieldKey);
        }
        return null;
    }

    default DexDeclaration getDexDeclaration(Key key) {
        if (key instanceof TypeKey) {
            return getDexClass((TypeKey) key);
        }
        if (key instanceof MethodKey) {
            return getDeclaredMethod((MethodKey) key);
        }
        if (key instanceof FieldKey) {
            return getDeclaredField((FieldKey) key);
        }
        return null;
    }

    default Iterator<DexMethod> getDeclaredMethods() {
        return new IterableIterator<DexClass, DexMethod>(getDexClasses()) { // from class: com.reandroid.dex.model.DexClassRepository.10
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexMethod> iterator(DexClass dexClass) {
                return dexClass.declaredMethods();
            }
        };
    }

    default Iterator<DexField> getDeclaredFields() {
        return new IterableIterator<DexClass, DexField>(getDexClasses()) { // from class: com.reandroid.dex.model.DexClassRepository.11
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexField> iterator(DexClass dexClass) {
                return dexClass.declaredFields();
            }
        };
    }

    default Iterator<IntegerReference> visitIntegers() {
        return new DexIntegerVisitor(this);
    }

    default boolean removeClass(TypeKey typeKey) {
        return removeEntry(SectionType.CLASS_ID, typeKey);
    }

    default boolean removeClasses(Predicate<? super DexClass> predicate) {
        Iterator<DexClassModule> modules = modules();
        boolean z = false;
        while (modules.hasNext()) {
            if (modules.next().removeClasses(predicate)) {
                z = true;
            }
        }
        return z;
    }

    default boolean removeClassesWithKeys(Predicate<? super TypeKey> predicate) {
        return removeEntriesWithKey(SectionType.CLASS_ID, (Predicate) ObjectsUtil.cast(predicate));
    }

    default boolean removeAnnotations(final TypeKey typeKey) {
        return removeEntries(SectionType.ANNOTATION_ITEM, new Predicate() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda7
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = TypeKey.this.equals(((AnnotationItem) obj).getType());
                return equals;
            }
        });
    }

    default void clearDebug() {
        Iterator sections = getSections(SectionType.DEBUG_INFO);
        while (sections.hasNext()) {
            ((Section) sections.next()).removeSelf();
        }
    }

    default Iterator<? extends KeyReference> getExternalReferences() {
        return EmptyIterator.m187of();
    }

    default Iterator<FieldKey> findEquivalentFields(FieldKey fieldKey) {
        DexClass dexClass = getDexClass(fieldKey.getDeclaring());
        if (dexClass == null) {
            return EmptyIterator.m187of();
        }
        DexField field = dexClass.getField(fieldKey);
        if (field == null) {
            return EmptyIterator.m187of();
        }
        DexClass dexClass2 = field.getDexClass();
        final FieldKey key = field.getKey();
        return CombiningIterator.two(SingleIterator.m208of(key), ComputeIterator.m186of(getSuccessorClasses(dexClass2.getKey()), new Function() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda6
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexClassRepository.lambda$findEquivalentFields$5(FieldKey.this, (DexClass) obj);
            }
        }));
    }

    static /* synthetic */ FieldKey lambda$findEquivalentFields$5(FieldKey fieldKey, DexClass dexClass) {
        FieldKey changeDeclaring = fieldKey.changeDeclaring(dexClass.getKey());
        DexField field = dexClass.getField(changeDeclaring);
        if (field == null || !fieldKey.equals(field.getKey())) {
            return null;
        }
        return changeDeclaring;
    }

    default Iterator<DexClass> getSuccessorClasses(final TypeKey typeKey) {
        return new IterableIterator<DexClassModule, DexClass>(modules()) { // from class: com.reandroid.dex.model.DexClassRepository.12
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexClass> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getSuccessorClasses(typeKey);
            }
        };
    }

    default Iterator<MethodKey> findEquivalentMethods(MethodKey methodKey) {
        return findEquivalentMethods(methodKey, true);
    }

    default Iterator<MethodKey> findEquivalentMethods(MethodKey methodKey, boolean z) {
        if (methodKey == null) {
            return EmptyIterator.m187of();
        }
        DexClass dexClass = getDexClass(methodKey.getDeclaring());
        if (dexClass == null) {
            return EmptyIterator.m187of();
        }
        IterableIterator<DexMethod, MethodKey> iterableIterator = new IterableIterator<DexMethod, MethodKey>(dexClass.getMethods(methodKey)) { // from class: com.reandroid.dex.model.DexClassRepository.13
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<MethodKey> iterator(DexMethod dexMethod) {
                DexMethod declared = dexMethod.getDeclared();
                return CombiningIterator.singleOne(declared.getKey(), declared.getOverridingKeys());
            }
        };
        return z ? UniqueIterator.m211of(new IterableIterator<MethodKey, MethodKey>(iterableIterator) { // from class: com.reandroid.dex.model.DexClassRepository.14
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<MethodKey> iterator(MethodKey methodKey2) {
                return DexClassRepository.this.findEquivalentMethods(methodKey2, false);
            }
        }) : iterableIterator;
    }

    default Iterator<DexMethod> getMethods(MethodKey methodKey) {
        return ComputeIterator.m186of(findEquivalentMethods(methodKey), new Function() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda1
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexClassRepository.this.getDeclaredMethod((MethodKey) obj);
            }
        });
    }

    default Iterator<MethodId> getMethodIds(MethodKey methodKey) {
        return new IterableIterator<MethodKey, MethodId>(findEquivalentMethods(methodKey)) { // from class: com.reandroid.dex.model.DexClassRepository.15
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<MethodId> iterator(MethodKey methodKey2) {
                return DexClassRepository.this.getItems(SectionType.METHOD_ID, methodKey2);
            }
        };
    }

    default Iterator<Marker> getMarkers() {
        return new IterableIterator<DexClassModule, Marker>(modules()) { // from class: com.reandroid.dex.model.DexClassRepository.16
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<Marker> iterator(DexClassModule dexClassModule) {
                return dexClassModule.getMarkers();
            }
        };
    }

    default void clearMarkers() {
        Iterator<Marker> markers = getMarkers();
        while (markers.hasNext()) {
            markers.next().removeSelf();
        }
    }

    default void setClassSourceFileAll() {
        setClassSourceFileAll(SourceFile.SourceFile);
    }

    default void setClassSourceFileAll(String str) {
        Iterator items = getItems(SectionType.CLASS_ID);
        while (items.hasNext()) {
            ((ClassId) items.next()).setSourceFile(str);
        }
    }

    default void edit() {
        CollectionUtil.walk(FilterIterator.m191of(getItems(SectionType.CODE), new Predicate() { // from class: com.reandroid.dex.model.DexClassRepository$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ((CodeItem) obj).flattenTryItems();
            }
        }));
        Iterator<DexClass> dexClasses = getDexClasses();
        while (dexClasses.hasNext()) {
            dexClasses.next().edit();
        }
    }
}
