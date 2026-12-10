package org.p017jf.dexlib2.analysis;

import java.io.IOException;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.analysis.reflection.ReflectionClassDef;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.immutable.ImmutableDexFile;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class ClassPath {
    public static final int NOT_ART = -1;
    public static final int NOT_SPECIFIED = -2;
    private final boolean checkPackagePrivateAccess;
    private final Map<String, TypeProto> classLoader;
    private List<ClassProvider> classProviders;
    private OdexedFieldInstructionMapper mapper;
    public final int oatVersion;
    private final TypeProto unknownClass;

    public ClassPath(ClassProvider... classProviderArr) throws IOException {
        this(Arrays.asList(classProviderArr), false, -1);
    }

    public ClassPath(Iterable<ClassProvider> iterable) throws IOException {
        this(iterable, false, -1);
    }

    public ClassPath(Iterable<? extends ClassProvider> iterable, boolean z, int i) {
        HashMap<String, TypeProto> hashMap = new HashMap<String, TypeProto>() { // from class: org.jf.dexlib2.analysis.ClassPath.1
            @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
            public TypeProto get(Object obj) {
                String obj2 = obj.toString();
                TypeProto typeProto = (TypeProto) super.get((Object) obj2);
                if (typeProto != null) {
                    return typeProto;
                }
                TypeProto loadProto = loadProto(obj2);
                super.put(obj2, loadProto);
                return loadProto;
            }

            private TypeProto loadProto(String str) {
                if (str.charAt(0) == '[') {
                    return new ArrayProto(ClassPath.this, str);
                }
                return new ClassProto(ClassPath.this, str);
            }
        };
        this.classLoader = hashMap;
        UnknownClassProto unknownClassProto = new UnknownClassProto(this);
        this.unknownClass = unknownClassProto;
        hashMap.put(unknownClassProto.getType(), unknownClassProto);
        this.checkPackagePrivateAccess = z;
        this.oatVersion = i;
        loadPrimitiveType("Z");
        loadPrimitiveType("B");
        loadPrimitiveType("S");
        loadPrimitiveType("C");
        loadPrimitiveType("I");
        loadPrimitiveType("J");
        loadPrimitiveType("F");
        loadPrimitiveType("D");
        loadPrimitiveType("L");
        ArrayList newArrayList = ListUtil.newArrayList(iterable);
        this.classProviders = newArrayList;
        newArrayList.add(getBasicClasses());
    }

    private void loadPrimitiveType(String str) {
        this.classLoader.put(str, new PrimitiveProto(this, str));
    }

    private static ClassProvider getBasicClasses() {
        return new DexClassProvider(new ImmutableDexFile(Opcodes.getDefault(), ListUtil.m370of(new ReflectionClassDef(Class.class), new ReflectionClassDef(Cloneable.class), new ReflectionClassDef(Object.class), new ReflectionClassDef(Serializable.class), new ReflectionClassDef(String.class), new ReflectionClassDef(Throwable.class))));
    }

    public boolean isArt() {
        return this.oatVersion != -1;
    }

    public TypeProto getClass(CharSequence charSequence) {
        return this.classLoader.get(charSequence.toString());
    }

    public ClassDef getClassDef(String str) {
        Iterator<ClassProvider> it = this.classProviders.iterator();
        while (it.hasNext()) {
            ClassDef classDef = it.next().getClassDef(str);
            if (classDef != null) {
                return classDef;
            }
        }
        throw new UnresolvedClassException("Could not resolve class %s", str);
    }

    public TypeProto getUnknownClass() {
        return this.unknownClass;
    }

    public boolean shouldCheckPackagePrivateAccess() {
        return this.checkPackagePrivateAccess;
    }

    public OdexedFieldInstructionMapper getFieldInstructionMapper() {
        OdexedFieldInstructionMapper odexedFieldInstructionMapper = this.mapper;
        if (odexedFieldInstructionMapper != null) {
            return odexedFieldInstructionMapper;
        }
        OdexedFieldInstructionMapper odexedFieldInstructionMapper2 = new OdexedFieldInstructionMapper(isArt());
        this.mapper = odexedFieldInstructionMapper2;
        return odexedFieldInstructionMapper2;
    }
}
