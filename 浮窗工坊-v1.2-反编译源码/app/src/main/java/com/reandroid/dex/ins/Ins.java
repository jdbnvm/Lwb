package com.reandroid.dex.ins;

import com.reandroid.dex.base.DexException;
import com.reandroid.dex.common.OperandType;
import com.reandroid.dex.common.RegisterFormat;
import com.reandroid.dex.data.FixedDexContainerWithTool;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.InstructionLabelType;
import com.reandroid.dex.program.ProgramType;
import com.reandroid.dex.program.ReferenceLabelSet;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.dex.smali.model.SmaliCodeSet;
import com.reandroid.dex.smali.model.SmaliInstruction;
import com.reandroid.dex.smali.model.SmaliLabel;
import com.reandroid.utils.ObjectsStore;
import com.reandroid.utils.collection.EmptyIterator;
import com.reandroid.utils.collection.InstanceIterator;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Iterator;
import java.util.function.Predicate;

/* loaded from: classes2.dex */
public class Ins extends FixedDexContainerWithTool implements Instruction, SmaliFormat {
    private final Opcode<?> opcode;
    private Object referencingLabelList;
    private Instruction targetInstruction;

    public boolean equals(Object obj) {
        return obj == this;
    }

    public int getOutSize() {
        return 0;
    }

    public Ins getOwnerInstruction() {
        return this;
    }

    @Override // com.reandroid.dex.program.Instruction
    public ReferenceLabelSet getReferenceLabelSet() {
        return null;
    }

    public void replaceKeys(Key key, Key key2) {
    }

    void toSmaliOperand(SmaliInstruction smaliInstruction) {
    }

    void toSmaliOthers(SmaliInstruction smaliInstruction) {
    }

    void toSmaliRegisters(SmaliInstruction smaliInstruction) {
    }

    public boolean uses(Key key) {
        return false;
    }

    Ins(int i, Opcode<?> opcode) {
        super(i);
        this.opcode = opcode;
    }

    Ins(Opcode<?> opcode) {
        this(1, opcode);
    }

    public MethodDef getMethodDef() {
        InstructionList instructionList = getInstructionList();
        if (instructionList != null) {
            return instructionList.getMethodDef();
        }
        return null;
    }

    public MethodKey getMethodKey() {
        MethodDef methodDef = getMethodDef();
        if (methodDef != null) {
            return methodDef.getKey();
        }
        return null;
    }

    public Ins edit() {
        MethodDef methodDef = getMethodDef();
        InstructionList instructionList = methodDef.getInstructionList();
        methodDef.edit();
        InstructionList instructionList2 = methodDef.getInstructionList();
        return instructionList != instructionList2 ? instructionList2.get(getIndex()) : this;
    }

    InsBlockList getInsBlockList() {
        return (InsBlockList) getParentInstance(InsBlockList.class);
    }

    public InstructionList getInstructionList() {
        return (InstructionList) getParentInstance(InstructionList.class);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void updateTargetAddress() {
        if (this instanceof InstructionLabel) {
            Instruction targetInstruction = getTargetInstruction();
            if (targetInstruction == null) {
                throw new NullPointerException("Null target: " + this + ", " + getMethodKey());
            }
            ((InstructionLabel) this).setTargetAddress(targetInstruction.getAddress());
        }
    }

    public void transferReferenceLabelsTo(Ins ins) {
        ins.referencingLabelList = ObjectsStore.addAll(ins.referencingLabelList, getReferencingLabels());
        Iterator<InstructionLabel> referencingLabels = ins.getReferencingLabels();
        while (referencingLabels.hasNext()) {
            InstructionLabel next = referencingLabels.next();
            next.setTargetInstruction(null);
            next.setTargetInstruction(ins);
        }
        Instruction instruction = this.targetInstruction;
        if (instruction != null && (ins instanceof InstructionLabel)) {
            ins.setTargetInstruction(instruction);
        }
        clearReferenceLabels();
    }

    public void replace(Ins ins) {
        InstructionList instructionList;
        if (ins == null || ins == this || (instructionList = getInstructionList()) == null) {
            return;
        }
        instructionList.replace(this, ins);
    }

    public <T1 extends Ins> T1 replace(Opcode<T1> opcode) {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            throw new DexException("Missing parent InstructionList");
        }
        return (T1) instructionList.replace(this, opcode);
    }

    public <T1 extends Ins> T1 createNext(Opcode<T1> opcode) {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            throw new DexException("Parent " + getClass().getSimpleName() + " == null");
        }
        return (T1) instructionList.createAt(getIndex() + 1, opcode);
    }

    public <T1 extends Ins> T1 createNext(boolean z, Opcode<T1> opcode) {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            throw new DexException("Parent " + getClass().getSimpleName() + " == null");
        }
        return (T1) instructionList.createAt(z, getIndex() + 1, opcode);
    }

    public <T1 extends Ins> T1 createPrevious(boolean z, Opcode<T1> opcode) {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            throw new DexException("Parent " + getClass().getSimpleName() + " == null");
        }
        return (T1) instructionList.createAt(z, getIndex(), opcode);
    }

    public void moveTo(int i) {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            throw new DexException("Parent " + getClass().getSimpleName() + " == null");
        }
        instructionList.moveTo(this, i);
    }

    /* renamed from: is */
    public boolean m125is(Opcode<?> opcode) {
        return opcode == getOpcode();
    }

    @Override // com.reandroid.dex.program.Instruction
    public Opcode<?> getOpcode() {
        return this.opcode;
    }

    public InstructionLabelType getLabelType() {
        return InstructionLabelType.INSTRUCTION;
    }

    public RegisterFormat getRegisterFormat() {
        return getOpcode().getRegisterFormat();
    }

    @Override // com.reandroid.dex.program.Instruction
    public int getCodeUnits() {
        return countBytes() / 2;
    }

    @Override // com.reandroid.dex.program.Instruction
    public int getAddress() {
        InsBlockList insBlockList = getInsBlockList();
        if (insBlockList != null) {
            return insBlockList.addressOf(this);
        }
        return -1;
    }

    public int getOwnerAddress() {
        return getAddress();
    }

    void linkTargetInstruction() {
        if (this.targetInstruction == null) {
            setTargetInstruction(findTargetIns());
        }
        if ((this instanceof InstructionLabel) && this.targetInstruction == null) {
            throw new NullPointerException("Missing target: " + this + ", " + getMethodKey());
        }
    }

    void detachTargetInstructions() {
        if (this.targetInstruction != null) {
            setTargetInstruction(null);
        }
        clearReferenceLabels();
    }

    public Instruction getTargetInstruction() {
        Instruction ensureTargetNotRemoved = ensureTargetNotRemoved();
        if (ensureTargetNotRemoved != null) {
            return ensureTargetNotRemoved;
        }
        setTargetInstruction(findTargetIns());
        return this.targetInstruction;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void setTargetInstruction(Instruction instruction) {
        if (instruction == this || instruction == this.targetInstruction) {
            return;
        }
        this.targetInstruction = instruction;
        if (instruction != null) {
            ((InstructionLabel) this).setTargetAddress(instruction.getAddress());
            instruction.addReferencingLabel(this);
        }
    }

    private Instruction ensureTargetNotRemoved() {
        Instruction instruction = this.targetInstruction;
        if (instruction == null || !instruction.isRemoved()) {
            return instruction;
        }
        this.targetInstruction = null;
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private Ins findTargetIns() {
        InsBlockList insBlockList;
        if (!(this instanceof InstructionLabel) || (insBlockList = getInsBlockList()) == null) {
            return null;
        }
        int targetAddress = ((InstructionLabel) this).getTargetAddress();
        Ins atAddress = insBlockList.getAtAddress(targetAddress);
        if (targetAddress == 0 && atAddress == this) {
            return null;
        }
        return atAddress;
    }

    @Override // com.reandroid.dex.program.Instruction
    public void addReferencingLabel(Object obj) {
        if (obj != this) {
            this.referencingLabelList = ObjectsStore.add(this.referencingLabelList, obj);
        }
    }

    public Iterator<InstructionLabel> getReferencingLabels() {
        ObjectsStore.sort(this.referencingLabelList, InstructionLabel.LABEL_COMPARATOR);
        return ObjectsStore.iterator(this.referencingLabelList);
    }

    public <T1> Iterator<T1> getReferencingLabels(Class<T1> cls) {
        ObjectsStore.sort(this.referencingLabelList, InstructionLabel.LABEL_COMPARATOR);
        return ObjectsStore.iterator(this.referencingLabelList, cls);
    }

    public Iterator<InstructionLabel> getForcedReferencingLabels() {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return EmptyIterator.m187of();
        }
        instructionList.linkReferenceLabels();
        return getReferencingLabels();
    }

    public <T1> Iterator<T1> getForcedReferencingLabels(Class<T1> cls) {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return EmptyIterator.m187of();
        }
        instructionList.linkReferenceLabels();
        return getReferencingLabels(cls);
    }

    public void clearReferenceLabels() {
        this.referencingLabelList = ObjectsStore.clear(this.referencingLabelList);
    }

    public void removeReferenceLabels(InstructionLabel instructionLabel) {
        this.referencingLabelList = ObjectsStore.remove(this.referencingLabelList, instructionLabel);
    }

    public boolean hasReferenceLabels() {
        return !ObjectsStore.isEmpty(this.referencingLabelList);
    }

    private void appendReferenceLabels(SmaliWriter smaliWriter) throws IOException {
        Iterator<InstructionLabel> referencingLabels = getReferencingLabels();
        boolean z = false;
        InstructionLabel instructionLabel = null;
        while (referencingLabels.hasNext()) {
            InstructionLabel next = referencingLabels.next();
            if (instructionLabel != null && next.equalsLabel(instructionLabel)) {
                next.appendLabelComment(smaliWriter);
            } else {
                smaliWriter.newLine();
                boolean isHandler = next.getLabelType().isHandler();
                if (z && !isHandler) {
                    smaliWriter.newLine();
                }
                next.appendLabelName(smaliWriter);
                next.appendLabelComment(smaliWriter);
                z = isHandler;
                instructionLabel = next;
            }
        }
        if (z) {
            smaliWriter.newLine();
        }
    }

    public Iterator<IdItem> usedIds() {
        return EmptyIterator.m187of();
    }

    @Override // com.reandroid.dex.program.Instruction
    public boolean isRemoved() {
        return getParent() == null;
    }

    public void merge(Ins ins) {
        throw new RuntimeException("merge method not implemented, opcode = " + getOpcode());
    }

    public void fromSmali(SmaliInstruction smaliInstruction) {
        throw new RuntimeException("fromSmali method not implemented, opcode = " + getOpcode());
    }

    public SmaliInstruction toSmali() {
        return toSmali(new SmaliCodeSet());
    }

    public SmaliInstruction toSmali(SmaliCodeSet smaliCodeSet) {
        SmaliInstruction newInstruction = smaliCodeSet.newInstruction(getOpcode());
        toSmali(newInstruction);
        return newInstruction;
    }

    private void toSmali(SmaliInstruction smaliInstruction) {
        if (smaliInstruction.getOperandType() != OperandType.NONE) {
            toSmaliOperand(smaliInstruction);
        }
        if (smaliInstruction.getRegisterFormat() != RegisterFormat.NONE) {
            toSmaliRegisters(smaliInstruction);
        }
        if (hasReferenceLabels() && smaliInstruction.getCodeSet() != null) {
            toSmaliReferenceLabels(smaliInstruction);
        }
        toSmaliOthers(smaliInstruction);
    }

    void toSmaliReferenceLabels(SmaliInstruction smaliInstruction) {
        SmaliCodeSet codeSet = smaliInstruction.getCodeSet();
        Iterator m195of = InstanceIterator.m195of(getReferencingLabels(), InstructionLabel.class, new Predicate() { // from class: com.reandroid.dex.ins.Ins$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return Ins.lambda$toSmaliReferenceLabels$0((InstructionLabel) obj);
            }
        });
        int indexOf = codeSet.indexOf(smaliInstruction);
        InstructionLabel instructionLabel = null;
        while (m195of.hasNext()) {
            InstructionLabel instructionLabel2 = (InstructionLabel) m195of.next();
            if (!instructionLabel2.equalsLabel(instructionLabel)) {
                SmaliLabel smaliLabel = new SmaliLabel();
                codeSet.add(indexOf, smaliLabel);
                smaliLabel.setLabelName(instructionLabel2.getLabelName());
                indexOf++;
                instructionLabel = instructionLabel2;
            }
        }
    }

    static /* synthetic */ boolean lambda$toSmaliReferenceLabels$0(InstructionLabel instructionLabel) {
        return !(instructionLabel instanceof ExceptionLabel);
    }

    void validateOpcode(SmaliInstruction smaliInstruction) {
        if (getOpcode() != smaliInstruction.getOpcode()) {
            throw new DexException("Mismatch opcode " + getOpcode() + " vs " + smaliInstruction.getOpcode());
        }
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public final void append(SmaliWriter smaliWriter) throws IOException {
        appendReferenceLabels(smaliWriter);
        smaliWriter.newLine();
        appendCode(smaliWriter);
    }

    public void appendCode(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getOpcode().getName());
        smaliWriter.append(' ');
    }

    @Override // com.reandroid.dex.program.ProgramTypeDescriptor
    public ProgramType programType() {
        return ProgramType.DEX;
    }

    public String toString() {
        StringWriter stringWriter = new StringWriter();
        SmaliWriter smaliWriter = new SmaliWriter(stringWriter);
        try {
            appendCode(smaliWriter);
            smaliWriter.close();
            return stringWriter.toString().trim();
        } catch (Throwable th) {
            return th.toString();
        }
    }

    static int toSigned(int i, int i2) {
        return i <= i2 / 2 ? i : (i - i2) - 1;
    }
}
