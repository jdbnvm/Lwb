package com.reandroid.dex.data;

import com.reandroid.arsc.container.FixedBlockContainer;
import com.reandroid.common.ArraySupplier;
import com.reandroid.dex.base.DexPositionAlign;
import com.reandroid.dex.common.Register;
import com.reandroid.dex.common.RegisterType;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.debug.DebugSequence;
import com.reandroid.dex.ins.ConstNumber;
import com.reandroid.dex.ins.ConstNumberLong;
import com.reandroid.dex.ins.ConstString;
import com.reandroid.dex.ins.ExceptionHandler;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.ins.InsBlockList;
import com.reandroid.dex.ins.InsNop;
import com.reandroid.dex.ins.NullInstruction;
import com.reandroid.dex.ins.Opcode;
import com.reandroid.dex.ins.RegisterReference;
import com.reandroid.dex.ins.RegistersEditor;
import com.reandroid.dex.ins.RegistersIterator;
import com.reandroid.dex.ins.SizeXIns;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.StringKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.p012id.StringId;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliCodeSet;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.dex.smali.model.SmaliMethod;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.collection.ArraySupplierIterator;
import com.reandroid.utils.collection.CollectionUtil;
import com.reandroid.utils.collection.CombiningIterator;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.FilterIterator;
import com.reandroid.utils.collection.IterableIterator;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class InstructionList extends FixedBlockContainer implements Iterable<Ins>, SmaliFormat {
    private final DexPositionAlign blockAlign;
    private final CodeItem codeItem;
    private final InsBlockList insBlockList;

    public InstructionList(CodeItem codeItem) {
        super(2);
        this.codeItem = codeItem;
        DexPositionAlign dexPositionAlign = new DexPositionAlign();
        InsBlockList insBlockList = new InsBlockList(dexPositionAlign, codeItem.getInstructionCodeUnitsReference(), codeItem.getInstructionOutsReference(), codeItem.getExternalLabels());
        this.insBlockList = insBlockList;
        this.blockAlign = dexPositionAlign;
        addChild(0, insBlockList);
        addChild(1, dexPositionAlign);
    }

    public RegistersEditor editRegisters() {
        return RegistersEditor.fromIns(getCodeItem(), iterator());
    }

    public MethodDef getMethodDef() {
        return getCodeItem().getMethodDef();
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

    public DebugInfo getDebugInfo() {
        return getCodeItem().getDebugInfo();
    }

    public DebugInfo getOrCreateDebugInfo() {
        return getCodeItem().getOrCreateDebugInfo();
    }

    public CodeItem getCodeItem() {
        return this.codeItem;
    }

    public RegistersTable getRegistersTable() {
        return getCodeItem();
    }

    public void addLocalRegisters(int i) {
        addLocalRegisters(false, i);
    }

    public void addLocalRegisters(boolean z, int i) {
        RegistersTable registersTable = getRegistersTable();
        Iterator<RegistersIterator> registersIterators = getRegistersIterators();
        while (registersIterators.hasNext()) {
            RegistersIterator next = registersIterators.next();
            int size = next.isRange() ? 1 : next.size();
            for (int i2 = 0; i2 < size; i2++) {
                RegisterReference mo7821get = next.mo7821get(i2);
                if (z || mo7821get.isParameter()) {
                    mo7821get.setRegisterValue(mo7821get.getValue() + i);
                }
            }
        }
        registersTable.setRegistersCount(registersTable.getRegistersCount() + i);
    }

    public boolean canAddLocalRegisters(int i) {
        if (getRegistersTable().getRegistersCount() + i < 15) {
            return true;
        }
        Iterator<RegistersIterator> registersIterators = getRegistersIterators();
        while (registersIterators.hasNext()) {
            RegistersIterator next = registersIterators.next();
            int size = next.isRange() ? 1 : next.size();
            for (int i2 = 0; i2 < size; i2++) {
                RegisterReference mo7821get = next.mo7821get(i2);
                if (mo7821get.isParameter() && mo7821get.getValue() + i > mo7821get.getLimit()) {
                    return false;
                }
            }
        }
        return true;
    }

    public List<Register> getLocalFreeRegisters(final int i) {
        final RegistersTable registersTable = getRegistersTable();
        final int localRegistersCount = registersTable.getLocalRegistersCount();
        List<Register> uniqueList = CollectionUtil.toUniqueList(FilterIterator.m191of(new ArraySupplierIterator(new ArraySupplier<Register>() { // from class: com.reandroid.dex.data.InstructionList.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.reandroid.common.ArraySupplier
            public Register get(int i2) {
                return new Register(i2, false, registersTable);
            }

            @Override // com.reandroid.common.CountSupplier
            public int getCount() {
                return localRegistersCount;
            }
        }), new Predicate() { // from class: com.reandroid.dex.data.InstructionList$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return InstructionList.this.m123x442b3ca2(localRegistersCount, i, (Register) obj);
            }
        }));
        uniqueList.sort(CompareUtil.getComparableComparator());
        return uniqueList;
    }

    /* renamed from: lambda$getLocalFreeRegisters$0$com-reandroid-dex-data-InstructionList */
    /* synthetic */ boolean m123x442b3ca2(int i, int i2, Register register) {
        int value = register.getValue();
        return value < i && isFreeRegister(value, i2);
    }

    public boolean isFreeRegister(int i, int i2) {
        Iterator<RegistersIterator> registersIterators = getRegistersIterators(i2);
        while (registersIterators.hasNext()) {
            Iterator<RegisterReference> it = registersIterators.next().iterator();
            while (it.hasNext()) {
                RegisterReference next = it.next();
                if (next.getValue() == i) {
                    return next.getRegisterType() == RegisterType.WRITE;
                }
            }
        }
        return i != getRegistersTable().getLocalRegistersCount();
    }

    private Iterator<RegistersIterator> getRegistersIterators() {
        return getRegistersIterators(0);
    }

    private Iterator<RegistersIterator> getRegistersIterators(int i) {
        return ComputeIterator.m186of(iterator(i), new Function() { // from class: com.reandroid.dex.data.InstructionList$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return InstructionList.lambda$getRegistersIterators$1((Ins) obj);
            }
        });
    }

    static /* synthetic */ RegistersIterator lambda$getRegistersIterators$1(Ins ins) {
        if (ins instanceof SizeXIns) {
            return ((SizeXIns) ins).getRegistersIterator();
        }
        return null;
    }

    public <T1 extends Ins> Iterator<T1> iterator(Opcode<T1> opcode) {
        return iterator(opcode, (Predicate) null);
    }

    public <T1 extends Ins> Iterator<T1> iterator(final Opcode<T1> opcode, final Predicate<? super T1> predicate) {
        return ComputeIterator.m186of(iterator(), new Function() { // from class: com.reandroid.dex.data.InstructionList$$ExternalSyntheticLambda2
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return InstructionList.lambda$iterator$2(Opcode.this, predicate, (Ins) obj);
            }
        });
    }

    static /* synthetic */ Ins lambda$iterator$2(Opcode opcode, Predicate predicate, Ins ins) {
        if (ins == null || ins.getOpcode() != opcode) {
            return null;
        }
        if (predicate == null || predicate.test(ins)) {
            return ins;
        }
        return null;
    }

    @Override // java.lang.Iterable
    public Iterator<Ins> iterator() {
        return getInsBlockList().iterator();
    }

    public Iterator<Ins> clonedIterator() {
        return getInsBlockList().clonedIterator();
    }

    public Iterator<Ins> arrayIterator() {
        return getInsBlockList().arrayIterator();
    }

    public Iterator<Ins> iterator(int i, int i2) {
        return getInsBlockList().iterator(i, i2);
    }

    public Iterator<Ins> iterator(int i) {
        return getInsBlockList().iterator(i, getCount() - i);
    }

    public Iterator<Ins> iteratorByAddress(int i, int i2) {
        Ins atAddress = getAtAddress(i);
        if (atAddress == null) {
            return EmptyIterator.m187of();
        }
        return iterator(atAddress.getIndex(), getAtAddress(i + i2).getIndex() - atAddress.getIndex());
    }

    private InsBlockList getInsBlockList() {
        return this.insBlockList;
    }

    void onEditing(InstructionList instructionList) {
        getInsBlockList().onEditingInternal(instructionList.getInsBlockList());
    }

    public Ins get(int i) {
        return getInsBlockList().get(i);
    }

    public int getCount() {
        return getInsBlockList().size();
    }

    public boolean isEmpty() {
        return getInsBlockList().size() == 0;
    }

    public void add(Ins ins) {
        add(getInsBlockList().size(), ins);
    }

    public void add(int i, Ins ins) {
        add(true, i, ins);
    }

    public void add(boolean z, int i, Ins ins) {
        InsBlockList insBlockList = getInsBlockList();
        insBlockList.unlink();
        Ins ins2 = insBlockList.get(i);
        Object linkLocked = ins2 != null ? insBlockList.linkLocked() : null;
        insBlockList.add(i, ins);
        if (z && ins2 != null) {
            ins2.transferReferenceLabelsTo(ins);
        }
        insBlockList.unlinkLocked(linkLocked);
    }

    public void moveTo(Ins ins, int i) {
        int index = ins.getIndex();
        if (i == index) {
            return;
        }
        if (index < 0) {
            throw new IndexOutOfBoundsException("Removed ins, negative index: " + i);
        }
        if (i < 0) {
            throw new IndexOutOfBoundsException("Negative index: " + i);
        }
        if (i >= getCount()) {
            throw new IndexOutOfBoundsException("Size = " + getCount() + ", " + i);
        }
        InsBlockList insBlockList = getInsBlockList();
        Object linkLocked = insBlockList.linkLocked();
        insBlockList.moveTo(ins, i);
        ins.transferReferenceLabelsTo(get(index));
        insBlockList.unlinkLocked(linkLocked);
    }

    public ConstNumber createConstIntegerAt(int i, int i2, int i3) {
        ConstNumber constNumber;
        if (i2 <= 15 && i3 <= 7 && i3 >= -7) {
            constNumber = (ConstNumber) createAt(i, Opcode.CONST_4);
        } else if (i3 <= 32767 && i3 >= -32767) {
            constNumber = (ConstNumber) createAt(i, Opcode.CONST_16);
        } else if ((65535 & i3) == 0) {
            constNumber = (ConstNumber) createAt(i, Opcode.CONST_HIGH16);
        } else {
            constNumber = (ConstNumber) createAt(i, Opcode.CONST);
        }
        constNumber.setRegister(i2);
        constNumber.set(i3);
        return constNumber;
    }

    public ConstNumberLong createConstLongAt(int i, long j) {
        return createConstLongAt(i, 0, j);
    }

    public ConstNumberLong createConstLongAt(int i, int i2, long j) {
        ConstNumberLong constNumberLong;
        if ((281470681743360L & j) == 0) {
            constNumberLong = (ConstNumberLong) createAt(i, Opcode.CONST_WIDE_HIGH16);
        } else if ((65535 & j) == j) {
            constNumberLong = (ConstNumberLong) createAt(i, Opcode.CONST_WIDE_16);
        } else if ((4294967295L & j) == j) {
            constNumberLong = (ConstNumberLong) createAt(i, Opcode.CONST_WIDE_32);
        } else {
            constNumberLong = (ConstNumberLong) createAt(i, Opcode.CONST_WIDE);
        }
        constNumberLong.setRegister(i2);
        constNumberLong.set(j);
        return constNumberLong;
    }

    public ConstString createStringAt(int i, StringKey stringKey) {
        return createStringAt(i, 0, stringKey);
    }

    public ConstString createStringAt(int i, String str) {
        return createStringAt(i, 0, str);
    }

    public ConstString createStringAt(int i, int i2, String str) {
        return createStringAt(i, i2, StringKey.create(str));
    }

    public ConstString createStringAt(int i, int i2, StringKey stringKey) {
        ConstString constString;
        StringId stringId = (StringId) getCodeItem().getOrCreateSectionItem(SectionType.STRING_ID, stringKey);
        int idx = stringId.getIdx();
        if ((65535 & idx) == idx) {
            constString = (ConstString) createAt(i, Opcode.CONST_STRING);
        } else {
            constString = (ConstString) createAt(i, Opcode.CONST_STRING_JUMBO);
        }
        constString.setRegister(i2);
        constString.setString(stringId);
        return constString;
    }

    public <T1 extends Ins> T1 createAt(int i, Opcode<T1> opcode) {
        return (T1) createAt(true, i, opcode);
    }

    public <T1 extends Ins> T1 createAt(boolean z, int i, Opcode<T1> opcode) {
        if (i == getCount()) {
            return (T1) createNext(opcode);
        }
        T1 newInstance = opcode.newInstance();
        add(z, i, newInstance);
        return newInstance;
    }

    public <T1 extends Ins> T1 createNext(Opcode<T1> opcode) {
        T1 newInstance = opcode.newInstance();
        add(newInstance);
        return newInstance;
    }

    public boolean isLonelyInTryCatch(Ins ins) {
        Iterator referencingLabels = ins.getReferencingLabels(ExceptionHandler.TryStartLabel.class);
        boolean z = false;
        if (!referencingLabels.hasNext()) {
            return false;
        }
        InsBlockList insBlockList = getInsBlockList();
        insBlockList.link(referencingLabels);
        int codeUnits = ins.getCodeUnits();
        while (true) {
            if (!referencingLabels.hasNext()) {
                break;
            }
            if (((ExceptionHandler.TryStartLabel) referencingLabels.next()).getHandler().getCodeUnit() <= codeUnits) {
                z = true;
                break;
            }
        }
        insBlockList.unlink(referencingLabels);
        return z;
    }

    public boolean contains(Ins ins) {
        return getInsBlockList().containsExact(ins);
    }

    public boolean remove(Ins ins) {
        return remove(ins, false);
    }

    public boolean remove(Ins ins, boolean z) {
        InsBlockList insBlockList = getInsBlockList();
        if (!insBlockList.containsExact(ins)) {
            return false;
        }
        Object linkLocked = insBlockList.linkLocked();
        if (!z && isLonelyInTryCatch(ins)) {
            return replaceWithNop(ins) != null;
        }
        Ins ins2 = get(ins.getIndex() + 1);
        if (ins2 == null && ins.hasReferenceLabels()) {
            ins2 = insBlockList.getOrCreateNullInstruction();
        }
        if (ins2 != null) {
            ins.transferReferenceLabelsTo(ins2);
        }
        insBlockList.remove((InsBlockList) ins);
        ins.setParent(null);
        ins.setIndex(-1);
        insBlockList.unlinkLocked(linkLocked);
        return true;
    }

    public InsNop replaceWithNop(Ins ins) {
        return (InsNop) replace(ins, Opcode.NOP);
    }

    public <T1 extends Ins> T1 replace(Ins ins, Opcode<T1> opcode) {
        if (!contains(ins)) {
            return null;
        }
        T1 newInstance = opcode.newInstance();
        replace(ins, newInstance);
        return newInstance;
    }

    public void replace(Ins ins, Ins ins2) {
        if (ins == ins2) {
            return;
        }
        InsBlockList insBlockList = getInsBlockList();
        if (!insBlockList.containsExact(ins)) {
            throw new IllegalArgumentException("Not a member of this instruction list");
        }
        Object linkLocked = insBlockList.linkLocked();
        insBlockList.set(ins.getIndex(), ins2);
        ins.transferReferenceLabelsTo(ins2);
        ins.setParent(null);
        ins.setIndex(-1);
        insBlockList.unlinkLocked(linkLocked);
    }

    @Override // com.reandroid.arsc.container.FixedBlockContainer, com.reandroid.arsc.base.BlockContainer
    protected void onRefreshed() {
        super.onRefreshed();
        getInsBlockList().unlink();
    }

    public int getCodeUnits() {
        return getInsBlockList().getCodeUnits();
    }

    public DexPositionAlign getBlockAlign() {
        return this.blockAlign;
    }

    public Ins getAtAddress(int i) {
        return getInsBlockList().getAtAddress(i);
    }

    public Iterator<InstructionLabel> getCodeLabels() {
        return CombiningIterator.two(getInsBlockList().getLabels(), getCodeItem().getTryBlockLabels());
    }

    public void replaceKeys(Key key, Key key2) {
        Iterator<Ins> it = iterator();
        while (it.hasNext()) {
            it.next().replaceKeys(key, key2);
        }
    }

    public boolean uses(Key key) {
        int count = getCount();
        for (int i = 0; i < count; i++) {
            if (get(i).uses(key)) {
                return true;
            }
        }
        return false;
    }

    public Iterator<IdItem> usedIds() {
        return new IterableIterator<Ins, IdItem>(iterator()) { // from class: com.reandroid.dex.data.InstructionList.2
            @Override // com.reandroid.utils.collection.IterableIterator
            public Iterator<IdItem> iterator(Ins ins) {
                return ins.usedIds();
            }
        };
    }

    public void linkReferenceLabels() {
        getInsBlockList().link();
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        InsBlockList insBlockList = getInsBlockList();
        Object linkLocked = insBlockList.linkLocked();
        smaliWriter.buildLabels(getCodeLabels());
        smaliWriter.setStateWritingInstructions(true);
        Iterator<Ins> it = iterator();
        while (it.hasNext()) {
            Ins next = it.next();
            smaliWriter.newLine();
            next.append(smaliWriter);
        }
        smaliWriter.setStateWritingInstructions(false);
        NullInstruction nullInstruction = getInsBlockList().getNullInstruction();
        if (nullInstruction != null) {
            smaliWriter.newLine();
            nullInstruction.append(smaliWriter);
        }
        insBlockList.unlink(linkLocked, false);
    }

    public void merge(InstructionList instructionList) {
        getInsBlockList().merge(instructionList.getInsBlockList());
        getInsBlockList().updateCodeUnits();
    }

    public void fromSmali(SmaliCodeSet smaliCodeSet) {
        int i;
        int addressOffset = smaliCodeSet.getAddressOffset();
        if (addressOffset != 0) {
            Ins atAddress = getAtAddress(smaliCodeSet.getAddressOffset());
            if (atAddress != null) {
                i = atAddress.getIndex();
            } else if (addressOffset >= getCodeUnits()) {
                i = getCount();
            }
            fromSmali(i, smaliCodeSet);
        }
        i = 0;
        fromSmali(i, smaliCodeSet);
    }

    public void fromSmali(int i, SmaliCodeSet smaliCodeSet) {
        InsBlockList insBlockList = getInsBlockList();
        Object linkLocked = insBlockList.linkLocked();
        Iterator<SmaliInstruction> instructions = smaliCodeSet.getInstructions();
        while (instructions.hasNext()) {
            SmaliInstruction next = instructions.next();
            createAt(i, next.getOpcode()).fromSmali(next);
            i++;
        }
        insBlockList.unlinkLocked(linkLocked);
    }

    public void toSmali(SmaliMethod smaliMethod) {
        InsBlockList insBlockList = getInsBlockList();
        Object linkLocked = insBlockList.linkLocked();
        SmaliCodeSet codeSet = smaliMethod.getCodeSet();
        int size = insBlockList.size();
        for (int i = 0; i < size; i++) {
            get(i).toSmali(codeSet);
        }
        insBlockList.unlinkLocked(linkLocked);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return this.insBlockList.equals(((InstructionList) obj).insBlockList);
    }

    public int hashCode() {
        return this.insBlockList.hashCode();
    }

    public String toString() {
        StringWriter stringWriter = new StringWriter();
        SmaliWriter smaliWriter = new SmaliWriter(stringWriter);
        smaliWriter.indentPlus();
        try {
            append(smaliWriter);
            smaliWriter.close();
            return stringWriter.toString();
        } catch (IOException e) {
            return e.toString();
        }
    }
}
