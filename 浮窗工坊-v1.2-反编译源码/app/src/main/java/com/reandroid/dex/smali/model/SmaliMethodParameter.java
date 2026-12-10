package com.reandroid.dex.smali.model;

import com.reandroid.dex.key.AnnotationItemKey;
import com.reandroid.dex.key.AnnotationSetKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.MethodParameter;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.StringsUtil;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliMethodParameter extends SmaliDebug implements MethodParameter, SmaliRegion {
    private SmaliAnnotationSet annotationSet;
    private StringKey name;
    private final SmaliRegister smaliRegister;

    public SmaliMethodParameter() {
        SmaliRegister smaliRegister = new SmaliRegister();
        smaliRegister.setParameter(true);
        smaliRegister.setNumber(-1);
        this.smaliRegister = smaliRegister;
    }

    @Override // com.reandroid.dex.program.MethodParameter, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public TypeKey getKey() {
        ProtoKey protoKey;
        SmaliMethod smaliMethod = (SmaliMethod) getParentInstance(SmaliMethod.class);
        if (smaliMethod == null || (protoKey = smaliMethod.getProtoKey()) == null) {
            return null;
        }
        int number = getSmaliRegister().getNumber();
        if (!smaliMethod.isStatic()) {
            number--;
        }
        return protoKey.getParameter(protoKey.getParameterIndex(number));
    }

    public SmaliRegister getSmaliRegister() {
        return this.smaliRegister;
    }

    public StringKey getNameKey() {
        return this.name;
    }

    public void setName(StringKey stringKey) {
        this.name = stringKey;
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public String getDebugName() {
        StringKey nameKey = getNameKey();
        if (nameKey != null) {
            return nameKey.getString();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public void setDebugName(String str) {
        if (StringsUtil.isEmpty(str)) {
            str = null;
        }
        setName(str != null ? StringKey.create(str) : null);
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public boolean hasAnnotations() {
        SmaliAnnotationSet smaliAnnotationSet = getSmaliAnnotationSet();
        return (smaliAnnotationSet == null || smaliAnnotationSet.isEmpty()) ? false : true;
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public AnnotationSetKey getAnnotation() {
        SmaliAnnotationSet smaliAnnotationSet = getSmaliAnnotationSet();
        if (smaliAnnotationSet != null) {
            return smaliAnnotationSet.getKey();
        }
        return AnnotationSetKey.empty();
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void setAnnotation(AnnotationSetKey annotationSetKey) {
        if (annotationSetKey == null || annotationSetKey.isEmpty()) {
            setSmaliAnnotationSet(null);
        } else {
            getOrCreateSmaliAnnotationSet().setKey(annotationSetKey);
        }
    }

    @Override // com.reandroid.dex.program.AnnotatedProgram
    public void clearAnnotations() {
        setSmaliAnnotationSet(null);
    }

    public SmaliAnnotationSet getSmaliAnnotationSet() {
        return this.annotationSet;
    }

    public SmaliAnnotationSet getOrCreateSmaliAnnotationSet() {
        SmaliAnnotationSet smaliAnnotationSet = getSmaliAnnotationSet();
        if (smaliAnnotationSet != null) {
            return smaliAnnotationSet;
        }
        SmaliAnnotationSet smaliAnnotationSet2 = new SmaliAnnotationSet();
        setSmaliAnnotationSet(smaliAnnotationSet2);
        return smaliAnnotationSet2;
    }

    public void setSmaliAnnotationSet(SmaliAnnotationSet smaliAnnotationSet) {
        this.annotationSet = smaliAnnotationSet;
        if (smaliAnnotationSet != null) {
            smaliAnnotationSet.setParent(this);
        }
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public int getDefinitionIndex() {
        ProtoKey protoKey;
        SmaliMethod smaliMethod = (SmaliMethod) getParentInstance(SmaliMethod.class);
        if (smaliMethod == null || (protoKey = smaliMethod.getProtoKey()) == null) {
            return -1;
        }
        return getDefinitionIndex(smaliMethod.isStatic(), protoKey);
    }

    public int getDefinitionIndex(boolean z, ProtoKey protoKey) {
        int register = getRegister();
        if (!z) {
            register--;
        }
        return protoKey.getParameterIndex(register);
    }

    @Override // com.reandroid.dex.program.MethodParameter
    public int getRegister() {
        return getSmaliRegister().getNumber();
    }

    public void setRegister(int i) {
        getSmaliRegister().setNumber(i);
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebug, com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.PARAM;
    }

    @Override // com.reandroid.dex.smali.model.SmaliDebug, com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        SmaliDirective smaliDirective = getSmaliDirective();
        smaliDirective.append(smaliWriter);
        getSmaliRegister().append(smaliWriter);
        StringKey nameKey = getNameKey();
        if (nameKey != null) {
            smaliWriter.append(", ");
            nameKey.append(smaliWriter);
        }
        SmaliAnnotationSet smaliAnnotationSet = getSmaliAnnotationSet();
        if (smaliAnnotationSet != null) {
            smaliWriter.indentPlus();
            smaliWriter.newLine();
            smaliAnnotationSet.append(smaliWriter);
            smaliWriter.indentMinus();
            smaliDirective.appendEnd(smaliWriter);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.reandroid.dex.smali.model.SmaliDebug, com.reandroid.dex.smali.model.SmaliCode, com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        super.parse(smaliReader);
        getSmaliRegister().parse(smaliReader);
        validateRegister(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        if (smaliReader.get() == 44) {
            smaliReader.skip(1);
            smaliReader.skipWhitespacesOrComment();
        }
        parseName(smaliReader);
        parseAnnotationSet(smaliReader);
        AnnotationItemKey annotationItemKey = (AnnotationItemKey) getAnnotation().getDuplicate();
        if (annotationItemKey != null) {
            throw new SmaliParseException("Multiple annotation of type: " + annotationItemKey.getType() + "\n", smaliReader);
        }
    }

    private void validateRegister(SmaliReader smaliReader) throws IOException {
        ProtoKey protoKey;
        SmaliRegister smaliRegister = getSmaliRegister();
        if (!smaliRegister.isParameter()) {
            throw new SmaliParseException("Unexpected parameter register type: " + smaliRegister + "\n", smaliReader);
        }
        SmaliParamSet smaliParamSet = (SmaliParamSet) getParentInstance(SmaliParamSet.class);
        if (smaliParamSet != null && smaliParamSet.isDuplicateRegister(this)) {
            throw new SmaliParseException("Duplicate parameter register: " + smaliRegister + "\n", smaliReader);
        }
        SmaliMethod smaliMethod = (SmaliMethod) getParentInstance(SmaliMethod.class);
        if (smaliMethod == null || (protoKey = smaliMethod.getProtoKey()) == null) {
            return;
        }
        boolean isStatic = smaliMethod.isStatic();
        int parameterRegistersCount = protoKey.getParameterRegistersCount();
        if (isStatic) {
            parameterRegistersCount--;
        }
        if (smaliRegister.getNumber() > parameterRegistersCount) {
            throw new SmaliParseException("Register " + smaliRegister + " is larger than the maximum register p" + parameterRegistersCount + " for this method", smaliReader);
        }
        if (getDefinitionIndex(isStatic, protoKey) < 0) {
            int number = smaliRegister.getNumber();
            if (number == 0 && !isStatic) {
                throw new SmaliParseException("Register " + smaliRegister + " is not a parameter register.", smaliReader);
            }
            int i = number - 1;
            if (!isStatic) {
                i = number - 2;
            }
            TypeKey parameter = protoKey.getParameter(protoKey.getParameterIndex(i));
            if (parameter != null && parameter.isWide()) {
                throw new SmaliParseException("Register " + smaliRegister + " is the second half of a wide parameter " + parameter, smaliReader);
            }
            throw new SmaliParseException("Parameter register out of range: " + smaliRegister + "\n", smaliReader);
        }
    }

    private void parseName(SmaliReader smaliReader) throws IOException {
        smaliReader.skipSpaces();
        if (smaliReader.get() == 34) {
            setName(StringKey.read(smaliReader));
        }
    }

    private void parseAnnotationSet(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        if (SmaliDirective.parse(smaliReader, false) != SmaliDirective.ANNOTATION) {
            return;
        }
        int position = smaliReader.position();
        SmaliAnnotationSet smaliAnnotationSet = new SmaliAnnotationSet();
        smaliAnnotationSet.parse(smaliReader);
        smaliReader.skipWhitespacesOrComment();
        if (getSmaliDirective().isEnd(smaliReader)) {
            setSmaliAnnotationSet(smaliAnnotationSet);
            SmaliDirective.parse(smaliReader);
        } else {
            smaliReader.position(position);
        }
    }
}
