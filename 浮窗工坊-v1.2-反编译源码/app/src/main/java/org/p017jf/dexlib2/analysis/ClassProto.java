package org.p017jf.dexlib2.analysis;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.PriorityQueue;
import java.util.Set;
import java.util.function.Predicate;
import java.util.function.Supplier;
import org.p017jf.dexlib2.AccessFlags;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.analysis.util.TypeProtoUtils;
import org.p017jf.dexlib2.base.reference.BaseMethodReference;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.iface.Field;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodImplementation;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.util.AlignmentUtils;
import org.p017jf.dexlib2.util.MethodUtil;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.SparseArray;
import org.p017jf.util.StringUtils;
import org.p017jf.util.base.Suppliers;
import org.p017jf.util.collection.EmptySet;
import org.p017jf.util.collection.Iterables;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class ClassProto implements TypeProto {
    private static final byte OTHER = 2;
    private static final byte REFERENCE = 0;
    private static final byte WIDE = 1;
    protected final ClassPath classPath;
    protected final String type;
    protected boolean vtableFullyResolved = true;
    protected boolean interfacesFullyResolved = true;
    protected Set<String> unresolvedInterfaces = null;
    private final Supplier<ClassDef> classDefSupplier = Suppliers.memoize(new Supplier<ClassDef>() { // from class: org.jf.dexlib2.analysis.ClassProto.1
        @Override // java.util.function.Supplier
        public ClassDef get() {
            return ClassProto.this.classPath.getClassDef(ClassProto.this.type);
        }
    });
    private final Supplier<LinkedHashMap<String, ClassDef>> preDefaultMethodInterfaceSupplier = Suppliers.memoize(new Supplier<LinkedHashMap<String, ClassDef>>() { // from class: org.jf.dexlib2.analysis.ClassProto.2
        @Override // java.util.function.Supplier
        public LinkedHashMap<String, ClassDef> get() {
            HashSet hashSet = new HashSet(0);
            LinkedHashMap<String, ClassDef> linkedHashMap = new LinkedHashMap<>();
            try {
                for (String str : ClassProto.this.getClassDef().getInterfaces()) {
                    if (!linkedHashMap.containsKey(str)) {
                        try {
                            linkedHashMap.put(str, ClassProto.this.classPath.getClassDef(str));
                        } catch (UnresolvedClassException unused) {
                            linkedHashMap.put(str, null);
                            hashSet.add(str);
                            ClassProto.this.interfacesFullyResolved = false;
                        }
                        ClassProto classProto = (ClassProto) ClassProto.this.classPath.getClass(str);
                        for (String str2 : classProto.getInterfaces().keySet()) {
                            if (!linkedHashMap.containsKey(str2)) {
                                linkedHashMap.put(str2, classProto.getInterfaces().get(str2));
                            }
                        }
                        if (!classProto.interfacesFullyResolved) {
                            hashSet.addAll(classProto.getUnresolvedInterfaces());
                            ClassProto.this.interfacesFullyResolved = false;
                        }
                    }
                }
            } catch (UnresolvedClassException unused2) {
                linkedHashMap.put(ClassProto.this.type, null);
                hashSet.add(ClassProto.this.type);
                ClassProto.this.interfacesFullyResolved = false;
            }
            if (ClassProto.this.isInterface() && !linkedHashMap.containsKey(ClassProto.this.getType())) {
                linkedHashMap.put(ClassProto.this.getType(), null);
            }
            String superclass = ClassProto.this.getSuperclass();
            if (superclass != null) {
                try {
                    ClassProto classProto2 = (ClassProto) ClassProto.this.classPath.getClass(superclass);
                    for (String str3 : classProto2.getInterfaces().keySet()) {
                        if (!linkedHashMap.containsKey(str3)) {
                            linkedHashMap.put(str3, null);
                        }
                    }
                    if (!classProto2.interfacesFullyResolved) {
                        hashSet.addAll(classProto2.getUnresolvedInterfaces());
                        ClassProto.this.interfacesFullyResolved = false;
                    }
                } catch (UnresolvedClassException unused3) {
                    hashSet.add(superclass);
                    ClassProto.this.interfacesFullyResolved = false;
                }
            }
            if (hashSet.size() > 0) {
                ClassProto.this.unresolvedInterfaces = hashSet;
            }
            return linkedHashMap;
        }
    });
    private final Supplier<LinkedHashMap<String, ClassDef>> postDefaultMethodInterfaceSupplier = Suppliers.memoize(new Supplier<LinkedHashMap<String, ClassDef>>() { // from class: org.jf.dexlib2.analysis.ClassProto.3
        @Override // java.util.function.Supplier
        public LinkedHashMap<String, ClassDef> get() {
            HashSet hashSet = new HashSet(0);
            LinkedHashMap<String, ClassDef> linkedHashMap = new LinkedHashMap<>();
            String superclass = ClassProto.this.getSuperclass();
            if (superclass != null) {
                ClassProto classProto = (ClassProto) ClassProto.this.classPath.getClass(superclass);
                Iterator<String> it = classProto.getInterfaces().keySet().iterator();
                while (it.hasNext()) {
                    linkedHashMap.put(it.next(), null);
                }
                if (!classProto.interfacesFullyResolved) {
                    hashSet.addAll(classProto.getUnresolvedInterfaces());
                    ClassProto.this.interfacesFullyResolved = false;
                }
            }
            try {
                for (String str : ClassProto.this.getClassDef().getInterfaces()) {
                    if (!linkedHashMap.containsKey(str)) {
                        ClassProto classProto2 = (ClassProto) ClassProto.this.classPath.getClass(str);
                        try {
                            for (Map.Entry<String, ClassDef> entry : classProto2.getInterfaces().entrySet()) {
                                if (!linkedHashMap.containsKey(entry.getKey())) {
                                    linkedHashMap.put(entry.getKey(), entry.getValue());
                                }
                            }
                        } catch (UnresolvedClassException unused) {
                            linkedHashMap.put(str, null);
                            hashSet.add(str);
                            ClassProto.this.interfacesFullyResolved = false;
                        }
                        if (!classProto2.interfacesFullyResolved) {
                            hashSet.addAll(classProto2.getUnresolvedInterfaces());
                            ClassProto.this.interfacesFullyResolved = false;
                        }
                        try {
                            linkedHashMap.put(str, ClassProto.this.classPath.getClassDef(str));
                        } catch (UnresolvedClassException unused2) {
                            linkedHashMap.put(str, null);
                            hashSet.add(str);
                            ClassProto.this.interfacesFullyResolved = false;
                        }
                    }
                }
            } catch (UnresolvedClassException unused3) {
                linkedHashMap.put(ClassProto.this.type, null);
                hashSet.add(ClassProto.this.type);
                ClassProto.this.interfacesFullyResolved = false;
            }
            if (hashSet.size() > 0) {
                ClassProto.this.unresolvedInterfaces = hashSet;
            }
            return linkedHashMap;
        }
    });
    private final Supplier<SparseArray<FieldReference>> dalvikInstanceFieldsSupplier = Suppliers.memoize(new Supplier<SparseArray<FieldReference>>() { // from class: org.jf.dexlib2.analysis.ClassProto.4
        static final /* synthetic */ boolean $assertionsDisabled = false;

        @Override // java.util.function.Supplier
        public SparseArray<FieldReference> get() {
            ClassProto classProto;
            int i;
            SparseArray<FieldReference> sparseArray;
            ArrayList<Field> sortedInstanceFields = getSortedInstanceFields(ClassProto.this.getClassDef());
            int size = sortedInstanceFields.size();
            byte[] bArr = new byte[sortedInstanceFields.size()];
            for (int i2 = 0; i2 < size; i2++) {
                bArr[i2] = ClassProto.getFieldType(sortedInstanceFields.get(i2));
            }
            int size2 = sortedInstanceFields.size() - 1;
            int i3 = 0;
            while (i3 < size) {
                if (bArr[i3] != 0) {
                    while (true) {
                        if (size2 <= i3) {
                            break;
                        }
                        if (bArr[size2] == 0) {
                            swap(bArr, sortedInstanceFields, i3, size2);
                            size2--;
                            break;
                        }
                        size2--;
                    }
                }
                if (bArr[i3] != 0) {
                    break;
                }
                i3++;
            }
            String superclass = ClassProto.this.getSuperclass();
            int i4 = 8;
            if (superclass != null) {
                classProto = (ClassProto) ClassProto.this.classPath.getClass(superclass);
                i = classProto.getNextFieldOffset();
            } else {
                classProto = null;
                i = 8;
            }
            int i5 = i % 8 == 0 ? 0 : 1;
            if (i3 < size && i3 % 2 != i5) {
                if (bArr[i3] == 1) {
                    int i6 = size - 1;
                    while (true) {
                        if (i6 <= i3) {
                            break;
                        }
                        if (bArr[i6] == 2) {
                            swap(bArr, sortedInstanceFields, i3, i6);
                            i3++;
                            break;
                        }
                        i6--;
                    }
                } else {
                    i3++;
                }
            }
            int i7 = size - 1;
            while (i3 < size) {
                if (bArr[i3] != 1) {
                    while (true) {
                        if (i7 <= i3) {
                            break;
                        }
                        if (bArr[i7] == 1) {
                            swap(bArr, sortedInstanceFields, i3, i7);
                            i7--;
                            break;
                        }
                        i7--;
                    }
                }
                if (bArr[i3] != 1) {
                    break;
                }
                i3++;
            }
            if (classProto != null) {
                sparseArray = classProto.getInstanceFields();
            } else {
                sparseArray = new SparseArray<>();
            }
            int size3 = sparseArray.size();
            SparseArray<FieldReference> sparseArray2 = new SparseArray<>(size3 + size);
            if (classProto != null && size3 > 0) {
                for (int i8 = 0; i8 < size3; i8++) {
                    sparseArray2.append(sparseArray.keyAt(i8), sparseArray.valueAt(i8));
                }
                int i9 = size3 - 1;
                int keyAt = sparseArray2.keyAt(i9);
                char charAt = sparseArray.valueAt(i9).getType().charAt(0);
                i4 = (charAt == 'J' || charAt == 'D') ? keyAt + 8 : keyAt + 4;
            }
            boolean z = false;
            for (int i10 = 0; i10 < size; i10++) {
                Field field = sortedInstanceFields.get(i10);
                if (bArr[i10] == 1 && !z) {
                    if (i4 % 8 != 0) {
                        i4 += 4;
                    }
                    z = true;
                }
                sparseArray2.append(i4, field);
                i4 = bArr[i10] == 1 ? i4 + 8 : i4 + 4;
            }
            return sparseArray2;
        }

        private ArrayList<Field> getSortedInstanceFields(ClassDef classDef) {
            ArrayList<Field> newArrayList = ListUtil.newArrayList(classDef.getInstanceFields());
            Collections.sort(newArrayList);
            return newArrayList;
        }

        private void swap(byte[] bArr, List<Field> list, int i, int i2) {
            byte b = bArr[i];
            bArr[i] = bArr[i2];
            bArr[i2] = b;
            list.set(i2, list.set(i, list.get(i2)));
        }
    });
    private final Supplier<SparseArray<FieldReference>> artInstanceFieldsSupplier = Suppliers.memoize(new Supplier<SparseArray<FieldReference>>() { // from class: org.jf.dexlib2.analysis.ClassProto.5
        @Override // java.util.function.Supplier
        public SparseArray<FieldReference> get() {
            PriorityQueue<FieldGap> priorityQueue = new PriorityQueue<>();
            SparseArray<FieldReference> sparseArray = new SparseArray<>();
            ArrayList<Field> sortedInstanceFields = getSortedInstanceFields(ClassProto.this.getClassDef());
            String superclass = ClassProto.this.getSuperclass();
            int i = 0;
            if (superclass != null) {
                SparseArray<FieldReference> instanceFields = ((ClassProto) ClassProto.this.classPath.getClass(superclass)).getInstanceFields();
                FieldReference fieldReference = null;
                int i2 = 0;
                for (int i3 = 0; i3 < instanceFields.size(); i3++) {
                    i2 = instanceFields.keyAt(i3);
                    fieldReference = instanceFields.valueAt(i3);
                    sparseArray.put(i2, fieldReference);
                }
                if (fieldReference != null) {
                    i = i2 + getFieldSize(fieldReference);
                }
            }
            Iterator<Field> it = sortedInstanceFields.iterator();
            while (it.hasNext()) {
                Field next = it.next();
                int fieldSize = getFieldSize(next);
                if (!AlignmentUtils.isAligned(i, fieldSize)) {
                    int alignOffset = AlignmentUtils.alignOffset(i, fieldSize);
                    addFieldGap(i, alignOffset, priorityQueue);
                    i = alignOffset;
                }
                FieldGap peek = priorityQueue.peek();
                if (peek != null && peek.size >= fieldSize) {
                    priorityQueue.poll();
                    sparseArray.put(peek.offset, next);
                    if (peek.size > fieldSize) {
                        addFieldGap(peek.offset + fieldSize, peek.offset + peek.size, priorityQueue);
                    }
                } else {
                    sparseArray.append(i, next);
                    i += fieldSize;
                }
            }
            return sparseArray;
        }

        private void addFieldGap(int i, int i2, PriorityQueue<FieldGap> priorityQueue) {
            while (i < i2) {
                int i3 = i2 - i;
                if (i3 >= 4 && i % 4 == 0) {
                    priorityQueue.add(FieldGap.newFieldGap(i, 4, ClassProto.this.classPath.oatVersion));
                    i += 4;
                } else if (i3 >= 2 && i % 2 == 0) {
                    priorityQueue.add(FieldGap.newFieldGap(i, 2, ClassProto.this.classPath.oatVersion));
                    i += 2;
                } else {
                    priorityQueue.add(FieldGap.newFieldGap(i, 1, ClassProto.this.classPath.oatVersion));
                    i++;
                }
            }
        }

        private ArrayList<Field> getSortedInstanceFields(ClassDef classDef) {
            ArrayList<Field> newArrayList = ListUtil.newArrayList(classDef.getInstanceFields());
            Collections.sort(newArrayList, new Comparator<Field>() { // from class: org.jf.dexlib2.analysis.ClassProto.5.1
                @Override // java.util.Comparator
                public int compare(Field field, Field field2) {
                    int compare = Integer.compare(getFieldSortOrder(field), getFieldSortOrder(field2));
                    if (compare != 0) {
                        return compare;
                    }
                    int compareTo = field.getName().compareTo(field2.getName());
                    return compareTo != 0 ? compareTo : field.getType().compareTo(field2.getType());
                }
            });
            return newArrayList;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getFieldSortOrder(FieldReference fieldReference) {
            char charAt = fieldReference.getType().charAt(0);
            if (charAt == 'F') {
                return 4;
            }
            if (charAt != 'L') {
                if (charAt == 'S') {
                    return 6;
                }
                if (charAt == 'I') {
                    return 3;
                }
                if (charAt == 'J') {
                    return 1;
                }
                if (charAt == 'Z') {
                    return 7;
                }
                if (charAt != '[') {
                    switch (charAt) {
                        case 'B':
                            return 8;
                        case 'C':
                            return 5;
                        case 'D':
                            return 2;
                        default:
                            throw new ExceptionWithContext("Invalid field type: %s", fieldReference.getType());
                    }
                }
            }
            return 0;
        }

        private int getFieldSize(FieldReference fieldReference) {
            return ClassProto.getTypeSize(fieldReference.getType().charAt(0));
        }
    });
    private final Supplier<List<Method>> preDefaultMethodVtableSupplier = Suppliers.memoize(new Supplier<List<Method>>() { // from class: org.jf.dexlib2.analysis.ClassProto.6
        @Override // java.util.function.Supplier
        public List<Method> get() {
            ArrayList newArrayList = ListUtil.newArrayList();
            try {
                String superclass = ClassProto.this.getSuperclass();
                if (superclass != null) {
                    ClassProto classProto = (ClassProto) ClassProto.this.classPath.getClass(superclass);
                    newArrayList.addAll(classProto.getVtable());
                    if (!classProto.vtableFullyResolved) {
                        ClassProto.this.vtableFullyResolved = false;
                        return newArrayList;
                    }
                }
                if (!ClassProto.this.isInterface()) {
                    ClassProto classProto2 = ClassProto.this;
                    classProto2.addToVtable(classProto2.getClassDef().getVirtualMethods(), newArrayList, true, true);
                    for (ClassDef classDef : ClassProto.this.getDirectInterfaces()) {
                        ArrayList newArrayList2 = ListUtil.newArrayList();
                        Iterator<? extends Method> it = classDef.getVirtualMethods().iterator();
                        while (it.hasNext()) {
                            newArrayList2.add(new ReparentedMethod(it.next(), ClassProto.this.type));
                        }
                        ClassProto.this.addToVtable(newArrayList2, newArrayList, false, true);
                    }
                }
                return newArrayList;
            } catch (UnresolvedClassException unused) {
                newArrayList.addAll(((ClassProto) ClassProto.this.classPath.getClass("Ljava/lang/Object;")).getVtable());
                ClassProto.this.vtableFullyResolved = false;
                return newArrayList;
            }
        }
    });
    private final Supplier<List<Method>> buggyPostDefaultMethodVtableSupplier = Suppliers.memoize(new Supplier<List<Method>>() { // from class: org.jf.dexlib2.analysis.ClassProto.7
        @Override // java.util.function.Supplier
        public List<Method> get() {
            ArrayList arrayList;
            ArrayList newArrayList = ListUtil.newArrayList();
            int i = 0;
            try {
                String superclass = ClassProto.this.getSuperclass();
                if (superclass != null) {
                    ClassProto classProto = (ClassProto) ClassProto.this.classPath.getClass(superclass);
                    newArrayList.addAll(classProto.getVtable());
                    if (!classProto.vtableFullyResolved) {
                        ClassProto.this.vtableFullyResolved = false;
                        return newArrayList;
                    }
                }
                if (!ClassProto.this.isInterface()) {
                    ClassProto classProto2 = ClassProto.this;
                    classProto2.addToVtable(classProto2.getClassDef().getVirtualMethods(), newArrayList, true, true);
                    ArrayList newArrayList2 = ListUtil.newArrayList((Collection) ClassProto.this.getInterfaces().keySet());
                    ArrayList newArrayList3 = ListUtil.newArrayList();
                    ArrayList newArrayList4 = ListUtil.newArrayList();
                    ArrayList newArrayList5 = ListUtil.newArrayList();
                    final HashMap hashMap = new HashMap();
                    int size = newArrayList2.size() - 1;
                    while (size >= 0) {
                        for (Method method : ClassProto.this.classPath.getClassDef((String) newArrayList2.get(size)).getVirtualMethods()) {
                            int findMethodIndexInVtableReverse = ClassProto.this.findMethodIndexInVtableReverse(newArrayList, method);
                            Method method2 = findMethodIndexInVtableReverse >= 0 ? (Method) newArrayList.get(findMethodIndexInVtableReverse) : null;
                            int i2 = i;
                            while (i2 < newArrayList.size()) {
                                Method method3 = (Method) newArrayList.get(i2);
                                if (MethodUtil.methodSignaturesMatch(method3, method)) {
                                    if (ClassProto.this.classPath.shouldCheckPackagePrivateAccess()) {
                                        arrayList = newArrayList2;
                                        if (!AnalyzedMethodUtil.canAccess(ClassProto.this, method3, true, false, false)) {
                                        }
                                    } else {
                                        arrayList = newArrayList2;
                                    }
                                    if (ClassProto.this.interfaceMethodOverrides(method, method3)) {
                                        newArrayList.set(i2, method);
                                    }
                                } else {
                                    arrayList = newArrayList2;
                                }
                                i2++;
                                newArrayList2 = arrayList;
                            }
                            ArrayList arrayList2 = newArrayList2;
                            if (findMethodIndexInVtableReverse < 0 || ClassProto.this.isOverridableByDefaultMethod((Method) newArrayList.get(findMethodIndexInVtableReverse))) {
                                int findMethodIndexInVtable = ClassProto.this.findMethodIndexInVtable(newArrayList3, method);
                                if (findMethodIndexInVtable < 0) {
                                    if (ClassProto.this.findMethodIndexInVtable(newArrayList4, method) < 0) {
                                        int findMethodIndexInVtable2 = ClassProto.this.findMethodIndexInVtable(newArrayList5, method);
                                        if (findMethodIndexInVtable2 >= 0) {
                                            if (!AccessFlags.ABSTRACT.isSet(method.getAccessFlags()) && !((ClassProto) ClassProto.this.classPath.getClass(((Method) newArrayList5.get(findMethodIndexInVtable2)).getDefiningClass())).implementsInterface(method.getDefiningClass())) {
                                                hashMap.put(method, Integer.valueOf(((Integer) hashMap.get((Method) newArrayList5.remove(findMethodIndexInVtable2))).intValue()));
                                                newArrayList3.add(method);
                                            }
                                        } else if (AccessFlags.ABSTRACT.isSet(method.getAccessFlags())) {
                                            if (method2 == null) {
                                                newArrayList5.add(method);
                                                hashMap.put(method, Integer.valueOf(hashMap.size()));
                                            }
                                        } else if (method2 == null || ClassProto.this.interfaceMethodOverrides(method, method2)) {
                                            newArrayList3.add(method);
                                            hashMap.put(method, Integer.valueOf(hashMap.size()));
                                        }
                                    }
                                } else if (!AccessFlags.ABSTRACT.isSet(method.getAccessFlags()) && !((ClassProto) ClassProto.this.classPath.getClass(((Method) newArrayList3.get(findMethodIndexInVtable)).getDefiningClass())).implementsInterface(method.getDefiningClass())) {
                                    newArrayList4.add((Method) newArrayList3.remove(findMethodIndexInVtable));
                                }
                            }
                            newArrayList2 = arrayList2;
                            i = 0;
                        }
                        size--;
                        i = 0;
                    }
                    Comparator<MethodReference> comparator = new Comparator<MethodReference>() { // from class: org.jf.dexlib2.analysis.ClassProto.7.1
                        @Override // java.util.Comparator
                        public int compare(MethodReference methodReference, MethodReference methodReference2) {
                            return Integer.compare(((Integer) hashMap.get(methodReference)).intValue(), ((Integer) hashMap.get(methodReference2)).intValue());
                        }
                    };
                    Collections.sort(newArrayList5, comparator);
                    Collections.sort(newArrayList3, comparator);
                    Collections.sort(newArrayList4, comparator);
                    newArrayList.addAll(newArrayList5);
                    newArrayList.addAll(newArrayList3);
                    newArrayList.addAll(newArrayList4);
                }
                return newArrayList;
            } catch (UnresolvedClassException unused) {
                newArrayList.addAll(((ClassProto) ClassProto.this.classPath.getClass("Ljava/lang/Object;")).getVtable());
                ClassProto.this.vtableFullyResolved = false;
                return newArrayList;
            }
        }
    });
    private final Supplier<List<Method>> postDefaultMethodVtableSupplier = Suppliers.memoize(new Supplier<List<Method>>() { // from class: org.jf.dexlib2.analysis.ClassProto.8
        @Override // java.util.function.Supplier
        public List<Method> get() {
            ArrayList newArrayList = ListUtil.newArrayList();
            try {
                String superclass = ClassProto.this.getSuperclass();
                if (superclass != null) {
                    ClassProto classProto = (ClassProto) ClassProto.this.classPath.getClass(superclass);
                    newArrayList.addAll(classProto.getVtable());
                    if (!classProto.vtableFullyResolved) {
                        ClassProto.this.vtableFullyResolved = false;
                        return newArrayList;
                    }
                }
                if (!ClassProto.this.isInterface()) {
                    ClassProto classProto2 = ClassProto.this;
                    classProto2.addToVtable(classProto2.getClassDef().getVirtualMethods(), newArrayList, true, true);
                    List reverse = ListUtil.reverse(ListUtil.newArrayList(ClassProto.this.getDirectInterfaces()));
                    ArrayList newArrayList2 = ListUtil.newArrayList();
                    ArrayList newArrayList3 = ListUtil.newArrayList();
                    ArrayList newArrayList4 = ListUtil.newArrayList();
                    final HashMap hashMap = new HashMap();
                    Iterator it = reverse.iterator();
                    while (it.hasNext()) {
                        for (Method method : ((ClassDef) it.next()).getVirtualMethods()) {
                            int findMethodIndexInVtable = ClassProto.this.findMethodIndexInVtable(newArrayList, method);
                            ClassProto classProto3 = ClassProto.this;
                            if (findMethodIndexInVtable >= 0) {
                                if (classProto3.interfaceMethodOverrides(method, (Method) newArrayList.get(findMethodIndexInVtable))) {
                                    newArrayList.set(findMethodIndexInVtable, method);
                                }
                            } else {
                                int findMethodIndexInVtable2 = classProto3.findMethodIndexInVtable(newArrayList2, method);
                                if (findMethodIndexInVtable2 < 0) {
                                    if (ClassProto.this.findMethodIndexInVtable(newArrayList3, method) < 0) {
                                        int findMethodIndexInVtable3 = ClassProto.this.findMethodIndexInVtable(newArrayList4, method);
                                        if (findMethodIndexInVtable3 >= 0) {
                                            if (!AccessFlags.ABSTRACT.isSet(method.getAccessFlags()) && !((ClassProto) ClassProto.this.classPath.getClass(((Method) newArrayList4.get(findMethodIndexInVtable3)).getDefiningClass())).implementsInterface(method.getDefiningClass())) {
                                                hashMap.put(method, Integer.valueOf(((Integer) hashMap.get((Method) newArrayList4.remove(findMethodIndexInVtable3))).intValue()));
                                                newArrayList2.add(method);
                                            }
                                        } else if (!AccessFlags.ABSTRACT.isSet(method.getAccessFlags())) {
                                            newArrayList2.add(method);
                                            hashMap.put(method, Integer.valueOf(hashMap.size()));
                                        } else {
                                            newArrayList4.add(method);
                                            hashMap.put(method, Integer.valueOf(hashMap.size()));
                                        }
                                    }
                                } else if (!AccessFlags.ABSTRACT.isSet(method.getAccessFlags()) && !((ClassProto) ClassProto.this.classPath.getClass(((Method) newArrayList2.get(findMethodIndexInVtable2)).getDefiningClass())).implementsInterface(method.getDefiningClass())) {
                                    newArrayList3.add((Method) newArrayList2.remove(findMethodIndexInVtable2));
                                }
                            }
                        }
                    }
                    Comparator<MethodReference> comparator = new Comparator<MethodReference>() { // from class: org.jf.dexlib2.analysis.ClassProto.8.1
                        @Override // java.util.Comparator
                        public int compare(MethodReference methodReference, MethodReference methodReference2) {
                            return Integer.compare(((Integer) hashMap.get(methodReference)).intValue(), ((Integer) hashMap.get(methodReference2)).intValue());
                        }
                    };
                    Collections.sort(newArrayList2, comparator);
                    Collections.sort(newArrayList3, comparator);
                    Collections.sort(newArrayList4, comparator);
                    ClassProto.this.addToVtable(newArrayList2, newArrayList, false, false);
                    ClassProto.this.addToVtable(newArrayList3, newArrayList, false, false);
                    ClassProto.this.addToVtable(newArrayList4, newArrayList, false, false);
                }
                return newArrayList;
            } catch (UnresolvedClassException unused) {
                newArrayList.addAll(((ClassProto) ClassProto.this.classPath.getClass("Ljava/lang/Object;")).getVtable());
                ClassProto.this.vtableFullyResolved = false;
                return newArrayList;
            }
        }
    });

    public ClassProto(ClassPath classPath, String str) {
        if (str.charAt(0) != 'L') {
            throw new ExceptionWithContext("Cannot construct ClassProto for non reference type: %s", str);
        }
        this.classPath = classPath;
        this.type = str;
    }

    public String toString() {
        return this.type;
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public ClassPath getClassPath() {
        return this.classPath;
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public String getType() {
        return this.type;
    }

    public ClassDef getClassDef() {
        return this.classDefSupplier.get();
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public boolean isInterface() {
        return (getClassDef().getAccessFlags() & AccessFlags.INTERFACE.getValue()) != 0;
    }

    protected LinkedHashMap<String, ClassDef> getInterfaces() {
        if (!this.classPath.isArt() || this.classPath.oatVersion < 72) {
            return this.preDefaultMethodInterfaceSupplier.get();
        }
        return this.postDefaultMethodInterfaceSupplier.get();
    }

    protected Set<String> getUnresolvedInterfaces() {
        Set<String> set = this.unresolvedInterfaces;
        return set == null ? EmptySet.m368of() : set;
    }

    protected Iterable<ClassDef> getDirectInterfaces() {
        Iterable<ClassDef> filter = Iterables.filter(getInterfaces().values(), new Predicate() { // from class: org.jf.dexlib2.analysis.ClassProto$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean nonNull;
                nonNull = Objects.nonNull((ClassDef) obj);
                return nonNull;
            }
        });
        if (this.interfacesFullyResolved) {
            return filter;
        }
        throw new UnresolvedClassException("Interfaces for class %s not fully resolved: %s", getType(), StringUtils.join(",", getUnresolvedInterfaces()));
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public boolean implementsInterface(String str) {
        if (getInterfaces().containsKey(str)) {
            return true;
        }
        if (this.interfacesFullyResolved) {
            return false;
        }
        throw new UnresolvedClassException("Interfaces for class %s not fully resolved", getType());
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public String getSuperclass() {
        return getClassDef().getSuperclass();
    }

    private boolean checkInterface(ClassProto classProto) {
        boolean z;
        boolean z2;
        try {
            z2 = isInterface();
            z = true;
        } catch (UnresolvedClassException unused) {
            z = false;
            z2 = true;
        }
        if (z2) {
            try {
                if (classProto.implementsInterface(getType())) {
                    return true;
                }
            } catch (UnresolvedClassException e) {
                if (z) {
                    throw e;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0044, code lost:
    
        if (((org.p017jf.dexlib2.analysis.ClassProto) r6).checkInterface(r5) != false) goto L20;
     */
    @Override // org.p017jf.dexlib2.analysis.TypeProto
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public TypeProto getCommonSuperclass(TypeProto typeProto) {
        boolean z;
        if (!(typeProto instanceof ClassProto)) {
            return typeProto.getCommonSuperclass(this);
        }
        if (this == typeProto || getType().equals(typeProto.getType()) || getType().equals("Ljava/lang/Object;")) {
            return this;
        }
        if (!typeProto.getType().equals("Ljava/lang/Object;")) {
            try {
            } catch (UnresolvedClassException unused) {
                z = true;
            }
            if (checkInterface((ClassProto) typeProto)) {
                return this;
            }
            z = false;
            try {
            } catch (UnresolvedClassException unused2) {
                z = true;
            }
        }
        return typeProto;
        if (z) {
            return this.classPath.getUnknownClass();
        }
        ArrayList newArrayList = ListUtil.newArrayList(this);
        ListUtil.addAll(newArrayList, TypeProtoUtils.getSuperclassChain(this));
        ArrayList newArrayList2 = ListUtil.newArrayList(typeProto);
        ListUtil.addAll(newArrayList2, TypeProtoUtils.getSuperclassChain(typeProto));
        List reverse = ListUtil.reverse(newArrayList);
        List reverse2 = ListUtil.reverse(newArrayList2);
        for (int min = Math.min(reverse.size(), reverse2.size()) - 1; min >= 0; min--) {
            TypeProto typeProto2 = (TypeProto) reverse.get(min);
            if (typeProto2.getType().equals(((TypeProto) reverse2.get(min)).getType())) {
                return typeProto2;
            }
        }
        return this.classPath.getUnknownClass();
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public FieldReference getFieldByOffset(int i) {
        if (getInstanceFields().size() == 0) {
            return null;
        }
        return getInstanceFields().get(i);
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public Method getMethodByVtableIndex(int i) {
        List<Method> vtable = getVtable();
        if (i < 0 || i >= vtable.size()) {
            return null;
        }
        return vtable.get(i);
    }

    @Override // org.p017jf.dexlib2.analysis.TypeProto
    public int findMethodIndexInVtable(MethodReference methodReference) {
        return findMethodIndexInVtable(getVtable(), methodReference);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int findMethodIndexInVtable(List<Method> list, MethodReference methodReference) {
        for (int i = 0; i < list.size(); i++) {
            Method method = list.get(i);
            if (MethodUtil.methodSignaturesMatch(method, methodReference) && (!this.classPath.shouldCheckPackagePrivateAccess() || AnalyzedMethodUtil.canAccess(this, method, true, false, false))) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int findMethodIndexInVtableReverse(List<Method> list, MethodReference methodReference) {
        for (int size = list.size() - 1; size >= 0; size--) {
            Method method = list.get(size);
            if (MethodUtil.methodSignaturesMatch(method, methodReference) && (!this.classPath.shouldCheckPackagePrivateAccess() || AnalyzedMethodUtil.canAccess(this, method, true, false, false))) {
                return size;
            }
        }
        return -1;
    }

    public SparseArray<FieldReference> getInstanceFields() {
        if (this.classPath.isArt()) {
            return this.artInstanceFieldsSupplier.get();
        }
        return this.dalvikInstanceFieldsSupplier.get();
    }

    private static abstract class FieldGap implements Comparable<FieldGap> {
        public final int offset;
        public final int size;

        public static FieldGap newFieldGap(int i, int i2, int i3) {
            if (i3 >= 67) {
                return new FieldGap(i, i2) { // from class: org.jf.dexlib2.analysis.ClassProto.FieldGap.1
                    @Override // java.lang.Comparable
                    public int compareTo(FieldGap fieldGap) {
                        int compare = Integer.compare(fieldGap.size, this.size);
                        return compare != 0 ? compare : Integer.compare(this.offset, fieldGap.offset);
                    }
                };
            }
            return new FieldGap(i, i2) { // from class: org.jf.dexlib2.analysis.ClassProto.FieldGap.2
                @Override // java.lang.Comparable
                public int compareTo(FieldGap fieldGap) {
                    int compare = Integer.compare(this.size, fieldGap.size);
                    return compare != 0 ? compare : Integer.compare(fieldGap.offset, this.offset);
                }
            };
        }

        private FieldGap(int i, int i2) {
            this.offset = i;
            this.size = i2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getNextFieldOffset() {
        SparseArray<FieldReference> instanceFields = getInstanceFields();
        if (instanceFields.size() == 0) {
            return this.classPath.isArt() ? 0 : 8;
        }
        int size = instanceFields.size() - 1;
        int keyAt = instanceFields.keyAt(size);
        FieldReference valueAt = instanceFields.valueAt(size);
        if (this.classPath.isArt()) {
            return keyAt + getTypeSize(valueAt.getType().charAt(0));
        }
        char charAt = valueAt.getType().charAt(0);
        return (charAt == 'D' || charAt == 'J') ? keyAt + 8 : keyAt + 4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int getTypeSize(char c) {
        if (c == 'F' || c == 'L') {
            return 4;
        }
        if (c == 'S') {
            return 2;
        }
        if (c == 'I') {
            return 4;
        }
        if (c == 'J') {
            return 8;
        }
        if (c == 'Z') {
            return 1;
        }
        if (c == '[') {
            return 4;
        }
        switch (c) {
            case 'B':
                return 1;
            case 'C':
                return 2;
            case 'D':
                return 8;
            default:
                throw new ExceptionWithContext("Invalid type: %s", Character.valueOf(c));
        }
    }

    public List<Method> getVtable() {
        if (!this.classPath.isArt() || this.classPath.oatVersion < 72) {
            return this.preDefaultMethodVtableSupplier.get();
        }
        if (this.classPath.oatVersion < 87) {
            return this.buggyPostDefaultMethodVtableSupplier.get();
        }
        return this.postDefaultMethodVtableSupplier.get();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addToVtable(Iterable<? extends Method> iterable, List<Method> list, boolean z, boolean z2) {
        Iterable<? extends Method> iterable2 = iterable;
        if (z2) {
            ArrayList newArrayList = ListUtil.newArrayList(iterable);
            Collections.sort(newArrayList);
            iterable2 = newArrayList;
        }
        for (Method method : iterable2) {
            int findMethodIndexInVtable = findMethodIndexInVtable(list, method);
            if (findMethodIndexInVtable < 0) {
                list.add(method);
            } else if (z) {
                list.set(findMethodIndexInVtable, method);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static byte getFieldType(FieldReference fieldReference) {
        char charAt = fieldReference.getType().charAt(0);
        if (charAt == 'D' || charAt == 'J') {
            return (byte) 1;
        }
        return (charAt == 'L' || charAt == '[') ? (byte) 0 : (byte) 2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isOverridableByDefaultMethod(Method method) {
        return ((ClassProto) this.classPath.getClass(method.getDefiningClass())).isInterface();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean interfaceMethodOverrides(Method method, Method method2) {
        if (((ClassProto) this.classPath.getClass(method2.getDefiningClass())).isInterface()) {
            return ((ClassProto) this.classPath.getClass(method.getDefiningClass())).implementsInterface(method2.getDefiningClass());
        }
        return false;
    }

    static class ReparentedMethod extends BaseMethodReference implements Method {
        private final String definingClass;
        private final Method method;

        public ReparentedMethod(Method method, String str) {
            this.method = method;
            this.definingClass = str;
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
        public String getDefiningClass() {
            return this.definingClass;
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
        public String getName() {
            return this.method.getName();
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference
        public List<? extends CharSequence> getParameterTypes() {
            return this.method.getParameterTypes();
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method
        public String getReturnType() {
            return this.method.getReturnType();
        }

        @Override // org.p017jf.dexlib2.iface.Method
        public List<? extends MethodParameter> getParameters() {
            return this.method.getParameters();
        }

        @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
        public int getAccessFlags() {
            return this.method.getAccessFlags();
        }

        @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Annotatable
        public Set<? extends Annotation> getAnnotations() {
            return this.method.getAnnotations();
        }

        @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
        public Set<HiddenApiRestriction> getHiddenApiRestrictions() {
            return this.method.getHiddenApiRestrictions();
        }

        @Override // org.p017jf.dexlib2.iface.Method
        public MethodImplementation getImplementation() {
            return this.method.getImplementation();
        }
    }
}
