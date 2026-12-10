package com.reandroid.dex.model;

import androidx.core.internal.view.SupportMenu;
import com.reandroid.arsc.base.BlockRefresh;
import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.arsc.item.LongReference;
import com.reandroid.dex.common.Register;
import com.reandroid.dex.common.RegisterFormat;
import com.reandroid.dex.common.RegisterType;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.debug.DebugElementBlock;
import com.reandroid.dex.debug.DebugElementType;
import com.reandroid.dex.debug.DebugLineNumberBlock;
import com.reandroid.dex.ins.ConstNumber;
import com.reandroid.dex.ins.ConstNumberLong;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.ins.InsConstStringJumbo;
import com.reandroid.dex.ins.InsSwitch;
import com.reandroid.dex.ins.InsSwitchPayload;
import com.reandroid.dex.ins.Opcode;
import com.reandroid.dex.ins.RegistersSet;
import com.reandroid.dex.ins.SizeXIns;
import com.reandroid.dex.ins.SwitchEntry;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.FieldId;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.MethodId;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.ProgramType;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.dex.smali.model.SmaliMethod;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import com.reandroid.utils.collection.LinkedIterator;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class DexInstruction extends DexCode implements Instruction {
    private final DexMethod dexMethod;
    private boolean mEdit;
    private Ins mIns;

    @Override // com.reandroid.dex.program.Instruction
    public void addReferencingLabel(Object obj) {
    }

    public DexInstruction(DexMethod dexMethod, Ins ins) {
        this.dexMethod = dexMethod;
        this.mIns = ins;
    }

    public boolean usesRegister(int i) {
        RegistersSet registersSet = getRegistersSet();
        int registersCount = registersSet.getRegistersCount();
        RegisterFormat registerFormat = getRegisterFormat();
        for (int i2 = 0; i2 < registersCount; i2++) {
            int register = registersSet.getRegister(i2);
            if (i == register) {
                return true;
            }
            if (i == register + 1 && registerFormat.isWide(i2)) {
                return true;
            }
        }
        return false;
    }

    public boolean usesRegister(int i, RegisterType registerType) {
        RegisterFormat registerFormat = getOpcode().getRegisterFormat();
        RegistersSet registersSet = getRegistersSet();
        int registersCount = registersSet.getRegistersCount();
        for (int i2 = 0; i2 < registersCount; i2++) {
            if (registerType.m110is(registerFormat.get(i2))) {
                int register = registersSet.getRegister(i2);
                if (i == register) {
                    return true;
                }
                if (i == register + 1 && registerFormat.isWide(i2)) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // com.reandroid.dex.program.Instruction
    public int getAddress() {
        return getIns().getAddress();
    }

    @Override // com.reandroid.dex.program.Instruction
    public int getCodeUnits() {
        return getIns().getCodeUnits();
    }

    public List<Register> getLocalFreeRegisters() {
        return getDexMethod().getLocalFreeRegisters(getIndex());
    }

    public String getString() {
        IdItem idSectionEntry = getIdSectionEntry();
        if (idSectionEntry instanceof StringId) {
            return ((StringId) idSectionEntry).getString();
        }
        return null;
    }

    public void setString(String str) {
        setKey(StringKey.create(str));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public DexInstruction setStringWithJumbo(String str) {
        SizeXIns sizeXIns = (SizeXIns) edit();
        StringId stringId = (StringId) sizeXIns.getOrCreateSectionItem(SectionType.STRING_ID, StringKey.create(str));
        if ((stringId.getIdx() & SupportMenu.CATEGORY_MASK) == 0 || !sizeXIns.m125is(Opcode.CONST_STRING)) {
            sizeXIns.setSectionId(stringId);
            return this;
        }
        int register = ((RegistersSet) sizeXIns).getRegister();
        InsConstStringJumbo insConstStringJumbo = (InsConstStringJumbo) sizeXIns.replace(Opcode.CONST_STRING_JUMBO);
        insConstStringJumbo.setRegister(register);
        insConstStringJumbo.setSectionId(stringId);
        return create(getDexMethod(), insConstStringJumbo);
    }

    public FieldKey getKeyAsField() {
        IdItem idSectionEntry = getIdSectionEntry();
        if (idSectionEntry instanceof FieldId) {
            return ((FieldId) idSectionEntry).getKey();
        }
        return null;
    }

    public MethodKey getKeyAsMethod() {
        IdItem idSectionEntry = getIdSectionEntry();
        if (idSectionEntry instanceof MethodId) {
            return ((MethodId) idSectionEntry).getKey();
        }
        return null;
    }

    public Key getKey() {
        IdItem idSectionEntry = getIdSectionEntry();
        if (idSectionEntry != null) {
            return idSectionEntry.getKey();
        }
        return null;
    }

    public void setKey(Key key) {
        if (getIns() instanceof SizeXIns) {
            ((SizeXIns) edit()).setKey(key);
        }
    }

    public IdItem getIdSectionEntry() {
        Ins ins = getIns();
        if (ins instanceof SizeXIns) {
            return ((SizeXIns) ins).getSectionId();
        }
        return null;
    }

    public RegisterFormat getRegisterFormat() {
        return getOpcode().getRegisterFormat();
    }

    public RegistersSet getRegistersSet() {
        BlockRefresh ins = getIns();
        if (ins instanceof RegistersSet) {
            return (RegistersSet) ins;
        }
        return RegistersSet.NO_REGISTERS;
    }

    public int getRegister(int i) {
        if (i < 0) {
            return -1;
        }
        RegistersSet registersSet = getRegistersSet();
        if (i < registersSet.getRegistersCount()) {
            return registersSet.getRegister(i);
        }
        return -1;
    }

    public int getRegister() {
        return getRegister(0);
    }

    public int getRegistersCount() {
        BlockRefresh ins = getIns();
        if (ins instanceof RegistersSet) {
            return ((RegistersSet) ins).getRegistersCount();
        }
        return 0;
    }

    public void setRegister(int i) {
        setRegister(0, i);
    }

    public void setRegister(int i, int i2) {
        BlockRefresh ins = getIns();
        if (ins instanceof RegistersSet) {
            ensureRegistersCount(i + 1);
            ((RegistersSet) ins).setRegister(i, i2);
        }
    }

    public void setRegisters(RegistersSet registersSet) {
        BlockRefresh ins = getIns();
        if (ins instanceof RegistersSet) {
            RegistersSet registersSet2 = (RegistersSet) ins;
            int registersCount = registersSet.getRegistersCount();
            registersSet2.setRegistersCount(registersCount);
            for (int i = 0; i < registersCount; i++) {
                registersSet2.setRegister(i, registersSet.getRegister(i));
            }
        }
    }

    public void setRegisters(DexInstruction dexInstruction) {
        BlockRefresh ins = dexInstruction.getIns();
        if (ins instanceof RegistersSet) {
            setRegisters((RegistersSet) ins);
        }
    }

    public int[] getRegisters() {
        BlockRefresh ins = getIns();
        if (ins instanceof RegistersSet) {
            return ((RegistersSet) ins).getRegisters();
        }
        return null;
    }

    public void setRegisters(int[] iArr) {
        BlockRefresh ins = getIns();
        if (ins instanceof RegistersSet) {
            ((RegistersSet) ins).setRegisters(iArr);
        }
    }

    public boolean removeRegisterAt(int i) {
        BlockRefresh edit = edit();
        if (edit instanceof RegistersSet) {
            return ((RegistersSet) edit).removeRegisterAt(i);
        }
        return false;
    }

    private void ensureRegistersCount(int i) {
        if (i <= getRegistersCount() || !getOpcode().getRegisterFormat().isOut()) {
            return;
        }
        setRegistersCount(i);
    }

    public void setRegistersCount(int i) {
        if (getIns() instanceof RegistersSet) {
            ((RegistersSet) edit()).setRegistersCount(i);
        }
    }

    /* renamed from: is */
    public boolean m153is(Opcode<?> opcode) {
        return opcode == getOpcode();
    }

    public boolean isConst() {
        Opcode<?> opcode = getOpcode();
        return opcode.isConstNumber() || opcode.isConstString() || opcode == Opcode.CONST_CLASS;
    }

    public boolean isConstString() {
        return getOpcode().isConstString();
    }

    public boolean isConstNumber() {
        return getOpcode().isConstNumber();
    }

    public boolean isConstInteger() {
        return getOpcode().isConstInteger();
    }

    public boolean isConstWide() {
        return getOpcode().isConstWide();
    }

    public boolean isGoto() {
        return getOpcode().isGoto();
    }

    public boolean isIfTest() {
        return getOpcode().isIfTest();
    }

    public boolean isSwitch() {
        return getOpcode().isSwitch();
    }

    public boolean isPayload() {
        return getOpcode().isPayload();
    }

    public boolean isReturn() {
        return getOpcode().isReturn();
    }

    public boolean isThrow() {
        return getOpcode() == Opcode.THROW;
    }

    public boolean isMethodExit() {
        return getOpcode().isMethodExit();
    }

    public boolean isInsBranching() {
        return getOpcode().isInsBranching();
    }

    public boolean isArrayOp() {
        return getOpcode().isArrayOp();
    }

    public boolean isArrayGet() {
        return getOpcode().isArrayGet();
    }

    public boolean isArrayPut() {
        return getOpcode().isArrayPut();
    }

    public boolean isFieldInstanceGet() {
        return getOpcode().isFieldInstanceGet();
    }

    public boolean isFieldInstancePut() {
        return getOpcode().isFieldInstancePut();
    }

    public boolean isFieldInstanceOp() {
        return getOpcode().isFieldInstanceOp();
    }

    public boolean isFieldStaticGet() {
        return getOpcode().isFieldStaticGet();
    }

    public boolean isFieldStaticPut() {
        return getOpcode().isFieldStaticPut();
    }

    public boolean isFieldGet() {
        return getOpcode().isFieldGet();
    }

    public boolean isFieldPut() {
        return getOpcode().isFieldPut();
    }

    public boolean isFieldStaticOp() {
        return getOpcode().isFieldStaticOp();
    }

    public boolean isFieldOp() {
        return getOpcode().isFieldOp();
    }

    public boolean isMethodInvokeVirtual() {
        return getOpcode().isMethodInvokeVirtual();
    }

    public boolean isMethodInvokeSuper() {
        return getOpcode().isMethodInvokeSuper();
    }

    public boolean isMethodInvokeDirect() {
        return getOpcode().isMethodInvokeDirect();
    }

    public boolean isMethodInvokeStatic() {
        return getOpcode().isMethodInvokeStatic();
    }

    public boolean isMethodInvokeInterface() {
        return getOpcode().isMethodInvokeInterface();
    }

    public boolean isMethodInvoke() {
        return getOpcode().isMethodInvoke();
    }

    public boolean isMove() {
        return getOpcode().isMove();
    }

    public boolean isMoveResult() {
        return getOpcode().isMoveResult();
    }

    public boolean hasOutRegisters() {
        return getOpcode().hasOutRegisters();
    }

    public int getTargetAddress() {
        BlockRefresh ins = getIns();
        if (ins instanceof InstructionLabel) {
            return ((InstructionLabel) ins).getTargetAddress();
        }
        return -1;
    }

    public void setTargetAddress(int i) {
        if (getIns() instanceof InstructionLabel) {
            ((InstructionLabel) edit()).setTargetAddress(i);
        }
    }

    public void setTargetInstruction(DexInstruction dexInstruction) {
        if (getIns() instanceof InstructionLabel) {
            InstructionLabel instructionLabel = (InstructionLabel) edit();
            instructionLabel.setTargetAddress(dexInstruction.getAddress());
            instructionLabel.setTargetInstruction(dexInstruction.getIns());
        }
    }

    public IntegerReference getAsIntegerReference() {
        BlockRefresh ins = getIns();
        if (ins instanceof ConstNumber) {
            return (ConstNumber) ins;
        }
        return null;
    }

    public Integer getAsInteger() {
        BlockRefresh ins = getIns();
        if (ins instanceof IntegerReference) {
            return Integer.valueOf(((IntegerReference) ins).get());
        }
        return null;
    }

    public Long getAsLong() {
        BlockRefresh ins = getIns();
        if (ins instanceof LongReference) {
            return Long.valueOf(((LongReference) ins).getLong());
        }
        return null;
    }

    public Object getAsConstValue() {
        return getAsConstValue(null);
    }

    public Object getAsConstValue(TypeKey typeKey) {
        if (m153is(Opcode.CONST_CLASS)) {
            return getKey();
        }
        if (isConstString()) {
            if (typeKey == null || !typeKey.isPrimitive()) {
                return getString();
            }
            return null;
        }
        if (isConstWide()) {
            long longValue = getAsLong().longValue();
            if (typeKey == null || TypeKey.TYPE_J.equals(typeKey)) {
                return Long.valueOf(longValue);
            }
            if (TypeKey.TYPE_D.equals(typeKey)) {
                return Double.valueOf(Double.longBitsToDouble(longValue));
            }
            return getAsConstNumberValue(typeKey, longValue);
        }
        if (isConstInteger()) {
            int intValue = getAsInteger().intValue();
            if (typeKey == null || TypeKey.TYPE_I.equals(typeKey)) {
                return Integer.valueOf(intValue);
            }
            if (TypeKey.TYPE_F.equals(typeKey)) {
                return Float.valueOf(Float.intBitsToFloat(intValue));
            }
            return getAsConstNumberValue(typeKey, intValue);
        }
        m153is(Opcode.ARRAY_PAYLOAD);
        return null;
    }

    private Object getAsConstNumberValue(TypeKey typeKey, long j) {
        if (typeKey == null) {
            return Long.valueOf(j);
        }
        if (TypeKey.TYPE_I.equals(typeKey)) {
            return Integer.valueOf((int) j);
        }
        if (TypeKey.TYPE_B.equals(typeKey)) {
            return Byte.valueOf((byte) j);
        }
        if (TypeKey.TYPE_S.equals(typeKey)) {
            return Short.valueOf((short) j);
        }
        if (TypeKey.TYPE_C.equals(typeKey)) {
            return Character.valueOf((char) j);
        }
        if (TypeKey.TYPE_Z.equals(typeKey)) {
            if (j == 1) {
                return true;
            }
            return j == 0 ? false : null;
        }
        if (typeKey.isPrimitive()) {
            return Long.valueOf(j);
        }
        typeKey.isPrimitive();
        return null;
    }

    public void setAsInteger(int i) {
        BlockRefresh edit = edit();
        if (edit instanceof ConstNumber) {
            ((ConstNumber) edit).set(i);
        }
    }

    public void setAsLong(long j) {
        BlockRefresh edit = edit();
        if (edit instanceof ConstNumberLong) {
            ((ConstNumberLong) edit).set(j);
        }
    }

    public boolean trapsCatchAll() {
        return traps(null);
    }

    public boolean traps(TypeKey typeKey) {
        return getCatches(typeKey).hasNext();
    }

    public Iterator<DexCatch> getCatches(final TypeKey typeKey) {
        return FilterIterator.m191of(getCatches(), new Predicate() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean traps;
                traps = ((DexCatch) obj).traps(TypeKey.this);
                return traps;
            }
        });
    }

    public Iterator<DexCatch> getCatches() {
        final int address = getAddress();
        return new IterableIterator<DexTry, DexCatch>(getTries()) { // from class: com.reandroid.dex.model.DexInstruction.1
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<DexCatch> iterator(DexTry dexTry) {
                return dexTry.getCatches(address);
            }
        };
    }

    public Iterator<DexTry> getTries() {
        return getDexMethod().getDexTry(getAddress());
    }

    public DexInstruction replace(Opcode<?> opcode) {
        return create(getDexMethod(), edit().replace(opcode));
    }

    public DexInstruction replace(SmaliInstruction smaliInstruction) {
        DexInstruction replace = replace(smaliInstruction.getOpcode());
        replace.getIns().fromSmali(smaliInstruction);
        return replace;
    }

    public DexInstruction createNext(Opcode<?> opcode) {
        return create(getDexMethod(), edit().createNext(opcode));
    }

    public DexInstruction createNext(boolean z, Opcode<?> opcode) {
        return create(getDexMethod(), edit().createNext(z, opcode));
    }

    public DexInstruction createNext(SmaliInstruction smaliInstruction) {
        DexInstruction createNext = createNext(smaliInstruction.getOpcode());
        createNext.getIns().fromSmali(smaliInstruction);
        return createNext;
    }

    public DexInstruction createPrevious(boolean z, Opcode<?> opcode) {
        return create(getDexMethod(), edit().createPrevious(z, opcode));
    }

    public DexInstruction replaceWithSmali(String str) throws IOException {
        return replaceWithSmali(SmaliReader.m157of(str));
    }

    public DexInstruction replaceWithSmali(SmaliReader smaliReader) throws IOException {
        SmaliInstruction smaliInstruction = new SmaliInstruction();
        smaliInstruction.parse(smaliReader);
        return replace(smaliInstruction);
    }

    public DexInstruction replaceFromSmaliAll(String str) throws IOException {
        return replaceFromSmaliAll(SmaliReader.m157of(str));
    }

    public DexInstruction replaceFromSmaliAll(SmaliReader smaliReader) throws IOException {
        SmaliMethod create = SmaliMethod.create(getDexMethod());
        create.getCodeSet().parse(smaliReader);
        Iterator<SmaliInstruction> instructions = create.getInstructions();
        if (instructions.hasNext()) {
            this = replace(instructions.next());
        }
        while (instructions.hasNext()) {
            this = this.createNext(instructions.next());
        }
        return this;
    }

    public DexInstruction createNextFromSmali(String str) throws IOException {
        return createNextFromSmali(SmaliReader.m157of(str));
    }

    public DexInstruction createNextFromSmali(SmaliReader smaliReader) throws IOException {
        SmaliInstruction smaliInstruction = new SmaliInstruction();
        smaliInstruction.parse(smaliReader);
        Ins createNext = edit().createNext(smaliInstruction.getOpcode());
        createNext.fromSmali(smaliInstruction);
        return create(getDexMethod(), createNext);
    }

    public DexInstruction createNextFromSmaliAll(String str) throws IOException {
        return createNextFromSmaliAll(SmaliReader.m157of(str));
    }

    public DexInstruction createNextFromSmaliAll(SmaliReader smaliReader) throws IOException {
        SmaliMethod create = SmaliMethod.create(getDexMethod());
        create.getCodeSet().parse(smaliReader);
        Iterator<SmaliInstruction> instructions = create.getInstructions();
        while (instructions.hasNext()) {
            this = this.createNext(instructions.next());
        }
        return this;
    }

    public DexInstruction removeSafe() {
        if (!safeToRemove()) {
            return m153is(Opcode.NOP) ? this : replace(Opcode.NOP);
        }
        if (isRemoved()) {
            return null;
        }
        removeSelf();
        return null;
    }

    @Override // com.reandroid.dex.model.Dex
    public void removeSelf() {
        Ins edit = edit();
        InstructionList instructionList = edit.getInstructionList();
        if (instructionList != null) {
            instructionList.remove(edit);
        }
    }

    @Override // com.reandroid.dex.model.Dex
    public boolean isRemoved() {
        Ins ins;
        return getDexMethod().isRemoved() || (ins = getIns()) == null || ins.isRemoved();
    }

    @Override // com.reandroid.dex.program.Instruction
    public Opcode<?> getOpcode() {
        return getIns().getOpcode();
    }

    public Ins getIns() {
        Ins ins = this.mIns;
        if (this.mEdit) {
            return ins;
        }
        DexMethod dexMethod = getDexMethod();
        int editIndex = dexMethod.getEditIndex();
        int index = ins.getIndex();
        if (editIndex >= index) {
            return ins;
        }
        Ins instruction = dexMethod.getDefinition().getInstruction(index);
        this.mIns = instruction;
        this.mEdit = true;
        return instruction;
    }

    public Ins edit() {
        Ins ins = getIns();
        if (this.mEdit) {
            return ins;
        }
        Ins edit = this.mIns.edit();
        if (edit != this.mIns) {
            getDexMethod().setEditIndex(edit.getIndex());
            this.mIns = edit;
            this.mEdit = true;
        }
        return edit;
    }

    public SmaliInstruction toSmali() {
        toString().contains(" Lkr/co/psynet/LiveScoreApplication;->getInstance()Lkr/co/psynet/LiveScoreApplication;");
        return getIns().toSmali();
    }

    @Override // com.reandroid.dex.model.Dex
    public boolean uses(Key key) {
        Key key2 = getKey();
        if (key2 != null) {
            return key2.uses(key);
        }
        return false;
    }

    @Override // com.reandroid.dex.model.DexCode
    public DexMethod getDexMethod() {
        return this.dexMethod;
    }

    public DexDeclaration findDeclaration() {
        DexClassRepository classRepository;
        Key key = getKey();
        if (key == null || (classRepository = getClassRepository()) == null) {
            return null;
        }
        return classRepository.getDexDeclaration(key);
    }

    public DexInstruction getTargetInstruction() {
        return create(getDexMethod(), (Ins) getIns().getTargetInstruction());
    }

    public boolean hasTargetingInstructions() {
        Iterator<InstructionLabel> forcedReferencingLabels = getIns().getForcedReferencingLabels();
        while (forcedReferencingLabels.hasNext()) {
            if (!(forcedReferencingLabels.next() instanceof DebugElementBlock)) {
                return true;
            }
        }
        return false;
    }

    public boolean hasTargetingInstructionsIfOpcode(final Predicate<Opcode<?>> predicate) {
        return FilterIterator.m191of(getIns().getForcedReferencingLabels(Ins.class), new Predicate() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda6
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((Ins) obj).getOpcode());
                return test;
            }
        }).hasNext();
    }

    public Iterator<DexInstruction> getTargetingInstructions() {
        return createAll(getDexMethod(), CollectionUtil.copyOf(getIns().getForcedReferencingLabels(Ins.class)));
    }

    public Iterator<DexInstruction> getTargetingInstructionsIfOpcode(final Predicate<Opcode<?>> predicate) {
        Iterator copyOf = CollectionUtil.copyOf(getIns().getForcedReferencingLabels(Ins.class));
        if (!copyOf.hasNext()) {
            return EmptyIterator.m187of();
        }
        return createAll(getDexMethod(), FilterIterator.m191of(copyOf, new Predicate() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda4
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean test;
                test = predicate.test(((Ins) obj).getOpcode());
                return test;
            }
        }));
    }

    public Iterator<DexInstruction> getTargetSwitchCases() {
        Ins ins = getIns();
        if (!(ins instanceof InsSwitchPayload)) {
            return EmptyIterator.m187of();
        }
        Iterator<T> it = ((InsSwitchPayload) ins).iterator();
        if (!it.hasNext()) {
            return EmptyIterator.m187of();
        }
        return createAll(getDexMethod(), (Iterator) ObjectsUtil.cast(CollectionUtil.copyOfUniqueOf(ComputeIterator.m186of(it, new Function() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda5
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((SwitchEntry) obj).getTargetInstruction();
            }
        }))));
    }

    public DexInstruction getTargetingSwitch() {
        return (DexInstruction) CollectionUtil.getFirst(getTargetingSwitches(null));
    }

    public Iterator<DexInstruction> getTargetingSwitches(final Opcode<? extends InsSwitch> opcode) {
        Iterator forcedReferencingLabels = getIns().getForcedReferencingLabels(SwitchEntry.class);
        if (!forcedReferencingLabels.hasNext()) {
            return EmptyIterator.m187of();
        }
        Iterator m186of = ComputeIterator.m186of(forcedReferencingLabels, new Function() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda11
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((SwitchEntry) obj).getInsSwitch();
            }
        });
        if (opcode != null) {
            m186of = FilterIterator.m191of(m186of, new Predicate() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda1
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return DexInstruction.lambda$getTargetingSwitches$3(Opcode.this, (InsSwitch) obj);
                }
            });
        }
        return createAll(getDexMethod(), CollectionUtil.copyOfUniqueOf(m186of));
    }

    static /* synthetic */ boolean lambda$getTargetingSwitches$3(Opcode opcode, InsSwitch insSwitch) {
        return insSwitch.getOpcode() == opcode;
    }

    public Iterator<DexCatch> getTargetingCatches() {
        final int address = getAddress();
        return new IterableIterator<DexTry, DexCatch>(getDexMethod().getDexTry()) { // from class: com.reandroid.dex.model.DexInstruction.2
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<? extends DexCatch> iterator(DexTry dexTry) {
                return dexTry.getCatchesAt(address);
            }
        };
    }

    public int getLineNumber() {
        if (!getDexMethod().hasDebugSequence()) {
            return 0;
        }
        Integer lineNumber = lineNumber();
        if (lineNumber != null) {
            return lineNumber.intValue();
        }
        DexInstruction previous = getPrevious();
        if (previous != null) {
            return previous.getLineNumber();
        }
        return 0;
    }

    public Integer lineNumber() {
        DebugLineNumberBlock debugLineNumberBlock = (DebugLineNumberBlock) CollectionUtil.getLast(debugLineNumbers());
        if (debugLineNumberBlock != null) {
            return Integer.valueOf(debugLineNumberBlock.getLineNumber());
        }
        return null;
    }

    public boolean hasLineNumber(int i) {
        Iterator<DebugLineNumberBlock> debugLineNumbers = debugLineNumbers();
        while (debugLineNumbers.hasNext()) {
            if (debugLineNumbers.next().getLineNumber() == i) {
                return true;
            }
        }
        return false;
    }

    public Iterator<Integer> getLineNumbers() {
        return ComputeIterator.m186of(debugLineNumbers(), new Function() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return Integer.valueOf(((DebugLineNumberBlock) obj).getLineNumber());
            }
        });
    }

    public void setLineNumber(int i) {
        Ins edit = edit();
        DebugLineNumberBlock debugLineNumberBlock = (DebugLineNumberBlock) CollectionUtil.getLast(debugLineNumbers());
        if (debugLineNumberBlock == null) {
            debugLineNumberBlock = (DebugLineNumberBlock) getDexMethod().getDefinition().getOrCreateDebugSequence().createNext(DebugElementType.LINE_NUMBER);
            debugLineNumberBlock.setTargetAddress(edit.getAddress());
            debugLineNumberBlock.setTargetInstruction(edit);
        }
        debugLineNumberBlock.setLineNumber(i);
    }

    private Iterator<DebugLineNumberBlock> debugLineNumbers() {
        if (getDexMethod().hasDebugSequence()) {
            return getIns().getForcedReferencingLabels(DebugLineNumberBlock.class);
        }
        return EmptyIterator.m187of();
    }

    public boolean safeToRemove() {
        if (isRemoved()) {
            return true;
        }
        if (hasTargetingInstructions()) {
            return false;
        }
        DexInstruction previous = getPrevious();
        if (previous == null || !previous.isIfTest()) {
            return true;
        }
        DexInstruction next = getNext();
        return (next == null || previous.getTargetAddress() == next.getAddress()) ? false : true;
    }

    public DexInstruction getNext() {
        return getDexMethod().getInstruction(getIndex() + 1);
    }

    public Iterator<DexInstruction> getNextInstructions() {
        return LinkedIterator.m196of(this, new Function() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda9
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((DexInstruction) obj).getNext();
            }
        });
    }

    public DexInstruction getPrevious() {
        return getDexMethod().getInstruction(getIndex() - 1);
    }

    public Iterator<DexInstruction> getPreviousInstructions() {
        return LinkedIterator.m196of(this, new Function() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda8
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((DexInstruction) obj).getPrevious();
            }
        });
    }

    public DexInstruction getMoveResult() {
        DexInstruction next;
        if (hasOutRegisters() && (next = getNext()) != null && next.isMoveResult()) {
            return next;
        }
        return null;
    }

    public DexInstruction getPreviousReader(int i) {
        return getPreviousReader(i, CollectionUtil.getAcceptAll());
    }

    public DexInstruction getPreviousReader(int i, final Opcode<?> opcode) {
        return getPreviousReader(i, new Predicate() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda3
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean m153is;
                m153is = ((DexInstruction) obj).m153is(Opcode.this);
                return m153is;
            }
        });
    }

    public DexInstruction getPreviousReader(int i, Predicate<DexInstruction> predicate) {
        for (DexInstruction previous = getPrevious(); previous != null; previous = previous.getPrevious()) {
            Opcode<?> opcode = previous.getOpcode();
            if (opcode.isMove() && previous.getRegister(0) == i) {
                i = previous.getRegister(1);
            } else {
                RegisterFormat registerFormat = opcode.getRegisterFormat();
                int registersCount = previous.getRegistersCount();
                for (int i2 = 0; i2 < registersCount; i2++) {
                    if (i == previous.getRegister(i2) && RegisterType.READ.m110is(registerFormat.get(i2))) {
                        if (predicate.test(previous)) {
                            return previous;
                        }
                        return null;
                    }
                }
            }
        }
        return null;
    }

    public DexInstruction getPreviousSetter(int i) {
        return getPreviousSetter(i, CollectionUtil.getAcceptAll());
    }

    public DexInstruction getPreviousSetter(int i, final Opcode<?> opcode) {
        return getPreviousSetter(i, new Predicate() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda7
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean m153is;
                m153is = ((DexInstruction) obj).m153is(Opcode.this);
                return m153is;
            }
        });
    }

    public DexInstruction getPreviousSetter(int i, Predicate<DexInstruction> predicate) {
        for (DexInstruction previous = getPrevious(); previous != null; previous = previous.getPrevious()) {
            Opcode<?> opcode = previous.getOpcode();
            if (opcode.isMove() && previous.getRegister(0) == i) {
                i = previous.getRegister(1);
            } else {
                RegisterFormat registerFormat = opcode.getRegisterFormat();
                int registersCount = previous.getRegistersCount();
                for (int i2 = 0; i2 < registersCount; i2++) {
                    if (i == previous.getRegister(i2) && RegisterType.WRITE.m110is(registerFormat.get(i2))) {
                        if (predicate.test(previous)) {
                            return previous;
                        }
                        return null;
                    }
                }
            }
        }
        return null;
    }

    public int getIndex() {
        return getIns().getIndex();
    }

    public void moveBackward() {
        int index = getIndex();
        if (index != 0) {
            edit().moveTo(index - 1);
        }
    }

    public void moveForward() {
        int index = getIndex() + 1;
        if (index < getDexMethod().getInstructionsCount()) {
            edit().moveTo(index);
        }
    }

    public void moveTo(int i) {
        edit().moveTo(i);
    }

    public void merge(DexInstruction dexInstruction) {
        getIns().merge(dexInstruction.getIns());
    }

    @Override // com.reandroid.dex.model.DexCode, com.reandroid.dex.model.Dex
    public DexClassRepository getClassRepository() {
        return getDexMethod().getClassRepository();
    }

    @Override // com.reandroid.dex.model.Dex, com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        getIns().append(smaliWriter);
    }

    @Override // com.reandroid.dex.program.ProgramTypeDescriptor
    public ProgramType programType() {
        return ProgramType.DEX;
    }

    @Override // com.reandroid.dex.model.Dex
    public String toString() {
        return getIns().toString();
    }

    public static Iterator<DexInstruction> createAll(final DexMethod dexMethod, Iterator<? extends Ins> it) {
        if (dexMethod == null || !it.hasNext()) {
            return EmptyIterator.m187of();
        }
        return ComputeIterator.m186of(it, new Function() { // from class: com.reandroid.dex.model.DexInstruction$$ExternalSyntheticLambda10
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                DexInstruction create;
                create = DexInstruction.create(DexMethod.this, (Ins) obj);
                return create;
            }
        });
    }

    public static DexInstruction create(DexMethod dexMethod, Ins ins) {
        if (dexMethod == null || ins == null) {
            return null;
        }
        return new DexInstruction(dexMethod, ins);
    }
}
