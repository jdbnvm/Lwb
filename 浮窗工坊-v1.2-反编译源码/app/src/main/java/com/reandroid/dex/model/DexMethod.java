package com.reandroid.dex.model;

import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.dex.common.Register;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.data.CodeItem;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.data.MethodParameterDef;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.ins.Opcode;
import com.reandroid.dex.ins.SizeXIns;
import com.reandroid.dex.ins.TryBlock;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.MethodId;
import com.reandroid.dex.program.MethodProgram;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.EmptyList;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.MergingIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DexMethod extends DexDeclaration implements MethodProgram, BlockRefresh {
    private final DexClass dexClass;
    private int mEditIndex;
    private final MethodDef methodDef;

    static /* synthetic */ boolean lambda$getInstructionsWithOpcode$11(Opcode opcode, Opcode opcode2) {
        return opcode2 == opcode;
    }

    static /* synthetic */ boolean lambda$getInstructionsWithOpcode$12(Opcode opcode, Opcode opcode2, Opcode opcode3) {
        return opcode3 == opcode || opcode3 == opcode2;
    }

    public DexMethod(DexClass dexClass, MethodDef methodDef) {
        this.dexClass = dexClass;
        this.methodDef = methodDef;
    }

    public DexMethod getDeclared() {
        DexMethod method;
        DexClass superClass = getDexClass().getSuperClass();
        if (superClass != null && (method = superClass.getMethod(getKey())) != null) {
            return method.getDeclared();
        }
        Iterator<DexClass> interfaceClasses = getDexClass().getInterfaceClasses();
        while (interfaceClasses.hasNext()) {
            DexMethod method2 = interfaceClasses.next().getMethod(getKey());
            if (method2 != null) {
                return method2.getDeclared();
            }
        }
        return this;
    }

    public DexMethod getSuperMethod() {
        return (DexMethod) CollectionUtil.getFirst(getSuperMethods());
    }

    public Iterator<DexMethod> getSuperMethods() {
        final MethodKey key = getKey();
        return ComputeIterator.m186of(getDexClass().getSuperTypes(), new Function() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda4
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                DexMethod declaredMethod;
                declaredMethod = ((DexClass) obj).getDeclaredMethod(MethodKey.this);
                return declaredMethod;
            }
        });
    }

    public Iterator<DexMethod> getOverriding() {
        return CombiningIterator.two(getExtending(), getImplementations());
    }

    public DexMethod getBridgingMethod() {
        MethodKey bridging = getBridging();
        if (bridging != null) {
            return getDexClass().getDeclaredMethod(bridging);
        }
        return null;
    }

    public MethodKey getBridging() {
        DexInstruction dexInstruction;
        if (!isBridge() || (dexInstruction = (DexInstruction) CollectionUtil.getSingle(FilterIterator.m191of(getInstructions(), new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda5
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getBridging$1((DexInstruction) obj);
            }
        }))) == null) {
            return null;
        }
        MethodKey key = getKey();
        MethodKey methodKey = (MethodKey) dexInstruction.getKey();
        if (equalsForBridging(key, methodKey)) {
            return methodKey;
        }
        return null;
    }

    static /* synthetic */ boolean lambda$getBridging$1(DexInstruction dexInstruction) {
        return dexInstruction.m153is(Opcode.INVOKE_VIRTUAL) || dexInstruction.m153is(Opcode.INVOKE_VIRTUAL_RANGE);
    }

    public MethodKey getBridge() {
        DexMethod bridgeMethod = getBridgeMethod();
        if (bridgeMethod != null) {
            return bridgeMethod.getKey();
        }
        return null;
    }

    public DexMethod getBridgeMethod() {
        if (isBridge() || !isVirtual()) {
            return null;
        }
        final MethodKey key = getKey();
        return (DexMethod) CollectionUtil.getSingle(FilterIterator.m191of(getDexClass().getVirtualMethods(), new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda10
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getBridgeMethod$2(MethodKey.this, (DexMethod) obj);
            }
        }));
    }

    static /* synthetic */ boolean lambda$getBridgeMethod$2(MethodKey methodKey, DexMethod dexMethod) {
        DexMethod bridgingMethod = dexMethod.getBridgingMethod();
        if (bridgingMethod != null) {
            return methodKey.equals(bridgingMethod.getKey());
        }
        return false;
    }

    private boolean equalsForBridging(MethodKey methodKey, MethodKey methodKey2) {
        int parametersCount;
        if (!methodKey.getDeclaring().equals(methodKey2.getDeclaring()) || methodKey.equals(methodKey2) || (parametersCount = methodKey.getParametersCount()) != methodKey2.getParametersCount()) {
            return false;
        }
        TypeKey returnType = methodKey.getReturnType();
        if (differentPrimitiveForBridging(returnType, methodKey2.getReturnType())) {
            return false;
        }
        boolean isPrimitive = returnType.isPrimitive();
        for (int i = 0; i < parametersCount; i++) {
            TypeKey parameter = methodKey.getParameter(i);
            if (differentPrimitiveForBridging(methodKey.getParameter(i), methodKey2.getParameter(i))) {
                return false;
            }
            if (isPrimitive) {
                isPrimitive = parameter.isPrimitive();
            }
        }
        return !isPrimitive;
    }

    private boolean differentPrimitiveForBridging(TypeKey typeKey, TypeKey typeKey2) {
        if (typeKey.isPrimitive()) {
            return !typeKey.equals(typeKey2);
        }
        return typeKey2.isPrimitive();
    }

    public Iterator<DexMethod> getExtending() {
        return new MergingIterator(ComputeIterator.m186of(getDexClass().getExtending(), new Function() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda7
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexMethod.this.m7815lambda$getExtending$3$comreandroiddexmodelDexMethod((DexClass) obj);
            }
        }));
    }

    /* renamed from: lambda$getExtending$3$com-reandroid-dex-model-DexMethod, reason: not valid java name */
    /* synthetic */ Iterator m7815lambda$getExtending$3$comreandroiddexmodelDexMethod(DexClass dexClass) {
        return dexClass.getExtending(getKey());
    }

    public Iterator<DexMethod> getImplementations() {
        return new MergingIterator(ComputeIterator.m186of(getDexClass().getImplementations(), new Function() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda3
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexMethod.this.m7816lambda$getImplementations$4$comreandroiddexmodelDexMethod((DexClass) obj);
            }
        }));
    }

    /* renamed from: lambda$getImplementations$4$com-reandroid-dex-model-DexMethod, reason: not valid java name */
    /* synthetic */ Iterator m7816lambda$getImplementations$4$comreandroiddexmodelDexMethod(DexClass dexClass) {
        return dexClass.getImplementations(getKey());
    }

    public Iterator<MethodKey> getOverridingKeys() {
        return new MergingIterator(ComputeIterator.m186of(getDexClass().getOverriding(), new Function() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda12
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexMethod.this.m7817lambda$getOverridingKeys$5$comreandroiddexmodelDexMethod((DexClass) obj);
            }
        }));
    }

    /* renamed from: lambda$getOverridingKeys$5$com-reandroid-dex-model-DexMethod, reason: not valid java name */
    /* synthetic */ Iterator m7817lambda$getOverridingKeys$5$comreandroiddexmodelDexMethod(DexClass dexClass) {
        return dexClass.getOverridingKeys(getKey());
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public String getName() {
        return getDefinition().getName();
    }

    public void setName(String str) {
        getDefinition().setName(str);
    }

    public Iterator<DexInstruction> getInstructionsIfKey(final Predicate<? super Key> predicate) {
        return getInstructionsIfIns(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda9
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsIfKey$6(predicate, (Ins) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getInstructionsIfKey$6(Predicate predicate, Ins ins) {
        Key key;
        return (ins instanceof SizeXIns) && (key = ((SizeXIns) ins).getKey()) != null && predicate.test(key);
    }

    public Iterator<DexInstruction> getInstructionsIfMethodKey(final Predicate<? super MethodKey> predicate) {
        return getInstructionsIfIns(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsIfMethodKey$7(predicate, (Ins) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getInstructionsIfMethodKey$7(Predicate predicate, Ins ins) {
        if (ins instanceof SizeXIns) {
            Key key = ((SizeXIns) ins).getKey();
            if (key instanceof MethodKey) {
                return predicate.test((MethodKey) key);
            }
        }
        return false;
    }

    public Iterator<DexInstruction> getInstructionsIfFieldKey(final Predicate<? super FieldKey> predicate) {
        return getInstructionsIfIns(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda8
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsIfFieldKey$8(predicate, (Ins) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getInstructionsIfFieldKey$8(Predicate predicate, Ins ins) {
        if (ins instanceof SizeXIns) {
            Key key = ((SizeXIns) ins).getKey();
            if (key instanceof FieldKey) {
                return predicate.test((FieldKey) key);
            }
        }
        return false;
    }

    public Iterator<DexInstruction> getInstructionsIfTypeKey(final Predicate<? super TypeKey> predicate) {
        return getInstructionsIfIns(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda15
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsIfTypeKey$9(predicate, (Ins) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getInstructionsIfTypeKey$9(Predicate predicate, Ins ins) {
        if (ins instanceof SizeXIns) {
            Key key = ((SizeXIns) ins).getKey();
            if (key instanceof TypeKey) {
                return predicate.test((TypeKey) key);
            }
        }
        return false;
    }

    public Iterator<DexInstruction> getInstructionsIfStringKey(final Predicate<? super StringKey> predicate) {
        return getInstructionsIfIns(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsIfStringKey$10(predicate, (Ins) obj);
            }
        });
    }

    static /* synthetic */ boolean lambda$getInstructionsIfStringKey$10(Predicate predicate, Ins ins) {
        if (ins instanceof SizeXIns) {
            Key key = ((SizeXIns) ins).getKey();
            if (key instanceof StringKey) {
                return predicate.test((StringKey) key);
            }
        }
        return false;
    }

    @Deprecated
    public Iterator<DexInstruction> getInstructions(Opcode<?> opcode) {
        return getInstructionsWithOpcode(opcode);
    }

    public Iterator<DexInstruction> getInstructionsWithOpcode(final Opcode<?> opcode) {
        return getInstructionsIfOpcode(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda6
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsWithOpcode$11(Opcode.this, (Opcode) obj);
            }
        });
    }

    public Iterator<DexInstruction> getInstructionsWithOpcode(final Opcode<?> opcode, final Opcode<?> opcode2) {
        return getInstructionsIfOpcode(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return DexMethod.lambda$getInstructionsWithOpcode$12(Opcode.this, opcode2, (Opcode) obj);
            }
        });
    }

    public Iterator<DexInstruction> getInstructionsIfOpcode(final Predicate<Opcode<?>> predicate) {
        return getInstructionsIfIns(new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda13
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((Ins) obj).getOpcode());
                return test;
            }
        });
    }

    @Deprecated
    public Iterator<DexInstruction> getInstructions(Predicate<? super Ins> predicate) {
        return getInstructionsIfIns(predicate);
    }

    public Iterator<DexInstruction> getInstructionsIfIns(Predicate<? super Ins> predicate) {
        return DexInstruction.createAll(this, FilterIterator.m191of(getDefinition().getInstructions(), predicate));
    }

    public Iterator<DexInstruction> getInstructions() {
        return DexInstruction.createAll(this, getDefinition().getInstructions());
    }

    public DexInstruction getInstructionWithLineNumber(int i) {
        if (!hasDebugSequence()) {
            return null;
        }
        Iterator<DexInstruction> instructions = getInstructions();
        while (instructions.hasNext()) {
            DexInstruction next = instructions.next();
            if (next.hasLineNumber(i)) {
                return next;
            }
        }
        return null;
    }

    public Iterator<DexInstruction> getInstructionsWithLineNumber(final int i) {
        if (hasDebugSequence()) {
            return FilterIterator.m191of(getInstructions(), new Predicate() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda14
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    boolean hasLineNumber;
                    hasLineNumber = ((DexInstruction) obj).hasLineNumber(i);
                    return hasLineNumber;
                }
            });
        }
        return EmptyIterator.m187of();
    }

    int getEditIndex() {
        return this.mEditIndex;
    }

    void setEditIndex(int i) {
        this.mEditIndex = i;
    }

    public void clearCode() {
        getDefinition().clearCode();
    }

    public void clearDebug() {
        getDefinition().clearDebug();
    }

    public Iterator<DexTry> getDexTry() {
        return getDexTry(-1);
    }

    public Iterator<DexTry> getDexTry(int i) {
        TryBlock tryBlock = getDefinition().getTryBlock();
        if (tryBlock == null) {
            return EmptyIterator.m187of();
        }
        return DexTry.create(this, i, tryBlock.getTriesForAddress(i));
    }

    public DexTry createDexTry() {
        return DexTry.create(this, getDefinition().getOrCreateTryBlock().createNext());
    }

    public DexInstruction getInstruction(int i) {
        return create(getDefinition().getInstruction(i));
    }

    public DexInstruction getInstructionAt(int i) {
        return create(getDefinition().getInstructionAt(i));
    }

    public DexInstruction addInstruction(Opcode<?> opcode) {
        return create(getDefinition().getOrCreateInstructionList().createNext(opcode));
    }

    public DexInstruction parseInstruction(String str) throws IOException {
        return parseInstruction(SmaliReader.m157of(str));
    }

    public DexInstruction parseInstruction(SmaliReader smaliReader) throws IOException {
        return parseInstruction(getInstructionsCount(), smaliReader);
    }

    public DexInstruction parseInstruction(int i, SmaliReader smaliReader) throws IOException {
        SmaliInstruction smaliInstruction = new SmaliInstruction();
        smaliInstruction.parse(smaliReader);
        Ins createAt = getDefinition().getOrCreateInstructionList().createAt(i, smaliInstruction.getOpcode());
        createAt.fromSmali(smaliInstruction);
        return create(createAt);
    }

    public DexInstruction createInstruction(int i, Opcode<?> opcode) {
        return create(getDefinition().getOrCreateInstructionList().createAt(i, opcode));
    }

    public int getInstructionsCount() {
        return getDefinition().getInstructionsCount();
    }

    public RegistersTable getRegistersTable() {
        return getDefinition().getCodeItem();
    }

    public RegistersTable getOrCreateRegistersTable() {
        return getDefinition().getOrCreateCodeItem();
    }

    public List<Register> getLocalFreeRegisters(int i) {
        InstructionList instructionList = getInstructionList();
        if (instructionList != null) {
            return instructionList.getLocalFreeRegisters(i);
        }
        return EmptyList.m188of();
    }

    public void ensureLocalRegistersCount(int i) {
        if (i != 0) {
            RegistersTable registersTable = getRegistersTable();
            if (registersTable == null || i > registersTable.getLocalRegistersCount()) {
                getOrCreateRegistersTable().ensureLocalRegistersCount(i);
            }
        }
    }

    public int refreshParameterRegistersCount() {
        RegistersTable registersTable = getRegistersTable();
        if (registersTable == null) {
            return 0;
        }
        int parameterRegistersCount = getKey().getParameterRegistersCount();
        if (!isStatic()) {
            parameterRegistersCount++;
        }
        int localRegistersCount = registersTable.getLocalRegistersCount();
        registersTable.setParameterRegistersCount(parameterRegistersCount);
        registersTable.setRegistersCount(localRegistersCount + parameterRegistersCount);
        return parameterRegistersCount;
    }

    private InstructionList getInstructionList() {
        return getDefinition().getInstructionList();
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getRegistersCount() {
        RegistersTable registersTable = getRegistersTable();
        if (registersTable != null) {
            return registersTable.getRegistersCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getParameterRegistersCount() {
        RegistersTable registersTable = getRegistersTable();
        if (registersTable != null) {
            return registersTable.getParameterRegistersCount();
        }
        return 0;
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getLocalRegistersCount() {
        RegistersTable registersTable = getRegistersTable();
        if (registersTable != null) {
            return registersTable.getLocalRegistersCount();
        }
        return 0;
    }

    public void setParameterRegistersCount(int i) {
        CodeItem orCreateCodeItem = getDefinition().getOrCreateCodeItem();
        if (orCreateCodeItem != null) {
            orCreateCodeItem.setParameterRegistersCount(i);
        }
    }

    public void setLocalRegistersCount(int i) {
        CodeItem orCreateCodeItem = getDefinition().getOrCreateCodeItem();
        if (orCreateCodeItem != null) {
            orCreateCodeItem.setRegistersCount(orCreateCodeItem.getParameterRegistersCount() + i);
        }
    }

    private DexInstruction create(Ins ins) {
        return DexInstruction.create(this, ins);
    }

    @Override // com.reandroid.dex.model.DexDeclaration, com.reandroid.dex.model.AnnotatedDex, com.reandroid.dex.program.ProgramElement, com.reandroid.dex.program.MemberProgram, com.reandroid.dex.common.DefIndex
    public MethodKey getKey() {
        return getId().getKey();
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public MethodId getId() {
        return getDefinition().getId();
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public DexClass getDexClass() {
        return this.dexClass;
    }

    @Override // com.reandroid.dex.model.DexDeclaration
    public MethodDef getDefinition() {
        return this.methodDef;
    }

    public boolean hasDebugInfo() {
        return getDefinition().hasDebugInfo();
    }

    public boolean hasDebugSequence() {
        return getDefinition().hasDebugSequence();
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public int getHiddenApiFlagsValue() {
        return getDefinition().getHiddenApiFlagsValue();
    }

    @Override // com.reandroid.dex.program.MemberProgram
    public void setHiddenApiFlagsValue(int i) {
        getDefinition().setHiddenApiFlagsValue(i);
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public int getParametersCount() {
        return getDefinition().getParametersCount();
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public DexMethodParameter getParameter(int i) {
        return DexMethodParameter.create(this, getDefinition().getParameter(i));
    }

    @Override // com.reandroid.dex.program.MethodProgram
    public Iterator<DexMethodParameter> getParameters() {
        return ComputeIterator.m186of(getDefinition().getParameters(), new Function() { // from class: com.reandroid.dex.model.DexMethod$$ExternalSyntheticLambda11
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return DexMethod.this.m7818lambda$getParameters$15$comreandroiddexmodelDexMethod((MethodParameterDef) obj);
            }
        });
    }

    /* renamed from: lambda$getParameters$15$com-reandroid-dex-model-DexMethod, reason: not valid java name */
    /* synthetic */ DexMethodParameter m7818lambda$getParameters$15$comreandroiddexmodelDexMethod(MethodParameterDef methodParameterDef) {
        return DexMethodParameter.create(this, methodParameterDef);
    }

    public void removeParameter(int i) {
        getDefinition().removeParameter(i);
    }

    public boolean hasParameter(int i) {
        return getDefinition().hasParameter(i);
    }

    @Override // com.reandroid.dex.model.Dex
    public void removeSelf() {
        getDefinition().removeSelf();
    }

    @Override // com.reandroid.arsc.base.BlockRefresh
    public void refresh() {
        if (isRemoved()) {
            return;
        }
        MethodDef definition = getDefinition();
        definition.refresh();
        InstructionList instructionList = definition.getInstructionList();
        if (instructionList != null) {
            instructionList.refresh();
        }
    }

    @Override // com.reandroid.dex.model.Dex, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getDefinition().append(smaliWriter);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return MethodId.equals(true, getId(), ((DexMethod) obj).getId());
    }
}
