package com.reandroid.dex.dalvik;

import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.NullValueKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.dex.program.ClassProgram;

/* loaded from: classes2.dex */
public class DalvikEnclosingClass extends DalvikEnclosing<TypeKey> {
    private DalvikEnclosingClass(AnnotatedProgram annotatedProgram) {
        super(annotatedProgram, TypeKey.DALVIK_EnclosingClass);
    }

    /* renamed from: of */
    public static DalvikEnclosingClass m114of(AnnotatedProgram annotatedProgram) {
        if (annotatedProgram.hasAnnotation(TypeKey.DALVIK_EnclosingClass)) {
            return new DalvikEnclosingClass(annotatedProgram);
        }
        return null;
    }

    public static DalvikEnclosingClass getOrCreate(AnnotatedProgram annotatedProgram) {
        if (!annotatedProgram.hasAnnotation(TypeKey.DALVIK_EnclosingClass)) {
            Key enclosingClass = annotatedProgram instanceof ClassProgram ? ((ClassProgram) annotatedProgram).getKey().getEnclosingClass() : null;
            if (enclosingClass == null) {
                enclosingClass = NullValueKey.INSTANCE;
            }
            annotatedProgram.addAnnotation(AnnotationItemKey.create(AnnotationVisibility.SYSTEM, TypeKey.DALVIK_EnclosingClass, AnnotationElementKey.create(Key.DALVIK_value, enclosingClass)));
        }
        return m114of(annotatedProgram);
    }
}
