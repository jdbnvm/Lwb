package com.reandroid.dex.dalvik;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.common.AnnotationVisibility;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.key.AnnotationElementKey;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.ArrayKey;
import com.reandroid.dex.key.ArrayValueKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.KeyList;
import com.reandroid.dex.key.NullValueKey;
import com.reandroid.dex.key.PrimitiveKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.AccessibleItem;
import com.reandroid.dex.program.AnnotatedProgram;
import com.reandroid.dex.program.MethodParameter;
import com.reandroid.dex.program.MethodProgram;
import com.reandroid.utils.NumbersUtil;
import java.lang.annotation.ElementType;

/* loaded from: classes2.dex */
public class DalvikMethodParameters extends DalvikAnnotation {
    private static final int ACCESS_FLAGS_MASK = (AccessFlag.FINAL.getValue() | AccessFlag.MANDATED.getValue()) | AccessFlag.SYNTHETIC.getValue();

    private DalvikMethodParameters(MethodProgram methodProgram) {
        super(methodProgram, TypeKey.DALVIK_MethodParameters);
    }

    @Override // com.reandroid.dex.dalvik.DalvikAnnotation
    public MethodProgram getAnnotatedProgram() {
        return (MethodProgram) super.getAnnotatedProgram();
    }

    public Data get(int i) {
        return get(getAnnotatedProgram().getParameter(i));
    }

    public Data get(MethodParameter methodParameter) {
        int definitionIndex;
        if (methodParameter != null && (definitionIndex = methodParameter.getDefinitionIndex()) >= 0 && definitionIndex < size()) {
            return new Data(this, methodParameter);
        }
        return null;
    }

    public int getAccessFlags(int i) {
        ArrayValueKey accessFlags = getAccessFlags();
        if (accessFlags != null) {
            return accessFlags.getInt(i);
        }
        return 0;
    }

    public void setAccessFlags(int i, int i2) {
        int i3 = ACCESS_FLAGS_MASK & i2;
        if (i3 == 0) {
            i3 = AccessFlag.SYNTHETIC.getValue();
        }
        ensureSize(i + 1);
        writeValue(Key.DALVIK_accessFlags, getAccessFlags().set(i, (Key) PrimitiveKey.m147of(i3)));
    }

    public String getName(int i) {
        ArrayValueKey names = getNames();
        if (names != null) {
            return names.getString(i);
        }
        return null;
    }

    public void setName(int i, String str) {
        Key create;
        ensureSize(i + 1);
        if (str == null) {
            create = NullValueKey.INSTANCE;
        } else {
            create = StringKey.create(str);
        }
        writeValue(Key.DALVIK_names, getNames().set(i, create));
    }

    public int size() {
        Key readValue = readValue(Key.DALVIK_accessFlags);
        int size = readValue instanceof ArrayKey ? ((ArrayKey) readValue).size() : 0;
        Key readValue2 = readValue(Key.DALVIK_names);
        if (readValue2 instanceof ArrayKey) {
            return NumbersUtil.min(size, ((ArrayKey) readValue2).size());
        }
        return 0;
    }

    public void setSize(int i) {
        KeyList empty;
        KeyList empty2;
        if (i < 0) {
            i = 0;
        }
        Key readValue = readValue(Key.DALVIK_accessFlags);
        if (readValue instanceof ArrayKey) {
            empty = (ArrayKey) readValue;
        } else {
            empty = ArrayValueKey.empty();
        }
        writeValue(Key.DALVIK_accessFlags, empty.setSize(i, (Key) PrimitiveKey.m147of(AccessFlag.SYNTHETIC.getValue())));
        Key readValue2 = readValue(Key.DALVIK_names);
        if (readValue2 instanceof ArrayKey) {
            empty2 = (ArrayKey) readValue2;
        } else {
            empty2 = ArrayValueKey.empty();
        }
        writeValue(Key.DALVIK_names, empty2.setSize(i, (Key) StringKey.EMPTY));
    }

    public void ensureSize(int i) {
        if (i > size()) {
            setSize(i);
        }
    }

    public ArrayValueKey getAccessFlags() {
        return ArrayValueKey.create((ArrayKey<?>) readValue(Key.DALVIK_accessFlags));
    }

    public ArrayValueKey getNames() {
        return ArrayValueKey.create((ArrayKey<?>) readValue(Key.DALVIK_names));
    }

    /* renamed from: of */
    public static DalvikMethodParameters m118of(AnnotatedProgram annotatedProgram) {
        if ((annotatedProgram instanceof MethodProgram) && annotatedProgram.hasAnnotation(TypeKey.DALVIK_MethodParameters)) {
            return new DalvikMethodParameters((MethodProgram) annotatedProgram);
        }
        return null;
    }

    public static DalvikMethodParameters getOrCreate(AnnotatedProgram annotatedProgram) {
        if ((annotatedProgram instanceof MethodProgram) && !annotatedProgram.hasAnnotation(TypeKey.DALVIK_MethodParameters)) {
            int parametersCount = ((MethodProgram) annotatedProgram).getParametersCount();
            annotatedProgram.addAnnotation(AnnotationItemKey.create(AnnotationVisibility.SYSTEM, TypeKey.DALVIK_MethodParameters, AnnotationElementKey.create(Key.DALVIK_accessFlags, ArrayValueKey.empty().setSize(parametersCount, (Key) PrimitiveKey.m147of(AccessFlag.SYNTHETIC.getValue()))), AnnotationElementKey.create(Key.DALVIK_names, ArrayValueKey.empty().setSize(parametersCount, (Key) StringKey.EMPTY))));
        }
        return m118of(annotatedProgram);
    }

    public static class Data implements AccessibleItem {
        private final DalvikMethodParameters dalvikMethodParameters;
        private final MethodParameter methodParameter;

        Data(DalvikMethodParameters dalvikMethodParameters, MethodParameter methodParameter) {
            this.dalvikMethodParameters = dalvikMethodParameters;
            this.methodParameter = methodParameter;
        }

        @Override // com.reandroid.dex.program.AccessibleItem
        public int getAccessFlagsValue() {
            return this.dalvikMethodParameters.getAccessFlags(this.methodParameter.getDefinitionIndex());
        }

        @Override // com.reandroid.dex.program.AccessibleItem
        public void setAccessFlagsValue(int i) {
            this.dalvikMethodParameters.setAccessFlags(this.methodParameter.getDefinitionIndex(), i);
        }

        public String getName() {
            return this.dalvikMethodParameters.getName(this.methodParameter.getDefinitionIndex());
        }

        public void setName(String str) {
            this.dalvikMethodParameters.setName(this.methodParameter.getDefinitionIndex(), str);
        }

        @Override // com.reandroid.dex.program.AccessibleItem
        public ElementType getElementType() {
            return ElementType.PARAMETER;
        }

        public String toString() {
            StringBuilder sb = new StringBuilder();
            sb.append(Modifier.toString(getModifiers()));
            TypeKey key = this.methodParameter.getKey();
            if (key != null) {
                sb.append(key.getSimpleName());
                sb.append(' ');
            }
            sb.append(getName());
            return sb.toString();
        }
    }
}
