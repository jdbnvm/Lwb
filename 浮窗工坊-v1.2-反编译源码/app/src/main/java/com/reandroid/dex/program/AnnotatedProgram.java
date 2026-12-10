package com.reandroid.dex.program;

import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public interface AnnotatedProgram {
    void clearAnnotations();

    AnnotationSetKey getAnnotation();

    void setAnnotation(AnnotationSetKey annotationSetKey);

    default void addAnnotation(AnnotationItemKey annotationItemKey) {
        setAnnotation(getAnnotation().add(annotationItemKey));
    }

    default boolean removeAnnotationIf(Predicate<? super AnnotationItemKey> predicate) {
        AnnotationSetKey annotation = getAnnotation();
        AnnotationSetKey removeIf2 = annotation.removeIf2(predicate);
        if (annotation.equals(removeIf2)) {
            return false;
        }
        setAnnotation(removeIf2);
        return true;
    }

    default boolean hasAnnotations() {
        return !getAnnotation().isEmpty();
    }

    default boolean hasAnnotation(TypeKey typeKey) {
        return getAnnotation(typeKey) != null;
    }

    default AnnotationItemKey getAnnotation(TypeKey typeKey) {
        return getAnnotation().get(typeKey);
    }

    default Key getAnnotationValue(TypeKey typeKey, String str) {
        AnnotationItemKey annotation = getAnnotation(typeKey);
        if (annotation != null) {
            return annotation.getValue(str);
        }
        return null;
    }

    default boolean removeAnnotation(TypeKey typeKey) {
        AnnotationSetKey annotation = getAnnotation();
        AnnotationSetKey remove = annotation.remove(typeKey);
        if (annotation.equals(remove)) {
            return false;
        }
        setAnnotation(remove);
        return true;
    }
}
