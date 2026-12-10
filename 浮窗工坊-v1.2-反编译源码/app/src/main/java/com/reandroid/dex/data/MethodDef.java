package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.common.ArraySupplier;
import com.reandroid.dex.base.UsageMarker;
import com.reandroid.dex.common.Modifier;
import com.reandroid.dex.debug.DebugSequence;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.ins.TryBlock;
import com.reandroid.dex.key.AnnotationGroupKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.ProtoKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.MethodId;
import com.reandroid.dex.p012id.ProtoId;
import com.reandroid.dex.program.MethodProgram;
import com.reandroid.dex.reference.DataItemUle128Reference;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.Smali;
import com.reandroid.dex.smali.model.SmaliMethod;
import com.reandroid.dex.smali.model.SmaliMethodParameter;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.ArraySupplierIterator;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.EmptyIterator;
import java.io.IOException;
import java.lang.annotation.ElementType;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class MethodDef extends Def<MethodId> implements MethodProgram {
    private final DataItemUle128Reference<CodeItem> codeOffset;

    public MethodDef() {
        super(1, SectionType.METHOD_ID);
        DataItemUle128Reference<CodeItem> dataItemUle128Reference = new DataItemUle128Reference<>(SectionType.CODE, UsageMarker.USAGE_DEFINITION);
        this.codeOffset = dataItemUle128Reference;
        addChild(2, dataItemUle128Reference);
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public MethodKey getKey() {
        MethodId id = getId();
        if (id != null) {
            return id.getKey();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.AccessibleProgram, com.reandroid.dex.program.AccessibleItem
    public ElementType getElementType() {
        return ElementType.METHOD;
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public String getName() {
        MethodId id = getId();
        if (id != null) {
            return id.getName();
        }
        return null;
    }

    public void setName(String str) {
        if (ObjectsUtil.equals(getName(), str)) {
            return;
        }
        getId().setName(str);
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public ProtoKey getProtoKey() {
        MethodId id = getId();
        if (id != null) {
            return id.getProto();
        }
        return null;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getParametersCount() {
        MethodId id = getId();
        if (id != null) {
            return id.getParametersCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public MethodParameterDef getParameter(int i) {
        if (i < 0 || i >= getParametersCount()) {
            return null;
        }
        return new MethodParameterDef(this, i);
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public Iterator<MethodParameterDef> getParameters() {
        return ArraySupplierIterator.m182of(new ArraySupplier<MethodParameterDef>() { // from class: com.reandroid.dex.data.MethodDef.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.reandroid.common.ArraySupplier
            public MethodParameterDef get(int i) {
                return MethodDef.this.getParameter(i);
            }

            @Override // com.reandroid.common.CountSupplier
            public int getCount() {
                return MethodDef.this.getParametersCount();
            }
        });
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getRegistersCount() {
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            return codeItem.getRegistersCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getParameterRegistersCount() {
        MethodId id = getId();
        if (id == null) {
            return 0;
        }
        int parameterRegistersCount = id.getParameterRegistersCount();
        return !isStatic() ? parameterRegistersCount + 1 : parameterRegistersCount;
    }

    public boolean hasParameter(int i) {
        return i >= 0 && i < getParametersCount();
    }

    public AnnotationGroupKey getParametersAnnotation() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            return annotationsDirectory.getParameters(this);
        }
        return AnnotationGroupKey.empty();
    }

    public void setParametersAnnotation(AnnotationGroupKey annotationGroupKey) {
        if (annotationGroupKey == null || annotationGroupKey.isBlank()) {
            if (getAnnotationsDirectory() != null) {
                getOrCreateUniqueAnnotationsDirectory().setParameters(this, annotationGroupKey);
                return;
            }
            return;
        }
        getOrCreateUniqueAnnotationsDirectory().setParameters(this, annotationGroupKey);
    }

    @Override // com.reandroid.dex.data.Def
    void onRemove() {
        CodeItem item = this.codeOffset.getItem();
        if (item != null) {
            item.setMethodDef(null);
            this.codeOffset.setItem((DataItemUle128Reference<CodeItem>) null);
        }
        super.onRemove();
    }

    public void removeParameter(int i) {
        MethodParameterDef parameter = getParameter(i);
        if (parameter != null) {
            parameter.onRemoved();
            MethodKey key = getKey();
            if (key == null) {
                return;
            }
            setItem(key.removeParameter(i));
        }
    }

    public void setDebugInfo(DebugInfo debugInfo) {
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            codeItem.setDebugInfo(debugInfo);
        }
    }

    public DebugInfo getDebugInfo() {
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            return codeItem.getDebugInfo();
        }
        return null;
    }

    public DebugInfo getOrCreateDebugInfo() {
        return getOrCreateCodeItem().getOrCreateDebugInfo();
    }

    public DebugSequence getDebugSequence() {
        DebugInfo debugInfo = getDebugInfo();
        if (debugInfo != null) {
            return debugInfo.getDebugSequence();
        }
        return null;
    }

    public DebugSequence getOrCreateDebugSequence() {
        return getOrCreateDebugInfo().getDebugSequence();
    }

    public boolean hasDebugInfo() {
        return getDebugInfo() != null;
    }

    public boolean hasDebugSequence() {
        DebugInfo debugInfo = getDebugInfo();
        if (debugInfo != null) {
            return debugInfo.hasSequence();
        }
        return false;
    }

    public ProtoId getProtoId() {
        MethodId id = getId();
        if (id != null) {
            return id.getProtoId();
        }
        return null;
    }

    public Iterator<Ins> getInstructions() {
        InstructionList instructionList = getInstructionList();
        if (instructionList != null) {
            return instructionList.iterator();
        }
        return EmptyIterator.m187of();
    }

    public Ins getInstruction(int i) {
        InstructionList instructionList = getInstructionList();
        if (instructionList != null) {
            return instructionList.get(i);
        }
        return null;
    }

    public Ins getInstructionAt(int i) {
        InstructionList instructionList = getInstructionList();
        if (instructionList != null) {
            return instructionList.getAtAddress(i);
        }
        return null;
    }

    public int getInstructionsCount() {
        InstructionList instructionList = getInstructionList();
        if (instructionList != null) {
            return instructionList.getCount();
        }
        return 0;
    }

    public InstructionList getOrCreateInstructionList() {
        return getOrCreateCodeItem().getInstructionList();
    }

    public InstructionList getInstructionList() {
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            return codeItem.getInstructionList();
        }
        return null;
    }

    public TryBlock getTryBlock() {
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            return codeItem.getTryBlock();
        }
        return null;
    }

    public TryBlock getOrCreateTryBlock() {
        return getOrCreateCodeItem().getOrCreateTryBlock();
    }

    public CodeItem getOrCreateCodeItem() {
        CodeItem item = this.codeOffset.getItem();
        CodeItem orCreateUniqueItem = this.codeOffset.getOrCreateUniqueItem(this);
        if (item == null) {
            orCreateUniqueItem.setMethodDef(this);
            int parameterRegistersCount = getParameterRegistersCount();
            orCreateUniqueItem.setRegistersCount(parameterRegistersCount);
            orCreateUniqueItem.setParameterRegistersCount(parameterRegistersCount);
        }
        return orCreateUniqueItem;
    }

    public CodeItem getCodeItem() {
        CodeItem item = this.codeOffset.getItem();
        if (item != null) {
            item.setMethodDef(this);
        }
        return item;
    }

    public void clearCode() {
        this.codeOffset.setItem((DataItemUle128Reference<CodeItem>) null);
    }

    public void clearDebug() {
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            codeItem.removeDebugInfo();
        }
    }

    private void linkCodeItem() {
        CodeItem item = this.codeOffset.getItem();
        if (item != null) {
            item.addUniqueUser(this);
            item.setMethodDef(this);
        }
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.base.FixedDexContainer, com.reandroid.arsc.base.BlockContainer, com.reandroid.arsc.base.Block
    public void onReadBytes(BlockReader blockReader) throws IOException {
        super.onReadBytes(blockReader);
        linkCodeItem();
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        MethodKey key = getKey();
        if (key == null) {
            throw new IOException("Null MethodKey");
        }
        smaliWriter.onWriteMethod(key);
        smaliWriter.newLine();
        getSmaliDirective().append(smaliWriter);
        smaliWriter.appendModifiers(getModifiers());
        key.appendDefinition(smaliWriter);
        smaliWriter.indentPlus();
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            codeItem.appendRegistersCount(smaliWriter);
        }
        smaliWriter.appendAll(getParameters(), false);
        getAnnotation().append(smaliWriter);
        if (codeItem != null) {
            codeItem.getInstructionList().append(smaliWriter);
        }
        smaliWriter.indentMinus();
        getSmaliDirective().appendEnd(smaliWriter);
        smaliWriter.setCurrentRegistersTable(null);
    }

    @Override // com.reandroid.dex.data.Def
    public void replaceKeys(Key key, Key key2) {
        super.replaceKeys(key, key2);
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            codeItem.replaceKeys(key, key2);
        }
    }

    @Override // com.reandroid.dex.common.EditableItem
    public void edit() {
        CodeItem item = this.codeOffset.getItem();
        CodeItem uniqueItem = this.codeOffset.getUniqueItem(this);
        if (uniqueItem != null) {
            uniqueItem.setMethodDef(this);
            if (item != uniqueItem) {
                uniqueItem.edit();
                item.getInstructionList().onEditing(uniqueItem.getInstructionList());
            }
            uniqueItem.flattenTryItems();
        }
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.common.EditableItem
    public void editInternal(Block block) {
        edit();
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.common.IdDefinition, com.reandroid.dex.common.IdUsageIterator
    public boolean uses(Key key) {
        MethodKey key2 = getKey();
        if (key.equals(key2)) {
            return false;
        }
        if (key2.uses(key)) {
            return true;
        }
        CodeItem codeItem = getCodeItem();
        return codeItem != null && codeItem.uses(key);
    }

    @Override // com.reandroid.dex.data.Def, com.reandroid.dex.common.IdUsageIterator
    public Iterator<IdItem> usedIds() {
        Iterator<IdItem> usedIds;
        CodeItem codeItem = getCodeItem();
        if (codeItem == null) {
            usedIds = EmptyIterator.m187of();
        } else {
            usedIds = codeItem.usedIds();
        }
        return CombiningIterator.singleOne(getId(), usedIds);
    }

    @Override // com.reandroid.dex.data.Def
    public void merge(Def<?> def) {
        super.merge(def);
        CodeItem codeItem = ((MethodDef) def).getCodeItem();
        if (codeItem != null) {
            this.codeOffset.setKey(codeItem.getKey());
        }
    }

    @Override // com.reandroid.dex.data.Def
    public void fromSmali(Smali smali) {
        SmaliMethod smaliMethod = (SmaliMethod) smali;
        setKey(smaliMethod.getKey());
        setAccessFlagsValue(smaliMethod.getAccessFlagsValue());
        setHiddenApiFlagsValue(smaliMethod.getHiddenApiFlagsValue());
        if (smaliMethod.hasInstructions()) {
            getOrCreateCodeItem().fromSmali(smaliMethod);
        }
        if (smaliMethod.hasAnnotation()) {
            setAnnotation(smaliMethod.getAnnotationSetKey());
        }
        Iterator<SmaliMethodParameter> parameters = smaliMethod.getParameters();
        while (parameters.hasNext()) {
            SmaliMethodParameter next = parameters.next();
            int definitionIndex = next.getDefinitionIndex();
            if (definitionIndex < 0) {
                MethodKey key = smaliMethod.getKey();
                throw new RuntimeException("Parameter out of range, class = " + key.getDeclaring() + ", method = " + key.getName() + key.getType() + "\n" + next);
            }
            getParameter(definitionIndex).fromSmali(next, false);
        }
        setParametersAnnotation(smaliMethod.getParameterAnnotations());
        linkCodeItem();
    }

    @Override // com.reandroid.dex.data.Def
    public SmaliMethod toSmali() {
        SmaliMethod smaliMethod = new SmaliMethod();
        smaliMethod.setKey(getKey());
        smaliMethod.setAccessFlagsValue(getAccessFlagsValue());
        smaliMethod.setHiddenApiFlagsValue(getHiddenApiFlagsValue());
        smaliMethod.setAnnotation(getAnnotation());
        CodeItem codeItem = getCodeItem();
        if (codeItem != null) {
            codeItem.toSmali(smaliMethod);
        }
        return smaliMethod;
    }

    @Override // com.reandroid.dex.smali.SmaliRegion
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.METHOD;
    }

    public String toString() {
        if (isReading()) {
            return getSmaliDirective() + " " + Modifier.toString(getModifiers()) + getKey();
        }
        MethodId id = getId();
        if (id != null) {
            return getSmaliDirective() + " " + Modifier.toString(getModifiers()) + id.toString();
        }
        return getSmaliDirective() + " " + Modifier.toString(getAccessFlags()) + " " + getRelativeIdValue();
    }
}
