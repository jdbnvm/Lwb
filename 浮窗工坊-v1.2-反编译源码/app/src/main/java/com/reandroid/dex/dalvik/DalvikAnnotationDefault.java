package com.reandroid.dex.dalvik;

import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.dex.program.ClassProgram;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class DalvikAnnotationDefault extends DalvikAnnotation {
    private DalvikAnnotationDefault(ClassProgram classProgram) {
        super(classProgram, TypeKey.DALVIK_AnnotationDefault);
    }

    public Iterator<AnnotationElementKey> values() {
        return getSubAnnotation().iterator();
    }

    public Key getValue(String str) {
        return getSubAnnotation().getValue(str);
    }

    public Key getValue(int i) {
        AnnotationElementKey annotationElementKey = getSubAnnotation().get(i);
        if (annotationElementKey != null) {
            return annotationElementKey.getValue();
        }
        return null;
    }

    public void setValue(String str, Key key) {
        writeValue(Key.DALVIK_value, getSubAnnotation().setValue(str, key));
    }

    public void remove(String str) {
        writeValue(Key.DALVIK_value, getSubAnnotation().remove(str));
    }

    public int size() {
        return getSubAnnotation().size();
    }

    public AnnotationItemKey getSubAnnotation() {
        Key readValue = readValue(Key.DALVIK_value);
        if (!(readValue instanceof AnnotationItemKey)) {
            readValue = AnnotationItemKey.create(null, getAnnotatedProgram().getKey(), new AnnotationElementKey[0]);
            writeValue(Key.DALVIK_value, readValue);
        }
        return (AnnotationItemKey) readValue;
    }

    @Override // com.reandroid.dex.dalvik.DalvikAnnotation
    public ClassProgram getAnnotatedProgram() {
        return (ClassProgram) super.getAnnotatedProgram();
    }

    @Override // com.reandroid.dex.dalvik.DalvikAnnotation
    public String toString() {
        Key readValue = readValue(Key.DALVIK_value);
        if (readValue == null) {
            return "NULL subannotation";
        }
        return readValue.toString();
    }

    /* renamed from: of */
    public static DalvikAnnotationDefault m112of(AnnotatedProgram annotatedProgram) {
        if ((annotatedProgram instanceof ClassProgram) && annotatedProgram.hasAnnotation(TypeKey.DALVIK_AnnotationDefault)) {
            return new DalvikAnnotationDefault((ClassProgram) annotatedProgram);
        }
        return null;
    }

    public static DalvikAnnotationDefault getOrCreate(AnnotatedProgram annotatedProgram) {
        if (!annotatedProgram.hasAnnotation(TypeKey.DALVIK_AnnotationDefault)) {
            if (!(annotatedProgram instanceof ClassProgram)) {
                return null;
            }
            annotatedProgram.addAnnotation(AnnotationItemKey.create(AnnotationVisibility.SYSTEM, TypeKey.DALVIK_AnnotationDefault, AnnotationElementKey.create(Key.DALVIK_value, AnnotationItemKey.create(null, ((ClassProgram) annotatedProgram).getKey(), new AnnotationElementKey[0]))));
        }
        return m112of(annotatedProgram);
    }
}
