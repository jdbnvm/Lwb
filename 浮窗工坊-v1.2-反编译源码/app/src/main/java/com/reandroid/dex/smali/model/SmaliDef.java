package com.reandroid.dex.smali.model;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.ProgramKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AccessibleProgram;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliRegion;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class SmaliDef extends Smali implements AccessibleProgram, SmaliRegion {
    private int accessFlagsValue;
    private SmaliAnnotationSet annotation;
    private TypeKey defining;
    private StringKey name;

    public abstract ProgramKey getKey();

    public SmaliDirective getSmaliDirective() {
        return null;
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public int getAccessFlagsValue() {
        return this.accessFlagsValue;
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public void setAccessFlagsValue(int i) {
        this.accessFlagsValue = i;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationSetKey getAnnotation() {
        SmaliAnnotationSet annotationSet = getAnnotationSet();
        if (annotationSet != null) {
            return annotationSet.getKey();
        }
        return AnnotationSetKey.empty();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void setAnnotation(AnnotationSetKey annotationSetKey) {
        if (annotationSetKey == null || annotationSetKey.isEmpty()) {
            setSmaliAnnotationSet(null);
        } else {
            getOrCreateSmaliAnnotationSet().setKey(annotationSetKey);
        }
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotations() {
        SmaliAnnotationSet annotationSet = getAnnotationSet();
        return (annotationSet == null || annotationSet.isEmpty()) ? false : true;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void clearAnnotations() {
        setSmaliAnnotationSet(null);
    }

    public void setAccessFlags(AccessFlag[] accessFlagArr) {
        setAccessFlagsValue(Modifier.combineValues(accessFlagArr));
    }

    public void setAccessFlags(Iterator<AccessFlag> it) {
        setAccessFlagsValue(AccessFlag.combineAccessFlags(it));
    }

    public StringKey getNameKey() {
        return this.name;
    }

    public String getName() {
        StringKey nameKey = getNameKey();
        if (nameKey != null) {
            return nameKey.getString();
        }
        return null;
    }

    public void setName(StringKey stringKey) {
        this.name = stringKey;
    }

    public void setName(String str) {
        setName(StringKey.create(str));
    }

    public TypeKey getDefining() {
        SmaliDefSet<?> defSet = getDefSet();
        TypeKey defining = defSet != null ? defSet.getDefining() : null;
        return defining == null ? this.defining : defining;
    }

    public void setDefining(TypeKey typeKey) {
        this.defining = typeKey;
    }

    public AnnotationSetKey getAnnotationSetKey() {
        SmaliAnnotationSet annotationSet = getAnnotationSet();
        if (annotationSet != null) {
            return annotationSet.getKey();
        }
        return null;
    }

    public void setAnnotation(Iterator<AnnotationItemKey> it) {
        if (it.hasNext()) {
            getOrCreateSmaliAnnotationSet().addAnnotations(it);
        } else {
            setSmaliAnnotationSet(null);
        }
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void addAnnotation(AnnotationItemKey annotationItemKey) {
        getOrCreateSmaliAnnotationSet().addAnnotation(annotationItemKey);
    }

    public SmaliAnnotationSet getAnnotationSet() {
        return this.annotation;
    }

    public SmaliAnnotationSet getOrCreateSmaliAnnotationSet() {
        SmaliAnnotationSet annotationSet = getAnnotationSet();
        if (annotationSet != null) {
            return annotationSet;
        }
        SmaliAnnotationSet smaliAnnotationSet = new SmaliAnnotationSet();
        setSmaliAnnotationSet(smaliAnnotationSet);
        return smaliAnnotationSet;
    }

    public void setSmaliAnnotationSet(SmaliAnnotationSet smaliAnnotationSet) {
        SmaliAnnotationSet smaliAnnotationSet2 = this.annotation;
        this.annotation = smaliAnnotationSet;
        if (smaliAnnotationSet != null) {
            smaliAnnotationSet.setParent(this);
        }
        if (smaliAnnotationSet2 == null || smaliAnnotationSet2 == smaliAnnotationSet) {
            return;
        }
        smaliAnnotationSet2.setParent(null);
    }

    public boolean hasAnnotation() {
        SmaliAnnotationSet annotationSet = getAnnotationSet();
        return (annotationSet == null || annotationSet.isEmpty()) ? false : true;
    }

    private SmaliDefSet<?> getDefSet() {
        return (SmaliDefSet) getParentInstance(SmaliDefSet.class);
    }

    public SmaliClass getSmaliClass() {
        if (getClass().isInstance(SmaliClass.class)) {
            return (SmaliClass) this;
        }
        return (SmaliClass) getParentInstance(SmaliClass.class);
    }
}
