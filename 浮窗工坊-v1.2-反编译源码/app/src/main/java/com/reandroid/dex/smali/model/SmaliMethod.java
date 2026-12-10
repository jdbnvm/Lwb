package com.reandroid.dex.smali.model;

import com.reandroid.dex.common.AccessFlag;
import com.reandroid.dex.common.HiddenApiFlag;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.key.AnnotationGroupKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.key.TypeListKey;
import com.reandroid.dex.program.MethodProgram;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliParseException;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.SmaliWriterSetting;
import com.reandroid.dex.smali.fix.SmaliGotoFix;
import com.reandroid.utils.ObjectsUtil;
import java.io.IOException;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class SmaliMethod extends SmaliMember implements MethodProgram, RegistersTable {
    private final SmaliCodeSet codeSet;
    private final SmaliParamSet paramSet;
    private ProtoKey protoKey;
    private final SmaliRegistersCount smaliRegistersCount;

    @Override // com.reandroid.dex.common.RegistersTable
    public boolean ensureLocalRegistersCount(int i) {
        return true;
    }

    @Override // com.reandroid.dex.common.RegistersTable
    public void setParameterRegistersCount(int i) {
    }

    @Override // com.reandroid.dex.common.RegistersTable
    public void setRegistersCount(int i) {
    }

    public SmaliMethod() {
        SmaliParamSet smaliParamSet = new SmaliParamSet();
        this.paramSet = smaliParamSet;
        SmaliRegistersCount smaliRegistersCount = new SmaliRegistersCount();
        this.smaliRegistersCount = smaliRegistersCount;
        SmaliCodeSet smaliCodeSet = new SmaliCodeSet();
        this.codeSet = smaliCodeSet;
        smaliParamSet.setParent(this);
        smaliRegistersCount.setParent(this);
        smaliCodeSet.setParent(this);
    }

    @Override // com.reandroid.dex.smali.model.SmaliMember, com.reandroid.dex.smali.model.SmaliDef, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public MethodKey getKey() {
        TypeKey defining = getDefining();
        if (defining != null) {
            return getKey(defining);
        }
        return null;
    }

    public void setKey(Key key) {
        MethodKey methodKey = (MethodKey) key;
        setName(methodKey.getNameKey());
        setProtoKey(methodKey.getType());
        setDefining(methodKey.getDeclaring());
    }

    public MethodKey getKey(TypeKey typeKey) {
        return MethodKey.create(typeKey, getName(), getProtoKey());
    }

    public boolean hasParameterAnnotations() {
        return getParamSet().hasParameterAnnotations();
    }

    public AnnotationGroupKey getParameterAnnotations() {
        return getParamSet().getParameterAnnotations(this);
    }

    public boolean hasInstructions() {
        return getInstructions().hasNext();
    }

    public Iterator<SmaliInstruction> getInstructions() {
        return getCodeSet().getInstructions();
    }

    public boolean hasDebugElements() {
        return getDebugElements().hasNext();
    }

    public Iterator<SmaliDebugElement> getDebugElements() {
        return getCodeSet().getDebugElements();
    }

    public SmaliRegistersCount getSmaliRegistersCount() {
        return this.smaliRegistersCount;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public ProtoKey getProtoKey() {
        return this.protoKey;
    }

    public void setProtoKey(ProtoKey protoKey) {
        this.protoKey = protoKey;
    }

    public SmaliParamSet getParamSet() {
        return this.paramSet;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getParametersCount() {
        ProtoKey protoKey = getProtoKey();
        if (protoKey != null) {
            return protoKey.getParametersCount();
        }
        return getParamSet().size();
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public SmaliMethodParameter getParameter(int i) {
        return getParamSet().get(i);
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public Iterator<SmaliMethodParameter> getParameters() {
        return getParamSet().iterator();
    }

    public SmaliCodeSet getCodeSet() {
        return this.codeSet;
    }

    public Iterator<SmaliCodeTryItem> getTryItems() {
        return getCodeSet().getTryItems();
    }

    @Override // com.reandroid.dex.smali.model.SmaliDef, com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.METHOD;
    }

    public boolean matches(MethodKey methodKey) {
        if (methodKey == null) {
            return false;
        }
        return matches(methodKey.getName(), methodKey.getParameters(), methodKey.getReturnType());
    }

    public boolean matches(String str, ProtoKey protoKey) {
        TypeKey returnType;
        TypeListKey typeListKey;
        if (protoKey == null) {
            typeListKey = null;
            returnType = null;
        } else {
            TypeListKey parameters = protoKey.getParameters();
            returnType = protoKey.getReturnType();
            typeListKey = parameters;
        }
        return matches(str, typeListKey, returnType);
    }

    public boolean matches(String str, TypeListKey typeListKey, TypeKey typeKey) {
        if (ObjectsUtil.equals(getName(), str)) {
            ProtoKey protoKey = getProtoKey();
            if (typeListKey != null) {
                if (protoKey == null) {
                    if (!typeListKey.isEmpty()) {
                        return false;
                    }
                } else if (!protoKey.equalsParameters(typeListKey)) {
                    return false;
                }
            }
            if (protoKey != null && typeKey != null) {
                return typeKey.equals(protoKey.getReturnType());
            }
            if (typeKey == null) {
                return true;
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getSmaliDirective().append(smaliWriter);
        Modifier.append(smaliWriter, getModifiers());
        smaliWriter.append((CharSequence) getName());
        getProtoKey().append(smaliWriter);
        smaliWriter.indentPlus();
        if (hasInstructions()) {
            smaliWriter.newLine();
            getSmaliRegistersCount().append(smaliWriter);
        }
        getParamSet().append(smaliWriter);
        if (hasAnnotation()) {
            smaliWriter.newLine();
            getAnnotationSet().append(smaliWriter);
        }
        getCodeSet().append(smaliWriter);
        smaliWriter.indentMinus();
        getSmaliDirective().appendEnd(smaliWriter);
    }

    @Override // com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespacesOrComment();
        SmaliParseException.expect(smaliReader, getSmaliDirective());
        setAccessFlags(AccessFlag.parse(smaliReader));
        setHiddenApiFlagsValue(HiddenApiFlag.parseValues(smaliReader));
        setName(StringKey.readSimpleName(smaliReader, '('));
        parseProto(smaliReader);
        if (smaliReader.checkInterned(getKey())) {
            throw new IOException(smaliReader.getCurrentOrigin(false) + " Method " + getKey() + " has already been interned");
        }
        smaliReader.skipWhitespacesOrComment();
        while (parseNoneCode(smaliReader)) {
            smaliReader.skipWhitespacesOrComment();
        }
        getCodeSet().parse(smaliReader);
        SmaliParseException.expect(smaliReader, getSmaliDirective(), true);
        runFixes(smaliReader);
    }

    private void runFixes(SmaliReader smaliReader) {
        if (smaliReader.isFixGoto()) {
            new SmaliGotoFix(this).apply();
        }
    }

    private boolean parseNoneCode(SmaliReader smaliReader) throws IOException {
        SmaliDirective parse = SmaliDirective.parse(smaliReader, false);
        if (parse == SmaliDirective.LOCALS || parse == SmaliDirective.REGISTERS) {
            getSmaliRegistersCount().parse(smaliReader);
            return true;
        }
        if (parse == SmaliDirective.ANNOTATION) {
            getOrCreateSmaliAnnotationSet().parse(smaliReader);
            return true;
        }
        if (parse != SmaliDirective.PARAM) {
            return false;
        }
        getParamSet().parse(smaliReader);
        return true;
    }

    private void parseProto(SmaliReader smaliReader) throws IOException {
        smaliReader.skipWhitespaces();
        setProtoKey(ProtoKey.read(smaliReader));
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getRegistersCount() {
        return getSmaliRegistersCount().getRegisters();
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getParameterRegistersCount() {
        int i = !isStatic() ? 1 : 0;
        ProtoKey protoKey = getProtoKey();
        return protoKey != null ? i + protoKey.getParameterRegistersCount() : i;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getLocalRegistersCount() {
        return getSmaliRegistersCount().getLocals();
    }

    @Override // com.reandroid.dex.smali.model.Smali
    public String toDebugString() {
        StringBuilder sb = new StringBuilder();
        TypeKey defining = getDefining();
        if (defining != null) {
            sb.append(defining);
            sb.append(", ");
        }
        sb.append("method = ");
        sb.append(getName());
        sb.append(getProtoKey());
        return sb.toString();
    }

    public static SmaliMethod create(MethodProgram methodProgram) {
        SmaliMethod smaliMethod = new SmaliMethod();
        smaliMethod.setKey(methodProgram.getKey());
        smaliMethod.setAccessFlagsValue(methodProgram.getAccessFlagsValue());
        SmaliRegistersCount smaliRegistersCount = smaliMethod.getSmaliRegistersCount();
        smaliRegistersCount.setLocalsMode(true);
        smaliRegistersCount.setValue(methodProgram.getLocalRegistersCount());
        return smaliMethod;
    }

    public static class SmaliRegistersCount extends Smali implements SmaliRegion {
        private SmaliDirective directive = SmaliDirective.LOCALS;
        private int value;

        public int getLocals() {
            int value = getValue();
            return !isLocalsMode() ? value - ((SmaliMethod) getParent(SmaliMethod.class)).getParameterRegistersCount() : value;
        }

        public int getRegisters() {
            int value = getValue();
            return isLocalsMode() ? value + ((SmaliMethod) getParent(SmaliMethod.class)).getParameterRegistersCount() : value;
        }

        public int getValue() {
            return this.value;
        }

        public void setValue(int i) {
            this.value = i;
        }

        public boolean isLocalsMode() {
            return getSmaliDirective() == SmaliDirective.LOCALS;
        }

        public void setLocalsMode(boolean z) {
            int registers;
            SmaliDirective smaliDirective;
            if (z == isLocalsMode()) {
                return;
            }
            if (z) {
                registers = getLocals();
                smaliDirective = SmaliDirective.LOCALS;
            } else {
                registers = getRegisters();
                smaliDirective = SmaliDirective.REGISTERS;
            }
            setDirective(smaliDirective);
            setValue(registers);
        }

        private void setDirective(SmaliDirective smaliDirective) {
            this.directive = smaliDirective;
        }

        @Override // com.reandroid.dex.smali.SmaliParser
        public void parse(SmaliReader smaliReader) throws IOException {
            SmaliDirective parse = SmaliDirective.parse(smaliReader);
            if (parse != SmaliDirective.LOCALS && parse != SmaliDirective.REGISTERS) {
                throw new SmaliParseException("expecting '" + SmaliDirective.LOCALS + "', or '" + SmaliDirective.REGISTERS + "'", smaliReader);
            }
            setDirective(parse);
            smaliReader.skipSpaces();
            setValue(smaliReader.readInteger());
        }

        @Override // com.reandroid.dex.smali.SmaliRegion
        public SmaliDirective getSmaliDirective() {
            return this.directive;
        }

        @Override // com.reandroid.dex.smali.model.Smali, com.reandroid.dex.smali.SmaliFormat
        public void append(SmaliWriter smaliWriter) throws IOException {
            SmaliWriterSetting writerSetting = smaliWriter.getWriterSetting();
            if (writerSetting != null) {
                setLocalsMode(writerSetting.isLocalRegistersCount());
            }
            getSmaliDirective().append(smaliWriter);
            smaliWriter.appendInteger(getValue());
        }
    }
}
