package com.reandroid.dex.model;

import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.ProgramKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.ProgramElement;

/* loaded from: classes2.dex */
public interface AnnotatedDex extends ProgramElement {
    ProgramElement getProgramElement();

    @Override // com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    default ProgramKey getKey() {
        return getProgramElement().getKey();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    default AnnotationSetKey getAnnotation() {
        return getProgramElement().getAnnotation();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    default void setAnnotation(AnnotationSetKey annotationSetKey) {
        getProgramElement().setAnnotation(annotationSetKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    default AnnotationItemKey getAnnotation(TypeKey typeKey) {
        return getProgramElement().getAnnotation(typeKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    default Key getAnnotationValue(TypeKey typeKey, String str) {
        return getProgramElement().getAnnotationValue(typeKey, str);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    default boolean hasAnnotations() {
        return getProgramElement().hasAnnotations();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    default void clearAnnotations() {
        getProgramElement().clearAnnotations();
    }
}
