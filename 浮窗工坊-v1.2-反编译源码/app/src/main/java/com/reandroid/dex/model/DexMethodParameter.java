package com.reandroid.dex.model;

import com.reandroid.dex.data.MethodParameterDef;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.MethodParameter;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DexMethodParameter extends Dex implements AnnotatedDex, MethodParameter {
    private final DexMethod dexMethod;
    private final MethodParameterDef parameterDef;

    public DexMethodParameter(DexMethod dexMethod, MethodParameterDef methodParameterDef) {
        this.dexMethod = dexMethod;
        this.parameterDef = methodParameterDef;
    }

    @Override // com.reandroid.dex.model.AnnotatedDex, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public TypeKey getKey() {
        return getProgramElement().getKey();
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public String getDebugName() {
        return getProgramElement().getDebugName();
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public void setDebugName(String str) {
        getProgramElement().setDebugName(str);
    }

    public TypeKey getType() {
        return getKey();
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public int getDefinitionIndex() {
        return getProgramElement().getDefinitionIndex();
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public int getRegister() {
        return getProgramElement().getRegister();
    }

    public DexMethod getDexMethod() {
        return this.dexMethod;
    }

    @Override // com.reandroid.dex.model.Dex
    public boolean uses(Key key) {
        if (ObjectsUtil.equals(getType(), key)) {
            return true;
        }
        return getAnnotation().uses(key);
    }

    @Override // com.reandroid.dex.model.Dex
    public DexClassRepository getClassRepository() {
        return getDexMethod().getClassRepository();
    }

    @Override // com.reandroid.dex.model.Dex
    public void removeSelf() {
        getDexMethod().removeParameter(getDefinitionIndex());
    }

    @Override // com.reandroid.dex.model.Dex
    public boolean isRemoved() {
        DexMethod dexMethod = getDexMethod();
        return dexMethod.isRemoved() || !dexMethod.hasParameter(getDefinitionIndex());
    }

    @Override // com.reandroid.dex.model.AnnotatedDex
    public MethodParameterDef getProgramElement() {
        return this.parameterDef;
    }

    @Override // com.reandroid.dex.model.Dex, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getProgramElement().append(smaliWriter);
    }

    public static DexMethodParameter create(DexMethod dexMethod, MethodParameterDef methodParameterDef) {
        if (dexMethod == null || methodParameterDef == null) {
            return null;
        }
        return new DexMethodParameter(dexMethod, methodParameterDef);
    }
}
