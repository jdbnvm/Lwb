package org.p017jf.dexlib2.dexbacked;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.function.Function;
import org.p017jf.dexlib2.base.reference.BaseTypeReference;
import org.p017jf.dexlib2.dexbacked.model.DexTypeString;
import org.p017jf.dexlib2.dexbacked.util.AnnotationsDirectory;
import org.p017jf.dexlib2.dexbacked.util.EncodedArrayItemIterator;
import org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator;
import org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.immutable.reference.ImmutableFieldReference;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodReference;
import org.p017jf.util.collection.ComputingList;
import org.p017jf.util.collection.EmptyList;
import org.p017jf.util.collection.EmptySet;
import org.p017jf.util.collection.Iterables;

/* loaded from: classes3.dex */
public class DexBackedClassDef extends BaseTypeReference implements ClassDef {
    static final int NO_HIDDEN_API_RESTRICTIONS = 7;
    private AnnotationsDirectory annotationsDirectory;
    final int classDefOffset;
    public final DexBackedDexFile dexFile;
    private DexTypeString dexTypeString;
    private final int directMethodCount;
    private final HiddenApiRestrictionsReader hiddenApiRestrictionsReader;
    private final int instanceFieldCount;
    private final DexBackedSourceFileDef sourceFileDef;
    private final int staticFieldCount;
    private final int staticFieldsOffset;
    private final DexBackedSuperDef superDef;
    private final int virtualMethodCount;
    private int instanceFieldsOffset = 0;
    private int directMethodsOffset = 0;
    private int virtualMethodsOffset = 0;

    public DexBackedClassDef(DexBackedDexFile dexBackedDexFile, int i, int i2) {
        this.dexFile = dexBackedDexFile;
        this.classDefOffset = i;
        int readSmallUint = dexBackedDexFile.getBuffer().readSmallUint(i + 24);
        if (readSmallUint == 0) {
            this.staticFieldsOffset = -1;
            this.staticFieldCount = 0;
            this.instanceFieldCount = 0;
            this.directMethodCount = 0;
            this.virtualMethodCount = 0;
        } else {
            DexReader<? extends DexBuffer> readerAt = dexBackedDexFile.getDataBuffer().readerAt(readSmallUint);
            this.staticFieldCount = readerAt.readSmallUleb128();
            this.instanceFieldCount = readerAt.readSmallUleb128();
            this.directMethodCount = readerAt.readSmallUleb128();
            this.virtualMethodCount = readerAt.readSmallUleb128();
            this.staticFieldsOffset = readerAt.getOffset();
        }
        if (i2 != 0) {
            this.hiddenApiRestrictionsReader = new HiddenApiRestrictionsReader(i2);
        } else {
            this.hiddenApiRestrictionsReader = null;
        }
        this.superDef = new DexBackedSuperDef(this);
        this.sourceFileDef = new DexBackedSourceFileDef(this);
    }

    @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
    public String getType() {
        return getTypeString().getValue();
    }

    public DexTypeString getTypeString() {
        DexTypeString dexTypeString = this.dexTypeString;
        if (dexTypeString != null) {
            return dexTypeString;
        }
        DexTypeString dexTypeString2 = this.dexFile.getTypeStringSection().get(this.dexFile.getBuffer().readSmallUint(this.classDefOffset));
        this.dexTypeString = dexTypeString2;
        return dexTypeString2;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public String getSuperclass() {
        return getSuperDef().getType();
    }

    public DexBackedSuperDef getSuperDef() {
        return this.superDef;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public int getAccessFlags() {
        return this.dexFile.getBuffer().readSmallUint(this.classDefOffset + 4);
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public String getSourceFile() {
        return getSourceFileDef().getType();
    }

    public DexBackedSourceFileDef getSourceFileDef() {
        return this.sourceFileDef;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public List<String> getInterfaces() {
        List<DexBackedInterfaceDef> interfaceDef = getInterfaceDef();
        if (interfaceDef.size() == 0) {
            return EmptyList.m367of();
        }
        return new ComputingList(interfaceDef, new Function<DexBackedInterfaceDef, String>() { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.1
            @Override // java.util.function.Function
            public String apply(DexBackedInterfaceDef dexBackedInterfaceDef) {
                return dexBackedInterfaceDef.getType();
            }
        });
    }

    public List<DexBackedInterfaceDef> getInterfaceDef() {
        int readSmallUint = this.dexFile.getBuffer().readSmallUint(this.classDefOffset + 12);
        if (readSmallUint > 0) {
            final int readSmallUint2 = this.dexFile.getDataBuffer().readSmallUint(readSmallUint);
            return new AbstractList<DexBackedInterfaceDef>() { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.2
                @Override // java.util.AbstractList, java.util.List
                public DexBackedInterfaceDef get(int i) {
                    return new DexBackedInterfaceDef(DexBackedClassDef.this, i);
                }

                @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
                public int size() {
                    return readSmallUint2;
                }
            };
        }
        return EmptyList.m367of();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef, org.p017jf.dexlib2.iface.Annotatable
    public Set<? extends DexBackedAnnotation> getAnnotations() {
        return getAnnotationsDirectory().getClassAnnotations();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Iterable<? extends DexBackedField> getStaticFields() {
        return getStaticFields(true);
    }

    public Iterable<? extends DexBackedField> getStaticFields(final boolean z) {
        if (this.staticFieldCount > 0) {
            DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(this.staticFieldsOffset);
            final AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
            final int readSmallUint = this.dexFile.getBuffer().readSmallUint(this.classDefOffset + 28);
            final int offset = readerAt.getOffset();
            HiddenApiRestrictionsReader hiddenApiRestrictionsReader = this.hiddenApiRestrictionsReader;
            final VariableSizeListIterator restrictionsForStaticFields = hiddenApiRestrictionsReader == null ? null : hiddenApiRestrictionsReader.getRestrictionsForStaticFields();
            return new Iterable<DexBackedField>() { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.3
                @Override // java.lang.Iterable
                public Iterator<DexBackedField> iterator() {
                    final AnnotationsDirectory.AnnotationIterator fieldAnnotationIterator = annotationsDirectory.getFieldAnnotationIterator();
                    final EncodedArrayItemIterator newOrEmpty = EncodedArrayItemIterator.newOrEmpty(DexBackedClassDef.this.dexFile, readSmallUint);
                    return new VariableSizeLookaheadIterator<DexBackedField>(DexBackedClassDef.this.dexFile.getDataBuffer(), offset) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.3.1
                        private int count;
                        private FieldReference previousField;
                        private int previousIndex;

                        @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                        protected /* bridge */ /* synthetic */ DexBackedField readNextItem(DexReader dexReader) {
                            return readNextItem2((DexReader<?>) dexReader);
                        }

                        @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                        /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
                        protected DexBackedField readNextItem2(DexReader<?> dexReader) {
                            DexBackedField dexBackedField;
                            while (true) {
                                int i = this.count + 1;
                                this.count = i;
                                int i2 = DexBackedClassDef.this.staticFieldCount;
                                C13353 c13353 = C13353.this;
                                if (i > i2) {
                                    DexBackedClassDef.this.instanceFieldsOffset = dexReader.getOffset();
                                    return endOfData();
                                }
                                DexReader<?> dexReader2 = dexReader;
                                dexBackedField = new DexBackedField(DexBackedClassDef.this.dexFile, dexReader2, DexBackedClassDef.this, this.previousIndex, newOrEmpty, fieldAnnotationIterator, restrictionsForStaticFields != null ? ((Integer) restrictionsForStaticFields.next()).intValue() : 7);
                                FieldReference fieldReference = this.previousField;
                                ImmutableFieldReference m327of = ImmutableFieldReference.m327of(dexBackedField);
                                this.previousField = m327of;
                                this.previousIndex = dexBackedField.fieldIndex;
                                if (!z || fieldReference == null || !fieldReference.equals(m327of)) {
                                    break;
                                }
                                dexReader = dexReader2;
                            }
                            return dexBackedField;
                        }
                    };
                }
            };
        }
        this.instanceFieldsOffset = this.staticFieldsOffset;
        return EmptySet.m368of();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Iterable<? extends DexBackedField> getInstanceFields() {
        return getInstanceFields(true);
    }

    public Iterable<? extends DexBackedField> getInstanceFields(final boolean z) {
        if (this.instanceFieldCount > 0) {
            DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(getInstanceFieldsOffset());
            final AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
            final int offset = readerAt.getOffset();
            HiddenApiRestrictionsReader hiddenApiRestrictionsReader = this.hiddenApiRestrictionsReader;
            final Iterator restrictionsForInstanceFields = hiddenApiRestrictionsReader == null ? null : hiddenApiRestrictionsReader.getRestrictionsForInstanceFields();
            return new Iterable<DexBackedField>() { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.4
                @Override // java.lang.Iterable
                public Iterator<DexBackedField> iterator() {
                    final AnnotationsDirectory.AnnotationIterator fieldAnnotationIterator = annotationsDirectory.getFieldAnnotationIterator();
                    return new VariableSizeLookaheadIterator<DexBackedField>(DexBackedClassDef.this.dexFile.getDataBuffer(), offset) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.4.1
                        private int count;
                        private FieldReference previousField;
                        private int previousIndex;

                        @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                        protected /* bridge */ /* synthetic */ DexBackedField readNextItem(DexReader dexReader) {
                            return readNextItem2((DexReader<?>) dexReader);
                        }

                        @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                        /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
                        protected DexBackedField readNextItem2(DexReader<?> dexReader) {
                            DexBackedField dexBackedField;
                            while (true) {
                                int i = this.count + 1;
                                this.count = i;
                                int i2 = DexBackedClassDef.this.instanceFieldCount;
                                C13364 c13364 = C13364.this;
                                if (i > i2) {
                                    DexBackedClassDef.this.directMethodsOffset = dexReader.getOffset();
                                    return endOfData();
                                }
                                DexReader<?> dexReader2 = dexReader;
                                dexBackedField = new DexBackedField(DexBackedClassDef.this.dexFile, dexReader2, DexBackedClassDef.this, this.previousIndex, fieldAnnotationIterator, restrictionsForInstanceFields != null ? ((Integer) restrictionsForInstanceFields.next()).intValue() : 7);
                                FieldReference fieldReference = this.previousField;
                                ImmutableFieldReference m327of = ImmutableFieldReference.m327of(dexBackedField);
                                this.previousField = m327of;
                                this.previousIndex = dexBackedField.fieldIndex;
                                if (!z || fieldReference == null || !fieldReference.equals(m327of)) {
                                    break;
                                }
                                dexReader = dexReader2;
                            }
                            return dexBackedField;
                        }
                    };
                }
            };
        }
        int i = this.instanceFieldsOffset;
        if (i > 0) {
            this.directMethodsOffset = i;
        }
        return EmptySet.m368of();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Iterable<? extends DexBackedField> getFields() {
        return Iterables.concat(getStaticFields(), getInstanceFields());
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Iterable<? extends DexBackedMethod> getDirectMethods() {
        return getDirectMethods(true);
    }

    public Iterable<? extends DexBackedMethod> getDirectMethods(final boolean z) {
        if (this.directMethodCount > 0) {
            DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(getDirectMethodsOffset());
            final AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
            final int offset = readerAt.getOffset();
            HiddenApiRestrictionsReader hiddenApiRestrictionsReader = this.hiddenApiRestrictionsReader;
            final Iterator restrictionsForDirectMethods = hiddenApiRestrictionsReader == null ? null : hiddenApiRestrictionsReader.getRestrictionsForDirectMethods();
            return new Iterable<DexBackedMethod>() { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.5
                @Override // java.lang.Iterable
                public Iterator<DexBackedMethod> iterator() {
                    final AnnotationsDirectory.AnnotationIterator methodAnnotationIterator = annotationsDirectory.getMethodAnnotationIterator();
                    final AnnotationsDirectory.AnnotationIterator parameterAnnotationIterator = annotationsDirectory.getParameterAnnotationIterator();
                    return new VariableSizeLookaheadIterator<DexBackedMethod>(DexBackedClassDef.this.dexFile.getDataBuffer(), offset) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.5.1
                        private int count;
                        private int previousIndex;
                        private MethodReference previousMethod;

                        @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                        protected /* bridge */ /* synthetic */ DexBackedMethod readNextItem(DexReader dexReader) {
                            return readNextItem2((DexReader<?>) dexReader);
                        }

                        @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                        /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
                        protected DexBackedMethod readNextItem2(DexReader<?> dexReader) {
                            DexBackedMethod dexBackedMethod;
                            while (true) {
                                int i = this.count + 1;
                                this.count = i;
                                int i2 = DexBackedClassDef.this.directMethodCount;
                                C13375 c13375 = C13375.this;
                                if (i > i2) {
                                    DexBackedClassDef.this.virtualMethodsOffset = dexReader.getOffset();
                                    return endOfData();
                                }
                                DexReader<?> dexReader2 = dexReader;
                                dexBackedMethod = new DexBackedMethod(DexBackedClassDef.this.dexFile, dexReader2, DexBackedClassDef.this, this.previousIndex, methodAnnotationIterator, parameterAnnotationIterator, restrictionsForDirectMethods != null ? ((Integer) restrictionsForDirectMethods.next()).intValue() : 7);
                                MethodReference methodReference = this.previousMethod;
                                ImmutableMethodReference m330of = ImmutableMethodReference.m330of(dexBackedMethod);
                                this.previousMethod = m330of;
                                this.previousIndex = dexBackedMethod.methodIndex;
                                if (!z || methodReference == null || !methodReference.equals(m330of)) {
                                    break;
                                }
                                dexReader = dexReader2;
                            }
                            return dexBackedMethod;
                        }
                    };
                }
            };
        }
        int i = this.directMethodsOffset;
        if (i > 0) {
            this.virtualMethodsOffset = i;
        }
        return EmptySet.m368of();
    }

    public Iterable<? extends DexBackedMethod> getVirtualMethods(boolean z) {
        if (this.virtualMethodCount > 0) {
            DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(getVirtualMethodsOffset());
            AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
            int offset = readerAt.getOffset();
            HiddenApiRestrictionsReader hiddenApiRestrictionsReader = this.hiddenApiRestrictionsReader;
            return new C13386(annotationsDirectory, offset, hiddenApiRestrictionsReader == null ? null : hiddenApiRestrictionsReader.getRestrictionsForVirtualMethods(), z);
        }
        return EmptySet.m368of();
    }

    /* renamed from: org.jf.dexlib2.dexbacked.DexBackedClassDef$6 */
    class C13386 implements Iterable<DexBackedMethod> {
        final AnnotationsDirectory.AnnotationIterator methodAnnotationIterator;
        final AnnotationsDirectory.AnnotationIterator parameterAnnotationIterator;
        final /* synthetic */ AnnotationsDirectory val$annotationsDirectory;
        final /* synthetic */ Iterator val$hiddenApiRestrictionIterator;
        final /* synthetic */ int val$methodsStartOffset;
        final /* synthetic */ boolean val$skipDuplicates;

        C13386(AnnotationsDirectory annotationsDirectory, int i, Iterator it, boolean z) {
            this.val$annotationsDirectory = annotationsDirectory;
            this.val$methodsStartOffset = i;
            this.val$hiddenApiRestrictionIterator = it;
            this.val$skipDuplicates = z;
            this.methodAnnotationIterator = annotationsDirectory.getMethodAnnotationIterator();
            this.parameterAnnotationIterator = annotationsDirectory.getParameterAnnotationIterator();
        }

        @Override // java.lang.Iterable
        public Iterator<DexBackedMethod> iterator() {
            return new VariableSizeLookaheadIterator<DexBackedMethod>(DexBackedClassDef.this.dexFile.getDataBuffer(), this.val$methodsStartOffset) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.6.1
                private int count;
                private int previousIndex;
                private MethodReference previousMethod;

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                protected /* bridge */ /* synthetic */ DexBackedMethod readNextItem(DexReader dexReader) {
                    return readNextItem2((DexReader<?>) dexReader);
                }

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeLookaheadIterator
                /* renamed from: readNextItem, reason: avoid collision after fix types in other method */
                protected DexBackedMethod readNextItem2(DexReader<?> dexReader) {
                    while (true) {
                        int i = this.count + 1;
                        this.count = i;
                        if (i > DexBackedClassDef.this.virtualMethodCount) {
                            return endOfData();
                        }
                        DexReader<?> dexReader2 = dexReader;
                        DexBackedMethod dexBackedMethod = new DexBackedMethod(DexBackedClassDef.this.dexFile, dexReader2, DexBackedClassDef.this, this.previousIndex, C13386.this.methodAnnotationIterator, C13386.this.parameterAnnotationIterator, C13386.this.val$hiddenApiRestrictionIterator != null ? ((Integer) C13386.this.val$hiddenApiRestrictionIterator.next()).intValue() : 7);
                        MethodReference methodReference = this.previousMethod;
                        ImmutableMethodReference m330of = ImmutableMethodReference.m330of(dexBackedMethod);
                        this.previousMethod = m330of;
                        this.previousIndex = dexBackedMethod.methodIndex;
                        if (!C13386.this.val$skipDuplicates || methodReference == null || !methodReference.equals(m330of)) {
                            break;
                        }
                        dexReader = dexReader2;
                    }
                }
            };
        }
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Iterable<? extends DexBackedMethod> getVirtualMethods() {
        return getVirtualMethods(true);
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Iterable<? extends DexBackedMethod> getMethods() {
        return Iterables.concat(getDirectMethods(), getVirtualMethods());
    }

    private AnnotationsDirectory getAnnotationsDirectory() {
        AnnotationsDirectory annotationsDirectory = this.annotationsDirectory;
        if (annotationsDirectory != null) {
            return annotationsDirectory;
        }
        AnnotationsDirectory newOrEmpty = AnnotationsDirectory.newOrEmpty(this.dexFile, this.dexFile.getBuffer().readSmallUint(this.classDefOffset + 20));
        this.annotationsDirectory = newOrEmpty;
        return newOrEmpty;
    }

    private int getInstanceFieldsOffset() {
        int i = this.instanceFieldsOffset;
        if (i > 0) {
            return i;
        }
        DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(this.staticFieldsOffset);
        DexBackedField.skipFields(readerAt, this.staticFieldCount);
        int offset = readerAt.getOffset();
        this.instanceFieldsOffset = offset;
        return offset;
    }

    private int getDirectMethodsOffset() {
        int i = this.directMethodsOffset;
        if (i > 0) {
            return i;
        }
        DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(getInstanceFieldsOffset());
        DexBackedField.skipFields(readerAt, this.instanceFieldCount);
        int offset = readerAt.getOffset();
        this.directMethodsOffset = offset;
        return offset;
    }

    private int getVirtualMethodsOffset() {
        int i = this.virtualMethodsOffset;
        if (i > 0) {
            return i;
        }
        DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(getDirectMethodsOffset());
        DexBackedMethod.skipMethods(readerAt, this.directMethodCount);
        int offset = readerAt.getOffset();
        this.virtualMethodsOffset = offset;
        return offset;
    }

    public int getSize() {
        int size = getInterfaces().size();
        int i = size > 0 ? 40 + (size << 1) : 36;
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (!AnnotationsDirectory.EMPTY.equals(annotationsDirectory)) {
            int i2 = i + 16;
            Set<? extends DexBackedAnnotation> classAnnotations = annotationsDirectory.getClassAnnotations();
            i = !classAnnotations.isEmpty() ? i + 20 + (classAnnotations.size() << 2) : i2;
        }
        int readSmallUint = this.dexFile.getBuffer().readSmallUint(this.classDefOffset + 28);
        if (readSmallUint != 0) {
            i += this.dexFile.getDataBuffer().readerAt(readSmallUint).peekSmallUleb128Size();
        }
        int readSmallUint2 = this.dexFile.getBuffer().readSmallUint(this.classDefOffset + 24);
        if (readSmallUint2 > 0) {
            DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(readSmallUint2);
            readerAt.readSmallUleb128();
            readerAt.readSmallUleb128();
            readerAt.readSmallUleb128();
            readerAt.readSmallUleb128();
            i += readerAt.getOffset() - readSmallUint2;
        }
        Iterator<? extends DexBackedField> it = getFields().iterator();
        while (it.hasNext()) {
            i += it.next().getSize();
        }
        Iterator<? extends DexBackedMethod> it2 = getMethods().iterator();
        while (it2.hasNext()) {
            i += it2.next().getSize();
        }
        return i;
    }

    private class HiddenApiRestrictionsReader {
        private int directMethodsStartOffset;
        private int instanceFieldsStartOffset;
        private final int startOffset;
        private int virtualMethodsStartOffset;

        public HiddenApiRestrictionsReader(int i) {
            this.startOffset = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public VariableSizeListIterator<Integer> getRestrictionsForStaticFields() {
            return new VariableSizeListIterator<Integer>(DexBackedClassDef.this.dexFile.getDataBuffer(), this.startOffset, DexBackedClassDef.this.staticFieldCount) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.HiddenApiRestrictionsReader.1
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected /* bridge */ /* synthetic */ Integer readNextItem(DexReader dexReader, int i) {
                    return readNextItem((DexReader<? extends DexBuffer>) dexReader, i);
                }

                /* JADX WARN: Can't rename method to resolve collision */
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected Integer readNextItem(DexReader<? extends DexBuffer> dexReader, int i) {
                    return Integer.valueOf(dexReader.readSmallUleb128());
                }

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator, java.util.ListIterator, java.util.Iterator
                public Integer next() {
                    if (nextIndex() == DexBackedClassDef.this.staticFieldCount) {
                        HiddenApiRestrictionsReader.this.instanceFieldsStartOffset = getReaderOffset();
                    }
                    return (Integer) super.next();
                }
            };
        }

        private int getInstanceFieldsStartOffset() {
            int i = this.instanceFieldsStartOffset;
            if (i != 0) {
                return i;
            }
            DexReader<? extends DexBuffer> readerAt = DexBackedClassDef.this.dexFile.getDataBuffer().readerAt(this.startOffset);
            for (int i2 = 0; i2 < DexBackedClassDef.this.staticFieldCount; i2++) {
                readerAt.readSmallUleb128();
            }
            int offset = readerAt.getOffset();
            this.instanceFieldsStartOffset = offset;
            return offset;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Iterator<Integer> getRestrictionsForInstanceFields() {
            return new VariableSizeListIterator<Integer>(DexBackedClassDef.this.dexFile.getDataBuffer(), getInstanceFieldsStartOffset(), DexBackedClassDef.this.instanceFieldCount) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.HiddenApiRestrictionsReader.2
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected /* bridge */ /* synthetic */ Integer readNextItem(DexReader dexReader, int i) {
                    return readNextItem((DexReader<? extends DexBuffer>) dexReader, i);
                }

                /* JADX WARN: Can't rename method to resolve collision */
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected Integer readNextItem(DexReader<? extends DexBuffer> dexReader, int i) {
                    return Integer.valueOf(dexReader.readSmallUleb128());
                }

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator, java.util.ListIterator, java.util.Iterator
                public Integer next() {
                    if (nextIndex() == DexBackedClassDef.this.instanceFieldCount) {
                        HiddenApiRestrictionsReader.this.directMethodsStartOffset = getReaderOffset();
                    }
                    return (Integer) super.next();
                }
            };
        }

        private int getDirectMethodsStartOffset() {
            int i = this.directMethodsStartOffset;
            if (i != 0) {
                return i;
            }
            DexReader<? extends DexBuffer> readerAt = DexBackedClassDef.this.dexFile.getDataBuffer().readerAt(getInstanceFieldsStartOffset());
            for (int i2 = 0; i2 < DexBackedClassDef.this.instanceFieldCount; i2++) {
                readerAt.readSmallUleb128();
            }
            int offset = readerAt.getOffset();
            this.directMethodsStartOffset = offset;
            return offset;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Iterator<Integer> getRestrictionsForDirectMethods() {
            return new VariableSizeListIterator<Integer>(DexBackedClassDef.this.dexFile.getDataBuffer(), getDirectMethodsStartOffset(), DexBackedClassDef.this.directMethodCount) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.HiddenApiRestrictionsReader.3
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected /* bridge */ /* synthetic */ Integer readNextItem(DexReader dexReader, int i) {
                    return readNextItem((DexReader<? extends DexBuffer>) dexReader, i);
                }

                /* JADX WARN: Can't rename method to resolve collision */
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected Integer readNextItem(DexReader<? extends DexBuffer> dexReader, int i) {
                    return Integer.valueOf(dexReader.readSmallUleb128());
                }

                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator, java.util.ListIterator, java.util.Iterator
                public Integer next() {
                    if (nextIndex() == DexBackedClassDef.this.directMethodCount) {
                        HiddenApiRestrictionsReader.this.virtualMethodsStartOffset = getReaderOffset();
                    }
                    return (Integer) super.next();
                }
            };
        }

        private int getVirtualMethodsStartOffset() {
            int i = this.virtualMethodsStartOffset;
            if (i != 0) {
                return i;
            }
            DexReader<? extends DexBuffer> readerAt = DexBackedClassDef.this.dexFile.getDataBuffer().readerAt(getDirectMethodsStartOffset());
            for (int i2 = 0; i2 < DexBackedClassDef.this.directMethodCount; i2++) {
                readerAt.readSmallUleb128();
            }
            int offset = readerAt.getOffset();
            this.virtualMethodsStartOffset = offset;
            return offset;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Iterator<Integer> getRestrictionsForVirtualMethods() {
            return new VariableSizeListIterator<Integer>(DexBackedClassDef.this.dexFile.getDataBuffer(), getVirtualMethodsStartOffset(), DexBackedClassDef.this.virtualMethodCount) { // from class: org.jf.dexlib2.dexbacked.DexBackedClassDef.HiddenApiRestrictionsReader.4
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected /* bridge */ /* synthetic */ Integer readNextItem(DexReader dexReader, int i) {
                    return readNextItem((DexReader<? extends DexBuffer>) dexReader, i);
                }

                /* JADX WARN: Can't rename method to resolve collision */
                @Override // org.p017jf.dexlib2.dexbacked.util.VariableSizeListIterator
                protected Integer readNextItem(DexReader<? extends DexBuffer> dexReader, int i) {
                    return Integer.valueOf(dexReader.readSmallUleb128());
                }
            };
        }
    }
}
