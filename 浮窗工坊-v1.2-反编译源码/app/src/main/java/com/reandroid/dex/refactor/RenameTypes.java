package com.reandroid.dex.refactor;

import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.dalvik.DalvikSignature;
import com.reandroid.dex.data.AnnotationItem;
import com.reandroid.dex.key.DalvikSignatureKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyPair;
import com.reandroid.dex.key.KeyReference;
import com.reandroid.dex.key.PackageKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexClass;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.function.Predicate;
import kotlin.text.Typography;

/* loaded from: classes2.dex */
public class RenameTypes extends Rename<TypeKey> {
    public static final int DEFAULT_ARRAY_DEPTH = ObjectsUtil.m171of(3);
    private final List<KeyPair<PackageKey, PackageKey>> packageKeyList = new ArrayCollection();
    private final List<KeyPair<PackageKey, PackageKey>> subPackageKeyList = new ArrayCollection();
    private final Set<String> renamedStrings = new HashSet();
    private final Map<String, String> stringMap = new HashMap();
    private int arrayDepth = DEFAULT_ARRAY_DEPTH;
    private boolean renameSourceClassName = true;
    private boolean skipSourceRenameRootPackageClass = true;
    private boolean fixAccessibility = true;
    private boolean fixInnerSimpleName = true;
    private boolean fixSourceFileName = false;
    private boolean renameInnerClasses = false;
    private boolean mChanged = true;

    public void addPackage(DexClassRepository dexClassRepository, String str, String str2, boolean z) {
        addPackage(dexClassRepository, new KeyPair<>(PackageKey.m142of(str), PackageKey.m142of(str2)), z);
    }

    public void addPackage(DexClassRepository dexClassRepository, PackageKey packageKey, PackageKey packageKey2) {
        addPackage(dexClassRepository, new KeyPair<>(packageKey, packageKey2), true);
    }

    public void addPackage(DexClassRepository dexClassRepository, PackageKey packageKey, PackageKey packageKey2, boolean z) {
        addPackage(dexClassRepository, new KeyPair<>(packageKey, packageKey2), z);
    }

    public void addPackage(DexClassRepository dexClassRepository, KeyPair<PackageKey, PackageKey> keyPair, final boolean z) {
        if (keyPair == null || !keyPair.isValid()) {
            return;
        }
        KeyPair<PackageKey, PackageKey> dualChecking = keyPair.dualChecking();
        if (this.packageKeyList.contains(dualChecking) || this.subPackageKeyList.contains(dualChecking)) {
            return;
        }
        final PackageKey first = dualChecking.getFirst();
        PackageKey second = dualChecking.getSecond();
        Iterator itemsIfKey = dexClassRepository.getItemsIfKey(SectionType.TYPE_ID, new Predicate() { // from class: com.reandroid.dex.refactor.RenameTypes$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean isPackage;
                isPackage = ((TypeKey) ((Key) obj)).isPackage(PackageKey.this, z);
                return isPackage;
            }
        });
        ArrayCollection arrayCollection = new ArrayCollection();
        while (true) {
            if (!itemsIfKey.hasNext()) {
                break;
            }
            TypeKey key = ((TypeId) itemsIfKey.next()).getKey();
            TypeKey renamePackage = key.renamePackage(first, second);
            arrayCollection.add(new KeyPair(key, renamePackage));
            if (dexClassRepository.containsClass(renamePackage)) {
                lockAll(arrayCollection);
                arrayCollection.clear();
                break;
            }
        }
        if (z) {
            this.subPackageKeyList.add(dualChecking);
        } else {
            this.packageKeyList.add(dualChecking);
        }
        addAll(arrayCollection);
    }

    private void validatePackageName(String str) {
        if (StringsUtil.isEmpty(str)) {
            throw new IllegalArgumentException("Empty package name: " + str);
        }
        if (str.charAt(0) != 'L') {
            throw new IllegalArgumentException("Package name should start with 'L': " + str);
        }
        int length = str.length() - 1;
        if (length != 0 && str.charAt(length) != '/') {
            throw new IllegalArgumentException("Non root package name should end with '/': " + str);
        }
    }

    @Override // com.reandroid.dex.refactor.Rename
    public void add(DexClassRepository dexClassRepository, KeyPair<TypeKey, TypeKey> keyPair) {
        if (validateAndAdd(dexClassRepository, keyPair) && this.renameInnerClasses) {
            final TypeKey first = keyPair.getFirst();
            TypeKey second = keyPair.getSecond();
            Iterator itemsIfKey = dexClassRepository.getItemsIfKey(SectionType.TYPE_ID, new Predicate() { // from class: com.reandroid.dex.refactor.RenameTypes$$ExternalSyntheticLambda1
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    boolean isOuterOf;
                    isOuterOf = TypeKey.this.isOuterOf(((Key) obj).getDeclaring());
                    return isOuterOf;
                }
            });
            String replace = second.getTypeName().replace(';', Typography.dollar);
            int length = first.getTypeName().length();
            while (itemsIfKey.hasNext()) {
                TypeKey declaring = ((TypeId) itemsIfKey.next()).getKey().getDeclaring();
                validateAndAdd(dexClassRepository, new KeyPair<>(declaring, TypeKey.create(replace + declaring.getTypeName().substring(length))));
            }
        }
    }

    private boolean validateAndAdd(DexClassRepository dexClassRepository, KeyPair<TypeKey, TypeKey> keyPair) {
        if (keyPair == null || !keyPair.isValid()) {
            return false;
        }
        KeyPair<TypeKey, TypeKey> keyPair2 = get(keyPair.getFirst());
        if (keyPair2 != null && keyPair2.equalsBoth(keyPair)) {
            return true;
        }
        if (dexClassRepository.containsClass(keyPair.getSecond())) {
            lock(keyPair);
            return false;
        }
        add(keyPair);
        return true;
    }

    @Override // com.reandroid.dex.refactor.Rename
    public int apply(DexClassRepository dexClassRepository) {
        if (isEmpty()) {
            return 0;
        }
        this.renamedStrings.clear();
        buildRenameMap();
        if (this.stringMap.isEmpty()) {
            return 0;
        }
        renameStringIds(dexClassRepository);
        int renameAnnotationSignatures = renameAnnotationSignatures(dexClassRepository);
        applyReferences(dexClassRepository.getExternalReferences());
        int size = renameAnnotationSignatures + this.renamedStrings.size();
        if (size != 0) {
            dexClassRepository.clearPoolMap();
        }
        applyFix(dexClassRepository);
        return size;
    }

    @Override // com.reandroid.dex.refactor.Rename
    public KeyPair<?, ?> apply(KeyPair<?, ?> keyPair) {
        return super.apply(keyPair);
    }

    @Override // com.reandroid.dex.refactor.Rename
    public Key replaceKey(Key key, Key key2, Key key3) {
        Key replaceKey = super.replaceKey(key, key2, key3);
        if (!(replaceKey instanceof TypeKey)) {
            return replaceKey;
        }
        TypeKey typeKey = (TypeKey) replaceKey;
        PackageKey packageKey = typeKey.getPackage();
        for (KeyPair<PackageKey, PackageKey> keyPair : this.packageKeyList) {
            if (packageKey.equals(keyPair.getFirst())) {
                return typeKey.setPackage(keyPair.getSecond());
            }
        }
        for (KeyPair<PackageKey, PackageKey> keyPair2 : this.subPackageKeyList) {
            PackageKey first = keyPair2.getFirst();
            if (first.contains(packageKey)) {
                return typeKey.renamePackage(first, keyPair2.getSecond());
            }
        }
        return typeKey;
    }

    private void renameStringIds(DexClassRepository dexClassRepository) {
        Map<String, String> map = this.stringMap;
        if (map.isEmpty()) {
            return;
        }
        Iterator clonedItems = dexClassRepository.getClonedItems(SectionType.STRING_ID);
        while (clonedItems.hasNext()) {
            StringId stringId = (StringId) clonedItems.next();
            String str = map.get(stringId.getString());
            if (str != null) {
                setString(stringId, str);
            }
        }
    }

    private int renameAnnotationSignatures(DexClassRepository dexClassRepository) {
        DalvikSignatureKey dalvikSignatureKey;
        Iterator m186of = ComputeIterator.m186of(dexClassRepository.getItems(SectionType.ANNOTATION_ITEM), new Function() { // from class: com.reandroid.dex.refactor.RenameTypes$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                DalvikSignature m119of;
                m119of = DalvikSignature.m119of(((AnnotationItem) obj).asAnnotated());
                return m119of;
            }
        });
        int i = 0;
        while (m186of.hasNext()) {
            DalvikSignature dalvikSignature = (DalvikSignature) m186of.next();
            DalvikSignatureKey signature = dalvikSignature.getSignature();
            if (signature != null && signature != (dalvikSignatureKey = (DalvikSignatureKey) replaceInKey(signature))) {
                dalvikSignature.setSignature(dalvikSignatureKey);
                i++;
            }
        }
        return i;
    }

    public boolean scanReferences(Iterator<? extends KeyReference> it) {
        while (true) {
            boolean z = false;
            while (it.hasNext()) {
                if (applyReference(it.next()) || z) {
                    z = true;
                }
            }
            return z;
        }
    }

    public boolean applyReferences(Iterator<? extends KeyReference> it) {
        while (true) {
            boolean z = false;
            while (it.hasNext()) {
                if (applyReference(it.next()) || z) {
                    z = true;
                }
            }
            return z;
        }
    }

    public boolean applyReference(KeyReference keyReference) {
        Key referenceReplace;
        if (keyReference == null || (referenceReplace = getReferenceReplace(keyReference.getKey())) == null) {
            return false;
        }
        keyReference.setKey(referenceReplace);
        return true;
    }

    public Key getReferenceReplace(Key key) {
        String str;
        if (key == null) {
            return null;
        }
        TypeKey replace = getReplace(key);
        if (replace != null) {
            return replace;
        }
        Key replaceInKey = replaceInKey(key);
        if (replaceInKey != null && replaceInKey != key) {
            return replaceInKey;
        }
        Map<String, String> map = this.stringMap;
        if (key instanceof TypeKey) {
            TypeKey typeKey = (TypeKey) key;
            String str2 = map.get(typeKey.getSourceName());
            if (str2 != null) {
                return TypeKey.parse(str2);
            }
            String str3 = map.get(typeKey.getTypeName());
            if (str3 != null) {
                return TypeKey.create(str3);
            }
        } else if ((key instanceof StringKey) && (str = map.get(((StringKey) key).getString())) != null) {
            return StringKey.create(str);
        }
        return null;
    }

    private void applyFix(DexClassRepository dexClassRepository) {
        final Set<String> set = this.renamedStrings;
        if (set.isEmpty()) {
            return;
        }
        boolean z = this.fixAccessibility;
        boolean z2 = this.fixInnerSimpleName;
        boolean z3 = this.fixSourceFileName;
        if (z || z2 || z3) {
            Iterator<DexClass> dexClasses = dexClassRepository.getDexClasses(new Predicate() { // from class: com.reandroid.dex.refactor.RenameTypes$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    boolean contains;
                    contains = set.contains(((TypeKey) obj).getTypeName());
                    return contains;
                }
            });
            while (dexClasses.hasNext()) {
                DexClass next = dexClasses.next();
                if (z) {
                    next.fixAccessibility();
                }
                if (z2) {
                    next.fixDalvikInnerClassName();
                }
                if (z3) {
                    TypeKey key = next.getKey();
                    if (isSimpleNameChanged(key)) {
                        next.setSourceFile(DexUtils.toSourceFileName(key.getTypeName()));
                    }
                }
            }
        }
    }

    private boolean isSimpleNameChanged(TypeKey typeKey) {
        if (getFlipped(typeKey) == null) {
            return false;
        }
        return !r0.getFirst().getSimpleName().equals(r0.getSecond().getSimpleName());
    }

    private void setString(StringId stringId, String str) {
        stringId.setString(str);
        this.renamedStrings.add(str);
    }

    public void setArrayDepth(int i) {
        if (i < 0) {
            i = DEFAULT_ARRAY_DEPTH;
        }
        this.arrayDepth = i;
    }

    public void setRenameSourceClassName(boolean z) {
        this.renameSourceClassName = z;
    }

    public void setSkipSourceRenameRootPackageClass(boolean z) {
        this.skipSourceRenameRootPackageClass = z;
    }

    public void setFixAccessibility(boolean z) {
        this.fixAccessibility = z;
    }

    public void setFixInnerSimpleName(boolean z) {
        this.fixInnerSimpleName = z;
    }

    public void setRenameInnerClasses(boolean z) {
        this.renameInnerClasses = z;
    }

    public void setFixSourceFileName(boolean z) {
        this.fixSourceFileName = z;
    }

    private void buildRenameMap() {
        if (this.mChanged) {
            this.mChanged = false;
            List<KeyPair<TypeKey, TypeKey>> list = toList();
            boolean z = this.renameSourceClassName;
            boolean z2 = this.skipSourceRenameRootPackageClass;
            int size = list.size();
            Map<String, String> map = this.stringMap;
            int i = this.arrayDepth + 1;
            for (int i2 = 0; i2 < size; i2++) {
                KeyPair<TypeKey, TypeKey> keyPair = list.get(i2);
                TypeKey first = keyPair.getFirst();
                TypeKey second = keyPair.getSecond();
                map.put(first.getTypeName(), second.getTypeName());
                for (int i3 = 1; i3 < i; i3++) {
                    map.put(first.getArrayType(i3), second.getArrayType(i3));
                }
                if (z) {
                    String typeName = first.getTypeName();
                    if (!z2 || typeName.indexOf(47) > 0) {
                        map.put(first.getSourceName(), second.getSourceName());
                    }
                }
            }
        }
    }

    @Override // com.reandroid.dex.refactor.Rename
    public TypeKey getReplace(Key key) {
        String str;
        if (!(key instanceof TypeKey)) {
            return null;
        }
        TypeKey typeKey = (TypeKey) super.getReplace(key);
        return (typeKey != null || (str = this.stringMap.get(key.toString())) == null) ? typeKey : TypeKey.create(str);
    }

    @Override // com.reandroid.dex.refactor.Rename
    public void close() {
        super.close();
        this.stringMap.clear();
        this.renamedStrings.clear();
        this.mChanged = true;
    }

    @Override // com.reandroid.dex.refactor.Rename
    protected void onChanged() {
        super.onChanged();
        this.mChanged = true;
    }

    @Override // com.reandroid.dex.refactor.Rename
    public List<KeyPair<TypeKey, TypeKey>> toList() {
        return super.toList(CompareUtil.getInverseComparator());
    }

    @Override // com.reandroid.dex.refactor.Rename
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.CLASS;
    }
}
