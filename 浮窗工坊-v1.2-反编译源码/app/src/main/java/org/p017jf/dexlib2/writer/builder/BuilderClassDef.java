package org.p017jf.dexlib2.writer.builder;

import java.util.Collection;
import java.util.List;
import java.util.Set;
import java.util.function.Function;
import org.p017jf.dexlib2.base.reference.BaseTypeReference;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.util.MethodUtil;
import org.p017jf.dexlib2.writer.builder.BuilderEncodedValues;
import org.p017jf.util.collection.ArraySet;
import org.p017jf.util.collection.Iterables;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class BuilderClassDef extends BaseTypeReference implements ClassDef {
    final int accessFlags;
    final BuilderAnnotationSet annotations;
    final Set<BuilderMethod> directMethods;
    final Set<BuilderField> instanceFields;
    final BuilderTypeList interfaces;
    final BuilderStringReference sourceFile;
    final Set<BuilderField> staticFields;
    final BuilderEncodedValues.BuilderArrayEncodedValue staticInitializers;
    final BuilderTypeReference superclass;
    final BuilderTypeReference type;
    final Set<BuilderMethod> virtualMethods;
    int classDefIndex = -1;
    int annotationDirectoryOffset = 0;

    BuilderClassDef(BuilderTypeReference builderTypeReference, int i, BuilderTypeReference builderTypeReference2, BuilderTypeList builderTypeList, BuilderStringReference builderStringReference, BuilderAnnotationSet builderAnnotationSet, Set<BuilderField> set, Set<BuilderField> set2, Iterable<? extends BuilderMethod> iterable, BuilderEncodedValues.BuilderArrayEncodedValue builderArrayEncodedValue) {
        iterable = iterable == null ? ListUtil.m369of() : iterable;
        set = set == null ? ArraySet.m364of() : set;
        set2 = set2 == null ? ArraySet.m364of() : set2;
        this.type = builderTypeReference;
        this.accessFlags = i;
        this.superclass = builderTypeReference2;
        this.interfaces = builderTypeList;
        this.sourceFile = builderStringReference;
        this.annotations = builderAnnotationSet;
        this.staticFields = set;
        this.instanceFields = set2;
        this.directMethods = ArraySet.copyOf(Iterables.filter(iterable, MethodUtil.METHOD_IS_DIRECT)).sort();
        this.virtualMethods = ArraySet.copyOf(Iterables.filter(iterable, MethodUtil.METHOD_IS_VIRTUAL)).sort();
        this.staticInitializers = builderArrayEncodedValue;
    }

    @Override // org.p017jf.dexlib2.iface.reference.TypeReference, org.p017jf.dexlib2.iface.ClassDef
    public String getType() {
        return this.type.getType();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public int getAccessFlags() {
        return this.accessFlags;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public String getSuperclass() {
        BuilderTypeReference builderTypeReference = this.superclass;
        if (builderTypeReference == null) {
            return null;
        }
        return builderTypeReference.getType();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public String getSourceFile() {
        BuilderStringReference builderStringReference = this.sourceFile;
        if (builderStringReference == null) {
            return null;
        }
        return builderStringReference.getString();
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef, org.p017jf.dexlib2.iface.Annotatable
    public BuilderAnnotationSet getAnnotations() {
        return this.annotations;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Set<BuilderField> getStaticFields() {
        return this.staticFields;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Set<BuilderField> getInstanceFields() {
        return this.instanceFields;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Set<BuilderMethod> getDirectMethods() {
        return this.directMethods;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Set<BuilderMethod> getVirtualMethods() {
        return this.virtualMethods;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public List<String> getInterfaces() {
        return ListUtil.transform(this.interfaces, new Function<BuilderTypeReference, String>() { // from class: org.jf.dexlib2.writer.builder.BuilderClassDef.1
            @Override // java.util.function.Function
            public String apply(BuilderTypeReference builderTypeReference) {
                return builderTypeReference.toString();
            }
        });
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Collection<BuilderField> getFields() {
        ArraySet arraySet = new ArraySet(this.staticFields.size() + this.instanceFields.size());
        arraySet.addAll((Collection) this.staticFields);
        arraySet.addAll((Collection) this.instanceFields);
        arraySet.sort();
        return arraySet;
    }

    @Override // org.p017jf.dexlib2.iface.ClassDef
    public Collection<BuilderMethod> getMethods() {
        ArraySet arraySet = new ArraySet(this.directMethods.size() + this.virtualMethods.size());
        arraySet.addAll((Collection) this.directMethods);
        arraySet.addAll((Collection) this.virtualMethods);
        arraySet.sort();
        return arraySet;
    }
}
