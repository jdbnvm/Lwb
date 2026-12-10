package com.reandroid.dex.dalvik;

import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AnnotatedProgram;

/* loaded from: classes2.dex */
public class DalvikAnnotation {
    private final AnnotatedProgram annotatedProgram;
    private final TypeKey annotationType;

    protected DalvikAnnotation(AnnotatedProgram annotatedProgram, TypeKey typeKey) {
        this.annotatedProgram = annotatedProgram;
        this.annotationType = typeKey;
    }

    public AnnotationItemKey getKey() {
        return getAnnotatedProgram().getAnnotation(getAnnotationType());
    }

    public void setKey(AnnotationItemKey annotationItemKey) {
        if (annotationItemKey == null) {
            getAnnotatedProgram().removeAnnotation(getAnnotationType());
        } else {
            if (!getAnnotationType().equals(annotationItemKey.getType())) {
                throw new IllegalArgumentException("Different annotation type: " + getAnnotationType() + ", " + annotationItemKey.getType());
            }
            getAnnotatedProgram().addAnnotation(annotationItemKey);
        }
    }

    public AnnotationItemKey getOrCreateKey() {
        AnnotationItemKey key = getKey();
        if (key != null) {
            return key;
        }
        AnnotationItemKey create = AnnotationItemKey.create(AnnotationVisibility.SYSTEM, getAnnotationType(), new AnnotationElementKey[0]);
        setKey(create);
        return create;
    }

    public TypeKey getAnnotationType() {
        return this.annotationType;
    }

    public AnnotatedProgram getAnnotatedProgram() {
        return this.annotatedProgram;
    }

    public void removeSelf() {
        getAnnotatedProgram().removeAnnotation(getAnnotationType());
    }

    public boolean isRemoved() {
        return !getAnnotatedProgram().hasAnnotation(getAnnotationType());
    }

    Key readValue(String str) {
        AnnotationItemKey key = getKey();
        if (key != null) {
            return key.getValue(str);
        }
        return null;
    }

    void writeValue(String str, Key key) {
        setKey(getOrCreateKey().add(str, key));
    }

    public String toString() {
        AnnotationItemKey key = getKey();
        if (key == null) {
            return "# REMOVED";
        }
        return key.toString();
    }

    /* renamed from: of */
    public static DalvikAnnotation m111of(TypeKey typeKey, AnnotatedProgram annotatedProgram) {
        if (typeKey.equals(TypeKey.DALVIK_EnclosingClass)) {
            return DalvikEnclosingClass.m114of(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_EnclosingMethod)) {
            return DalvikEnclosingMethod.m115of(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_InnerClass)) {
            return DalvikInnerClass.m116of(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_MemberClass)) {
            return DalvikMemberClass.m117of(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_MethodParameters)) {
            return DalvikMethodParameters.m118of(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_Signature)) {
            return DalvikSignature.m119of(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_Throws)) {
            return DalvikThrows.m120of(annotatedProgram);
        }
        return null;
    }

    public static DalvikAnnotation getOrCreate(TypeKey typeKey, AnnotatedProgram annotatedProgram) {
        if (typeKey.equals(TypeKey.DALVIK_AnnotationDefault)) {
            return DalvikAnnotationDefault.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_EnclosingClass)) {
            return DalvikEnclosingClass.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_EnclosingMethod)) {
            return DalvikEnclosingMethod.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_InnerClass)) {
            return DalvikInnerClass.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_MemberClass)) {
            return DalvikMemberClass.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_MethodParameters)) {
            return DalvikMethodParameters.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_Signature)) {
            return DalvikSignature.getOrCreate(annotatedProgram);
        }
        if (typeKey.equals(TypeKey.DALVIK_Throws)) {
            return DalvikThrows.getOrCreate(annotatedProgram);
        }
        return null;
    }
}
