package com.reandroid.dex.data;

import com.reandroid.dex.common.DefIndex;
import com.reandroid.dex.dalvik.DalvikSignature;
import com.reandroid.dex.debug.DebugParameterBlock;
import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.DalvikSignatureKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.ParameterisedTypeKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.ProtoId;
import com.reandroid.dex.p012id.TypeId;
import com.reandroid.dex.program.MethodParameter;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliMethodParameter;
import com.reandroid.utils.StringsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class MethodParameterDef implements DefIndex, MethodParameter, SmaliRegion {
    private final int index;
    private final MethodDef methodDef;

    public MethodParameterDef(MethodDef methodDef, int i) {
        this.methodDef = methodDef;
        this.index = i;
    }

    @Override // com.reandroid.dex.common.DefIndex
    public TypeKey getKey() {
        TypeId typeId = getTypeId();
        if (typeId != null) {
            return typeId.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationSetKey getAnnotation() {
        AnnotationsDirectory annotationsDirectory = getMethodDef().getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.getParameter(this);
        }
        return AnnotationSetKey.empty();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void setAnnotation(AnnotationSetKey annotationSetKey) {
        MethodDef methodDef = getMethodDef();
        if (annotationSetKey == null || annotationSetKey.isEmpty()) {
            AnnotationsDirectory annotationsDirectory = methodDef.getAnnotationsDirectory();
            if (annotationsDirectory == null || !annotationsDirectory.contains(this)) {
                return;
            }
            methodDef.getOrCreateUniqueAnnotationsDirectory().put(this, null);
            return;
        }
        methodDef.getOrCreateUniqueAnnotationsDirectory().put(this, annotationSetKey);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void clearAnnotations() {
        setAnnotation(AnnotationSetKey.empty());
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotations() {
        AnnotationsDirectory annotationsDirectory = getMethodDef().getAnnotationsDirectory();
        return annotationsDirectory != null && annotationsDirectory.contains(this);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationItemKey getAnnotation(TypeKey typeKey) {
        AnnotationsDirectory annotationsDirectory = getMethodDef().getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.getAnnotation(this, typeKey);
        }
        return null;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public Key getAnnotationValue(TypeKey typeKey, String str) {
        AnnotationsDirectory annotationsDirectory = getMethodDef().getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.getAnnotationValue(this, typeKey, str);
        }
        return null;
    }

    public void onRemoved() {
        clearAnnotations();
        clearDebugParameter();
    }

    private TypeId getTypeId() {
        ProtoId protoId = getMethodDef().getProtoId();
        if (protoId != null) {
            return protoId.getParameter(getDefinitionIndex());
        }
        return null;
    }

    public MethodDef getMethodDef() {
        return this.methodDef;
    }

    @Override // com.reandroid.dex.common.DefIndex
    public int getDefinitionIndex() {
        return this.index;
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public int getRegister() {
        MethodDef methodDef = getMethodDef();
        return (!methodDef.isStatic() ? 1 : 0) + methodDef.getProtoKey().getRegister(getDefinitionIndex());
    }

    public void clearDebugParameter() {
        DebugInfo debugInfo = getMethodDef().getDebugInfo();
        if (debugInfo != null) {
            debugInfo.removeDebugParameter(getDefinitionIndex());
        }
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public String getDebugName() {
        DebugParameterBlock debugParameter = getDebugParameter();
        if (debugParameter != null) {
            return debugParameter.getName();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public void setDebugName(String str) {
        if (StringsUtil.isEmpty(str)) {
            str = null;
        }
        MethodDef methodDef = getMethodDef();
        DebugInfo debugInfo = methodDef.getDebugInfo();
        if (debugInfo == null) {
            if (str == null) {
                return;
            } else {
                debugInfo = methodDef.getOrCreateDebugInfo();
            }
        }
        if (str == null) {
            debugInfo.removeDebugParameter(getDefinitionIndex());
        } else {
            debugInfo.getOrCreateDebugParameter(getDefinitionIndex()).setName(str);
        }
    }

    public DebugParameterBlock getDebugParameter() {
        DebugInfo debugInfo = getMethodDef().getDebugInfo();
        if (debugInfo != null) {
            return debugInfo.getDebugParameter(getDefinitionIndex());
        }
        return null;
    }

    public void fromSmali(SmaliMethodParameter smaliMethodParameter) {
        fromSmali(smaliMethodParameter, true);
    }

    public void fromSmali(SmaliMethodParameter smaliMethodParameter, boolean z) {
        if (z && smaliMethodParameter.hasAnnotations()) {
            setAnnotation(smaliMethodParameter.getAnnotation());
        }
        setDebugName(smaliMethodParameter.getDebugName());
    }

    public ParameterisedTypeKey getParameterisedTypeKey() {
        DalvikSignatureKey signature;
        ParameterisedTypeKey protoParameter;
        DalvikSignature m119of = DalvikSignature.m119of(getMethodDef());
        if (m119of == null || (signature = m119of.getSignature()) == null || (protoParameter = signature.getProtoParameter(getDefinitionIndex())) == null || !protoParameter.isParametrisedType()) {
            return null;
        }
        return protoParameter;
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        DebugParameterBlock debugParameter = getDebugParameter();
        boolean z = (debugParameter == null || debugParameter.getNameId() == null) ? false : true;
        AnnotationSetKey annotation = getAnnotation();
        boolean isEmpty = annotation.isEmpty();
        if (z || !isEmpty) {
            smaliWriter.newLine();
            getSmaliDirective().append(smaliWriter);
            smaliWriter.append('p');
            smaliWriter.appendInteger(getRegister());
            if (z) {
                debugParameter.append(smaliWriter);
            }
            ParameterisedTypeKey parameterisedTypeKey = getParameterisedTypeKey();
            if (parameterisedTypeKey != null) {
                smaliWriter.appendComment(parameterisedTypeKey.getComment());
            } else {
                smaliWriter.appendComment(getKey().getTypeName());
            }
            if (isEmpty) {
                return;
            }
            smaliWriter.indentPlus();
            smaliWriter.appendAllWithDoubleNewLine(annotation.iterator());
            smaliWriter.indentMinus();
            getSmaliDirective().appendEnd(smaliWriter);
        }
    }

    public int hashCode() {
        return (this.methodDef.hashCode() * 31) + this.index;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            MethodParameterDef methodParameterDef = (MethodParameterDef) obj;
            if (this.index == methodParameterDef.index && getMethodDef() == methodParameterDef.getMethodDef()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.PARAM;
    }

    public String toString() {
        return SmaliWriter.toStringSafe(this);
    }
}
