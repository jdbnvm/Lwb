package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.AnnotationGroupKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliReader;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class SmaliParamSet extends SmaliSet<SmaliMethodParameter> {
    public boolean isDuplicateRegister(SmaliMethodParameter smaliMethodParameter) {
        int size = size();
        int register = smaliMethodParameter.getRegister();
        for (int i = 0; i < size; i++) {
            SmaliMethodParameter smaliMethodParameter2 = get(i);
            if (smaliMethodParameter2 != smaliMethodParameter && register == smaliMethodParameter2.getRegister()) {
                return true;
            }
        }
        return false;
    }

    public boolean hasParameterAnnotations() {
        int size = size();
        for (int i = 0; i < size; i++) {
            if (get(i).hasAnnotations()) {
                return true;
            }
        }
        return false;
    }

    public AnnotationGroupKey getParameterAnnotations() {
        return getParameterAnnotations((SmaliMethod) getParentInstance(SmaliMethod.class));
    }

    public AnnotationGroupKey getParameterAnnotations(SmaliMethod smaliMethod) {
        if (isEmpty()) {
            return AnnotationGroupKey.empty();
        }
        if (smaliMethod == null) {
            return AnnotationGroupKey.empty();
        }
        ProtoKey protoKey = smaliMethod.getProtoKey();
        if (protoKey == null || protoKey.getParametersCount() == 0) {
            return AnnotationGroupKey.empty();
        }
        boolean isStatic = smaliMethod.isStatic();
        Iterator<SmaliMethodParameter> it = iterator();
        AnnotationSetKey[] annotationSetKeyArr = null;
        while (it.hasNext()) {
            SmaliMethodParameter next = it.next();
            int definitionIndex = next.getDefinitionIndex(isStatic, protoKey);
            if (definitionIndex < 0) {
                return AnnotationGroupKey.empty();
            }
            AnnotationSetKey annotation = next.getAnnotation();
            if (!annotation.isEmpty()) {
                if (annotationSetKeyArr == null) {
                    annotationSetKeyArr = new AnnotationSetKey[protoKey.getParametersCount()];
                }
                annotationSetKeyArr[definitionIndex] = annotation;
            }
        }
        return AnnotationGroupKey.m128of(annotationSetKeyArr);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.reandroid.dex.smali.model.SmaliSet
    public SmaliMethodParameter createNext(SmaliReader smaliReader) {
        if (SmaliDirective.parse(smaliReader, false) == SmaliDirective.PARAM) {
            return new SmaliMethodParameter();
        }
        return null;
    }
}
