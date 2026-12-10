package org.p017jf.dexlib2.dexbacked;

import java.util.Collection;
import java.util.EnumSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.p017jf.dexlib2.HiddenApiRestriction;
import org.p017jf.dexlib2.base.reference.BaseMethodReference;
import org.p017jf.dexlib2.dexbacked.reference.DexBackedMethodReference;
import org.p017jf.dexlib2.dexbacked.util.AnnotationsDirectory;
import org.p017jf.dexlib2.dexbacked.util.FixedSizeList;
import org.p017jf.dexlib2.dexbacked.util.ParameterIterator;
import org.p017jf.dexlib2.iface.Annotation;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.util.AbstractForwardSequentialList;
import org.p017jf.util.collection.EmptyList;
import org.p017jf.util.collection.EmptySet;

/* loaded from: classes3.dex */
public class DexBackedMethod extends BaseMethodReference implements Method {
    public final int accessFlags;
    public final DexBackedClassDef classDef;
    private final int codeOffset;
    public final DexBackedDexFile dexFile;
    private final int hiddenApiRestrictions;
    private final int methodAnnotationSetOffset;
    private int methodIdItemOffset;
    public final int methodIndex;
    private final int parameterAnnotationSetListOffset;
    private int parametersOffset;
    private int protoIdItemOffset;
    private final int startOffset;

    public DexBackedMethod(DexBackedDexFile dexBackedDexFile, DexReader dexReader, DexBackedClassDef dexBackedClassDef, int i, int i2) {
        this.parametersOffset = -1;
        this.dexFile = dexBackedDexFile;
        this.classDef = dexBackedClassDef;
        this.startOffset = dexReader.getOffset();
        this.methodIndex = dexReader.readLargeUleb128() + i;
        this.accessFlags = dexReader.readSmallUleb128();
        this.codeOffset = dexReader.readSmallUleb128();
        this.hiddenApiRestrictions = i2;
        this.methodAnnotationSetOffset = 0;
        this.parameterAnnotationSetListOffset = 0;
    }

    public DexBackedMethod(DexBackedDexFile dexBackedDexFile, DexReader dexReader, DexBackedClassDef dexBackedClassDef, int i, AnnotationsDirectory.AnnotationIterator annotationIterator, AnnotationsDirectory.AnnotationIterator annotationIterator2, int i2) {
        this.parametersOffset = -1;
        this.dexFile = dexBackedDexFile;
        this.classDef = dexBackedClassDef;
        this.startOffset = dexReader.getOffset();
        int readLargeUleb128 = dexReader.readLargeUleb128() + i;
        this.methodIndex = readLargeUleb128;
        this.accessFlags = dexReader.readSmallUleb128();
        this.codeOffset = dexReader.readSmallUleb128();
        this.hiddenApiRestrictions = i2;
        this.methodAnnotationSetOffset = annotationIterator.seekTo(readLargeUleb128);
        this.parameterAnnotationSetListOffset = annotationIterator2.seekTo(readLargeUleb128);
    }

    public int getMethodIndex() {
        return this.methodIndex;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public String getDefiningClass() {
        return this.classDef.getType();
    }

    @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public int getAccessFlags() {
        return this.accessFlags;
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public String getName() {
        return this.dexFile.getStringSection().get(this.dexFile.getBuffer().readSmallUint(getMethodIdItemOffset() + 4));
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method
    public String getReturnType() {
        return this.dexFile.getTypeSection().get(this.dexFile.getBuffer().readSmallUint(getProtoIdItemOffset() + 4));
    }

    @Override // org.p017jf.dexlib2.iface.Method
    public List<? extends MethodParameter> getParameters() {
        if (getParametersOffset() > 0) {
            final List<String> parameterTypes = getParameterTypes();
            return new AbstractForwardSequentialList<MethodParameter>() { // from class: org.jf.dexlib2.dexbacked.DexBackedMethod.1
                @Override // org.p017jf.util.AbstractForwardSequentialList, java.util.AbstractSequentialList, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
                public Iterator<MethodParameter> iterator() {
                    return new ParameterIterator(parameterTypes, DexBackedMethod.this.getParameterAnnotations(), DexBackedMethod.this.getParameterNames());
                }

                @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
                public int size() {
                    return parameterTypes.size();
                }
            };
        }
        return EmptyList.m367of();
    }

    public List<? extends Set<? extends DexBackedAnnotation>> getParameterAnnotations() {
        return AnnotationsDirectory.getParameterAnnotations(this.dexFile, this.parameterAnnotationSetListOffset);
    }

    public Iterator<String> getParameterNames() {
        DexBackedMethodImplementation implementation = getImplementation();
        if (implementation != null) {
            return implementation.getParameterNames(null);
        }
        return EmptySet.m368of().iterator();
    }

    @Override // org.p017jf.dexlib2.iface.reference.MethodReference
    public List<String> getParameterTypes() {
        int parametersOffset = getParametersOffset();
        if (parametersOffset > 0) {
            final int readSmallUint = this.dexFile.getDataBuffer().readSmallUint(parametersOffset);
            final int i = parametersOffset + 4;
            return new FixedSizeList<String>() { // from class: org.jf.dexlib2.dexbacked.DexBackedMethod.2
                @Override // org.p017jf.dexlib2.dexbacked.util.FixedSizeList
                public String readItem(int i2) {
                    return DexBackedMethod.this.dexFile.getTypeSection().get(DexBackedMethod.this.dexFile.getDataBuffer().readUshort(i + (i2 << 1)));
                }

                @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
                public int size() {
                    return readSmallUint;
                }
            };
        }
        return EmptyList.m367of();
    }

    @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Annotatable
    public Set<? extends Annotation> getAnnotations() {
        return AnnotationsDirectory.getAnnotations(this.dexFile, this.methodAnnotationSetOffset);
    }

    @Override // org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
    public Set<HiddenApiRestriction> getHiddenApiRestrictions() {
        int i = this.hiddenApiRestrictions;
        if (i == 7) {
            return EmptySet.m368of();
        }
        return EnumSet.copyOf((Collection) HiddenApiRestriction.getAllFlags(i));
    }

    @Override // org.p017jf.dexlib2.iface.Method
    public DexBackedMethodImplementation getImplementation() {
        int i = this.codeOffset;
        if (i <= 0) {
            return null;
        }
        DexBackedDexFile dexBackedDexFile = this.dexFile;
        return dexBackedDexFile.createMethodImplementation(dexBackedDexFile, this, i);
    }

    private int getMethodIdItemOffset() {
        int i = this.methodIdItemOffset;
        if (i != 0) {
            return i;
        }
        int offset = this.dexFile.getMethodSection().getOffset(this.methodIndex);
        this.methodIdItemOffset = offset;
        return offset;
    }

    private int getProtoIdItemOffset() {
        int i = this.protoIdItemOffset;
        if (i != 0) {
            return i;
        }
        int offset = this.dexFile.getProtoSection().getOffset(this.dexFile.getBuffer().readUshort(getMethodIdItemOffset() + 2));
        this.protoIdItemOffset = offset;
        return offset;
    }

    private int getParametersOffset() {
        int i = this.parametersOffset;
        if (i != -1) {
            return i;
        }
        int readSmallUint = this.dexFile.getBuffer().readSmallUint(getProtoIdItemOffset() + 8);
        this.parametersOffset = readSmallUint;
        return readSmallUint;
    }

    public static void skipMethods(DexReader dexReader, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            dexReader.skipUleb128();
            dexReader.skipUleb128();
            dexReader.skipUleb128();
        }
    }

    public int getSize() {
        DexReader<? extends DexBuffer> readerAt = this.dexFile.getDataBuffer().readerAt(this.startOffset);
        readerAt.readLargeUleb128();
        readerAt.readSmallUleb128();
        readerAt.readSmallUleb128();
        int offset = readerAt.getOffset() - this.startOffset;
        DexBackedMethodImplementation implementation = getImplementation();
        if (implementation != null) {
            offset += implementation.getSize();
        }
        return offset + new DexBackedMethodReference(this.dexFile, this.methodIndex).getSize();
    }
}
