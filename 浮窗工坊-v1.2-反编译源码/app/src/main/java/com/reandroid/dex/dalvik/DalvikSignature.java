package com.reandroid.dex.dalvik;

import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.DalvikSignatureKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.utils.StringsUtil;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class DalvikSignature extends DalvikAnnotation {
    private DalvikSignature(AnnotatedProgram annotatedProgram) {
        super(annotatedProgram, TypeKey.DALVIK_Signature);
    }

    public Iterator<String> values() {
        return getArrayKey().stringValuesIterator();
    }

    public ArrayValueKey getArrayKey() {
        ArrayValueKey arrayValueKey = (ArrayValueKey) getKey().getValue(Key.DALVIK_value);
        return arrayValueKey == null ? ArrayValueKey.empty() : arrayValueKey;
    }

    public void setArrayKey(ArrayValueKey arrayValueKey) {
        setKey(getKey().add(Key.DALVIK_value, arrayValueKey));
    }

    public String getString() {
        return StringsUtil.join(values(), "");
    }

    public DalvikSignatureKey getSignature() {
        return DalvikSignatureKey.parse(getString());
    }

    public void setSignature(DalvikSignatureKey dalvikSignatureKey) {
        if (dalvikSignatureKey != null) {
            setArrayKey(dalvikSignatureKey.toStringValues());
        }
    }

    public void replace(TypeKey typeKey, TypeKey typeKey2) {
        DalvikSignatureKey signature = getSignature();
        if (signature != null) {
            setSignature(signature.replaceKey((Key) typeKey, (Key) typeKey2));
        }
    }

    @Override // com.reandroid.dex.dalvik.DalvikAnnotation
    public String toString() {
        return getString();
    }

    /* renamed from: of */
    public static DalvikSignature m119of(AnnotatedProgram annotatedProgram) {
        if (annotatedProgram.hasAnnotation(TypeKey.DALVIK_Signature)) {
            return new DalvikSignature(annotatedProgram);
        }
        return null;
    }

    public static DalvikSignature getOrCreate(AnnotatedProgram annotatedProgram) {
        if (!annotatedProgram.hasAnnotation(TypeKey.DALVIK_Signature)) {
            annotatedProgram.addAnnotation(AnnotationItemKey.create(AnnotationVisibility.SYSTEM, TypeKey.DALVIK_Signature, AnnotationElementKey.create(Key.DALVIK_value, ArrayValueKey.empty())));
        }
        return m119of(annotatedProgram);
    }

    public static DalvikSignatureKey getSignature(AnnotatedProgram annotatedProgram) {
        DalvikSignature m119of = m119of(annotatedProgram);
        if (m119of != null) {
            return m119of.getSignature();
        }
        return null;
    }
}
