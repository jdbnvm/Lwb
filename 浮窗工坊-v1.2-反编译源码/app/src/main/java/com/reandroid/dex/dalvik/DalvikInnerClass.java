package com.reandroid.dex.dalvik;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.NullValueKey;
import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AccessibleItem;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.dex.program.ClassProgram;
import java.lang.annotation.ElementType;

/* loaded from: classes2.dex */
public class DalvikInnerClass extends DalvikAnnotation implements AccessibleItem {
    private DalvikInnerClass(AnnotatedProgram annotatedProgram) {
        super(annotatedProgram, TypeKey.DALVIK_InnerClass);
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public int getAccessFlagsValue() {
        Key readValue = readValue(Key.DALVIK_accessFlags);
        if (readValue instanceof PrimitiveKey) {
            return (int) ((PrimitiveKey) readValue).getValueAsLong();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public void setAccessFlagsValue(int i) {
        writeValue(Key.DALVIK_accessFlags, PrimitiveKey.m147of(i));
    }

    @Override // com.reandroid.dex.program.AccessibleItem
    public ElementType getElementType() {
        return ElementType.TYPE;
    }

    public String getName() {
        Key readValue = readValue(Key.DALVIK_name);
        if (readValue instanceof StringKey) {
            return ((StringKey) readValue).getString();
        }
        return null;
    }

    public boolean hasName() {
        return readValue(Key.DALVIK_name) instanceof StringKey;
    }

    public void setName(String str) {
        writeValue(Key.DALVIK_name, str == null ? NullValueKey.INSTANCE : StringKey.create(str));
    }

    @Override // com.reandroid.dex.dalvik.DalvikAnnotation
    public String toString() {
        return AccessFlag.toString(getAccessFlags()) + getName();
    }

    /* renamed from: of */
    public static DalvikInnerClass m116of(AnnotatedProgram annotatedProgram) {
        if (annotatedProgram.hasAnnotation(TypeKey.DALVIK_InnerClass)) {
            return new DalvikInnerClass(annotatedProgram);
        }
        return null;
    }

    public static DalvikInnerClass getOrCreate(AnnotatedProgram annotatedProgram) {
        Key key;
        int i;
        if (!annotatedProgram.hasAnnotation(TypeKey.DALVIK_InnerClass)) {
            if (annotatedProgram instanceof ClassProgram) {
                ClassProgram classProgram = (ClassProgram) annotatedProgram;
                key = StringKey.create(classProgram.getKey().getSimpleInnerName());
                i = classProgram.getAccessFlagsValue();
            } else {
                key = null;
                i = 0;
            }
            if (key == null) {
                key = NullValueKey.INSTANCE;
            }
            annotatedProgram.addAnnotation(AnnotationItemKey.create(AnnotationVisibility.SYSTEM, TypeKey.DALVIK_InnerClass, AnnotationElementKey.create(Key.DALVIK_accessFlags, PrimitiveKey.m147of(i)), AnnotationElementKey.create(Key.DALVIK_name, key)));
        }
        return m116of(annotatedProgram);
    }
}
