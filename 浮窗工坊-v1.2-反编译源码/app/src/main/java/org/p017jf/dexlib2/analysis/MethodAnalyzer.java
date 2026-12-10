package org.p017jf.dexlib2.analysis;

import java.util.BitSet;
import java.util.Iterator;
import java.util.List;
import java.util.function.Function;
import org.p017jf.dexlib2.AccessFlags;
import org.p017jf.dexlib2.Format;
import org.p017jf.dexlib2.Opcode;
import org.p017jf.dexlib2.base.reference.BaseMethodReference;
import org.p017jf.dexlib2.iface.ClassDef;
import org.p017jf.dexlib2.iface.ExceptionHandler;
import org.p017jf.dexlib2.iface.Method;
import org.p017jf.dexlib2.iface.MethodImplementation;
import org.p017jf.dexlib2.iface.MethodParameter;
import org.p017jf.dexlib2.iface.TryBlock;
import org.p017jf.dexlib2.iface.instruction.FiveRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.Instruction;
import org.p017jf.dexlib2.iface.instruction.NarrowLiteralInstruction;
import org.p017jf.dexlib2.iface.instruction.OffsetInstruction;
import org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.ReferenceInstruction;
import org.p017jf.dexlib2.iface.instruction.RegisterRangeInstruction;
import org.p017jf.dexlib2.iface.instruction.SwitchElement;
import org.p017jf.dexlib2.iface.instruction.SwitchPayload;
import org.p017jf.dexlib2.iface.instruction.ThreeRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.TwoRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction21t;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction22c;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction22cs;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction35c;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction35mi;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction35ms;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction3rc;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction3rmi;
import org.p017jf.dexlib2.iface.instruction.formats.Instruction3rms;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.iface.reference.MethodReference;
import org.p017jf.dexlib2.iface.reference.Reference;
import org.p017jf.dexlib2.iface.reference.TypeReference;
import org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction10x;
import org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction21c;
import org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction22c;
import org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction35c;
import org.p017jf.dexlib2.immutable.instruction.ImmutableInstruction3rc;
import org.p017jf.dexlib2.immutable.reference.ImmutableFieldReference;
import org.p017jf.dexlib2.immutable.reference.ImmutableMethodReference;
import org.p017jf.dexlib2.util.MethodUtil;
import org.p017jf.dexlib2.util.TypeUtils;
import org.p017jf.dexlib2.writer.util.TryListBuilder;
import org.p017jf.util.BitSetUtils;
import org.p017jf.util.ExceptionWithContext;
import org.p017jf.util.SparseArray;
import org.p017jf.util.collection.ListUtil;

/* loaded from: classes3.dex */
public class MethodAnalyzer {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private AnalysisException analysisException;
    private final SparseArray<AnalyzedInstruction> analyzedInstructions;
    private final BitSet analyzedState;
    private final ClassPath classPath;
    private final InlineMethodResolver inlineResolver;
    private final Method method;
    private final MethodImplementation methodImpl;
    private final boolean normalizeVirtualMethods;
    private final int paramRegisterCount;
    private final AnalyzedInstruction startOfMethod;
    private static final BitSet Primitive32BitCategories = BitSetUtils.bitSetOfIndexes(2, 3, 4, 5, 6, 7, 8, 9, 10, 11);
    private static final BitSet WideLowCategories = BitSetUtils.bitSetOfIndexes(12, 14);
    private static final BitSet WideHighCategories = BitSetUtils.bitSetOfIndexes(13, 15);
    private static final BitSet ReferenceOrUninitCategories = BitSetUtils.bitSetOfIndexes(2, 16, 17, 18);
    private static final BitSet BooleanCategories = BitSetUtils.bitSetOfIndexes(2, 3, 4);

    public MethodAnalyzer(ClassPath classPath, Method method, InlineMethodResolver inlineMethodResolver, boolean z) {
        SparseArray<AnalyzedInstruction> sparseArray = new SparseArray<>(0);
        this.analyzedInstructions = sparseArray;
        this.analysisException = null;
        this.classPath = classPath;
        this.inlineResolver = inlineMethodResolver;
        this.normalizeVirtualMethods = z;
        this.method = method;
        MethodImplementation implementation = method.getImplementation();
        if (implementation == null) {
            throw new IllegalArgumentException("The method has no implementation");
        }
        this.methodImpl = implementation;
        this.startOfMethod = new AnalyzedInstruction(this, new ImmutableInstruction10x(Opcode.NOP), -1, implementation.getRegisterCount()) { // from class: org.jf.dexlib2.analysis.MethodAnalyzer.1
            @Override // org.p017jf.dexlib2.analysis.AnalyzedInstruction
            protected boolean addPredecessor(AnalyzedInstruction analyzedInstruction) {
                throw new UnsupportedOperationException();
            }

            @Override // org.p017jf.dexlib2.analysis.AnalyzedInstruction
            public RegisterType getPredecessorRegisterType(AnalyzedInstruction analyzedInstruction, int i) {
                throw new UnsupportedOperationException();
            }
        };
        buildInstructionList();
        this.analyzedState = new BitSet(sparseArray.size());
        this.paramRegisterCount = MethodUtil.getParameterRegisterCount(method);
        analyze();
    }

    public ClassPath getClassPath() {
        return this.classPath;
    }

    /* JADX WARN: Removed duplicated region for block: B:49:0x0135 A[EDGE_INSN: B:49:0x0135->B:50:0x0135 BREAK  A[LOOP:3: B:18:0x008c->B:87:?], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:87:? A[LOOP:3: B:18:0x008c->B:87:?, LOOP_END, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void analyze() {
        int registerB;
        Method method = this.method;
        int registerCount = this.methodImpl.getRegisterCount() - this.paramRegisterCount;
        if (!MethodUtil.isStatic(method)) {
            boolean isConstructor = MethodUtil.isConstructor(method);
            AnalyzedInstruction analyzedInstruction = this.startOfMethod;
            if (isConstructor) {
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, registerCount, RegisterType.getRegisterType(RegisterType.UNINIT_THIS, this.classPath.getClass(method.getDefiningClass())));
            } else {
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, registerCount, RegisterType.getRegisterType(RegisterType.REFERENCE, this.classPath.getClass(method.getDefiningClass())));
            }
            propagateParameterTypes(registerCount + 1);
        } else {
            propagateParameterTypes(registerCount);
        }
        RegisterType registerType = RegisterType.getRegisterType((byte) 1, (TypeProto) null);
        for (int i = 0; i < registerCount; i++) {
            setPostRegisterTypeAndPropagateChanges(this.startOfMethod, i, registerType);
        }
        BitSet bitSet = new BitSet(this.analyzedInstructions.size());
        Iterator<AnalyzedInstruction> it = this.startOfMethod.successors.iterator();
        while (it.hasNext()) {
            bitSet.set(it.next().instructionIndex);
        }
        BitSet bitSet2 = new BitSet(this.analyzedInstructions.size());
        while (true) {
            boolean z = false;
            while (!bitSet.isEmpty()) {
                for (int nextSetBit = bitSet.nextSetBit(0); nextSetBit >= 0; nextSetBit = bitSet.nextSetBit(nextSetBit + 1)) {
                    bitSet.clear(nextSetBit);
                    if (!this.analyzedState.get(nextSetBit)) {
                        AnalyzedInstruction valueAt = this.analyzedInstructions.valueAt(nextSetBit);
                        try {
                            if (valueAt.originalInstruction.getOpcode().odexOnly()) {
                                valueAt.restoreOdexedInstruction();
                            }
                            if (!analyzeInstruction(valueAt)) {
                                bitSet2.set(nextSetBit);
                            } else {
                                try {
                                    bitSet2.clear(nextSetBit);
                                    this.analyzedState.set(valueAt.getInstructionIndex());
                                    Iterator<AnalyzedInstruction> it2 = valueAt.successors.iterator();
                                    while (it2.hasNext()) {
                                        bitSet.set(it2.next().getInstructionIndex());
                                    }
                                    z = true;
                                } catch (AnalysisException e) {
                                    e = e;
                                    z = true;
                                    this.analysisException = e;
                                    int instructionAddress = getInstructionAddress(valueAt);
                                    e.codeAddress = instructionAddress;
                                    e.addContext(String.format("opcode: %s", valueAt.instruction.getOpcode().name));
                                    e.addContext(String.format("code address: %d", Integer.valueOf(instructionAddress)));
                                    e.addContext(String.format("method: %s", method));
                                    if (this.analysisException == null) {
                                    }
                                }
                            }
                        } catch (AnalysisException e2) {
                            e = e2;
                        }
                    }
                }
                if (this.analysisException == null) {
                    break;
                }
            }
            if (!z) {
                break;
            }
            if (!bitSet2.isEmpty()) {
                for (int nextSetBit2 = bitSet2.nextSetBit(0); nextSetBit2 >= 0; nextSetBit2 = bitSet2.nextSetBit(nextSetBit2 + 1)) {
                    bitSet.set(nextSetBit2);
                }
            }
        }
        for (int i2 = 0; i2 < this.analyzedInstructions.size(); i2++) {
            AnalyzedInstruction valueAt2 = this.analyzedInstructions.valueAt(i2);
            Instruction instruction = valueAt2.getInstruction();
            if (instruction.getOpcode().odexOnly()) {
                switch (C13063.$SwitchMap$org$jf$dexlib2$Format[instruction.getOpcode().format.ordinal()]) {
                    case 1:
                        analyzeOdexReturnVoid(valueAt2, false);
                        continue;
                    case 2:
                    case 3:
                        analyzePutGetVolatile(valueAt2, false);
                        continue;
                    case 4:
                        analyzeInvokeDirectEmpty(valueAt2, false);
                        continue;
                    case 5:
                        analyzeInvokeObjectInitRange(valueAt2, false);
                        continue;
                    case 6:
                        registerB = ((Instruction22cs) instruction).getRegisterB();
                        break;
                    case 7:
                    case 8:
                        registerB = ((FiveRegisterInstruction) instruction).getRegisterC();
                        break;
                    case 9:
                    case 10:
                        registerB = ((RegisterRangeInstruction) instruction).getStartRegister();
                        break;
                }
                valueAt2.setDeodexedInstruction(new UnresolvedOdexInstruction(instruction, registerB));
            }
        }
    }

    private void propagateParameterTypes(int i) {
        int i2 = 0;
        for (MethodParameter methodParameter : this.method.getParameters()) {
            boolean isWideType = TypeUtils.isWideType(methodParameter);
            AnalyzedInstruction analyzedInstruction = this.startOfMethod;
            if (isWideType) {
                int i3 = i2 + 1;
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, i + i2, RegisterType.getWideRegisterType(methodParameter, true));
                i2 += 2;
                setPostRegisterTypeAndPropagateChanges(this.startOfMethod, i3 + i, RegisterType.getWideRegisterType(methodParameter, false));
            } else {
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, i2 + i, RegisterType.getRegisterType(this.classPath, methodParameter));
                i2++;
            }
        }
    }

    public List<AnalyzedInstruction> getAnalyzedInstructions() {
        return this.analyzedInstructions.getValues();
    }

    public List<Instruction> getInstructions() {
        return ListUtil.transform(this.analyzedInstructions.getValues(), new Function<AnalyzedInstruction, Instruction>() { // from class: org.jf.dexlib2.analysis.MethodAnalyzer.2
            @Override // java.util.function.Function
            public Instruction apply(AnalyzedInstruction analyzedInstruction) {
                if (analyzedInstruction == null) {
                    return null;
                }
                return analyzedInstruction.instruction;
            }
        });
    }

    public AnalysisException getAnalysisException() {
        return this.analysisException;
    }

    public int getParamRegisterCount() {
        return this.paramRegisterCount;
    }

    public int getInstructionAddress(AnalyzedInstruction analyzedInstruction) {
        return this.analyzedInstructions.keyAt(analyzedInstruction.instructionIndex);
    }

    private void setDestinationRegisterTypeAndPropagateChanges(AnalyzedInstruction analyzedInstruction, RegisterType registerType) {
        setPostRegisterTypeAndPropagateChanges(analyzedInstruction, analyzedInstruction.getDestinationRegister(), registerType);
    }

    private void propagateChanges(BitSet bitSet, int i, boolean z) {
        while (!bitSet.isEmpty()) {
            int nextSetBit = bitSet.nextSetBit(0);
            while (nextSetBit >= 0) {
                bitSet.clear(nextSetBit);
                propagateRegisterToSuccessors(this.analyzedInstructions.valueAt(nextSetBit), i, bitSet, z);
                nextSetBit = bitSet.nextSetBit(nextSetBit + 1);
            }
        }
    }

    private void overridePredecessorRegisterTypeAndPropagateChanges(AnalyzedInstruction analyzedInstruction, AnalyzedInstruction analyzedInstruction2, int i, RegisterType registerType) {
        BitSet bitSet = new BitSet(this.analyzedInstructions.size());
        if (analyzedInstruction.overridePredecessorRegisterType(analyzedInstruction2, i, registerType, this.analyzedState)) {
            bitSet.set(analyzedInstruction.instructionIndex);
            propagateChanges(bitSet, i, true);
            if (registerType.category == 12) {
                checkWidePair(i, analyzedInstruction);
                overridePredecessorRegisterTypeAndPropagateChanges(analyzedInstruction, analyzedInstruction2, i + 1, RegisterType.LONG_HI_TYPE);
            } else if (registerType.category == 14) {
                checkWidePair(i, analyzedInstruction);
                overridePredecessorRegisterTypeAndPropagateChanges(analyzedInstruction, analyzedInstruction2, i + 1, RegisterType.DOUBLE_HI_TYPE);
            }
        }
    }

    private void initializeRefAndPropagateChanges(AnalyzedInstruction analyzedInstruction, int i, RegisterType registerType) {
        BitSet bitSet = new BitSet(this.analyzedInstructions.size());
        if (analyzedInstruction.setPostRegisterType(i, registerType)) {
            propagateRegisterToSuccessors(analyzedInstruction, i, bitSet, false);
            propagateChanges(bitSet, i, false);
            if (registerType.category == 12) {
                checkWidePair(i, analyzedInstruction);
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, i + 1, RegisterType.LONG_HI_TYPE);
            } else if (registerType.category == 14) {
                checkWidePair(i, analyzedInstruction);
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, i + 1, RegisterType.DOUBLE_HI_TYPE);
            }
        }
    }

    private void setPostRegisterTypeAndPropagateChanges(AnalyzedInstruction analyzedInstruction, int i, RegisterType registerType) {
        BitSet bitSet = new BitSet(this.analyzedInstructions.size());
        if (analyzedInstruction.setPostRegisterType(i, registerType)) {
            propagateRegisterToSuccessors(analyzedInstruction, i, bitSet, false);
            propagateChanges(bitSet, i, false);
            if (registerType.category == 12) {
                checkWidePair(i, analyzedInstruction);
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, i + 1, RegisterType.LONG_HI_TYPE);
            } else if (registerType.category == 14) {
                checkWidePair(i, analyzedInstruction);
                setPostRegisterTypeAndPropagateChanges(analyzedInstruction, i + 1, RegisterType.DOUBLE_HI_TYPE);
            }
        }
    }

    private void propagateRegisterToSuccessors(AnalyzedInstruction analyzedInstruction, int i, BitSet bitSet, boolean z) {
        RegisterType postInstructionRegisterType = analyzedInstruction.getPostInstructionRegisterType(i);
        Iterator<AnalyzedInstruction> it = analyzedInstruction.successors.iterator();
        while (it.hasNext()) {
            AnalyzedInstruction next = it.next();
            if (next.mergeRegister(i, postInstructionRegisterType, this.analyzedState, z)) {
                bitSet.set(next.instructionIndex);
            }
        }
    }

    private void buildInstructionList() {
        int registerCount = this.methodImpl.getRegisterCount();
        List copyOf = ListUtil.copyOf(this.methodImpl.getInstructions());
        this.analyzedInstructions.ensureCapacity(copyOf.size());
        int i = 0;
        for (int i2 = 0; i2 < copyOf.size(); i2++) {
            Instruction instruction = (Instruction) copyOf.get(i2);
            this.analyzedInstructions.append(i, new AnalyzedInstruction(this, instruction, i2, registerCount));
            i += instruction.getCodeUnits();
        }
        List massageTryBlocks = TryListBuilder.massageTryBlocks(this.methodImpl.getTryBlocks());
        AnalyzedInstruction[][] analyzedInstructionArr = new AnalyzedInstruction[copyOf.size()][];
        if (massageTryBlocks != null) {
            int i3 = 0;
            TryBlock<? extends ExceptionHandler> tryBlock = null;
            AnalyzedInstruction[] analyzedInstructionArr2 = null;
            for (int i4 = 0; i4 < this.analyzedInstructions.size(); i4++) {
                AnalyzedInstruction valueAt = this.analyzedInstructions.valueAt(i4);
                Opcode opcode = valueAt.instruction.getOpcode();
                int instructionAddress = getInstructionAddress(valueAt);
                if (tryBlock != null && tryBlock.getStartCodeAddress() + tryBlock.getCodeUnitCount() <= instructionAddress) {
                    i3++;
                    tryBlock = null;
                }
                if (tryBlock == null && i3 < massageTryBlocks.size()) {
                    TryBlock<? extends ExceptionHandler> tryBlock2 = (TryBlock) massageTryBlocks.get(i3);
                    if (tryBlock2.getStartCodeAddress() <= instructionAddress) {
                        analyzedInstructionArr2 = buildExceptionHandlerArray(tryBlock2);
                        tryBlock = tryBlock2;
                    }
                }
                if (tryBlock != null && opcode.canThrow()) {
                    analyzedInstructionArr[i4] = analyzedInstructionArr2;
                }
            }
        }
        BitSet bitSet = new BitSet(copyOf.size());
        addPredecessorSuccessor(this.startOfMethod, this.analyzedInstructions.valueAt(0), analyzedInstructionArr, bitSet);
        while (!bitSet.isEmpty()) {
            int nextSetBit = bitSet.nextSetBit(0);
            bitSet.clear(nextSetBit);
            AnalyzedInstruction valueAt2 = this.analyzedInstructions.valueAt(nextSetBit);
            Opcode opcode2 = valueAt2.instruction.getOpcode();
            int instructionAddress2 = getInstructionAddress(valueAt2);
            if (valueAt2.instruction.getOpcode().canContinue()) {
                if (nextSetBit == this.analyzedInstructions.size() - 1) {
                    throw new AnalysisException("Execution can continue past the last instruction", new Object[0]);
                }
                addPredecessorSuccessor(valueAt2, this.analyzedInstructions.valueAt(nextSetBit + 1), analyzedInstructionArr, bitSet);
            }
            if (valueAt2.instruction instanceof OffsetInstruction) {
                OffsetInstruction offsetInstruction = (OffsetInstruction) valueAt2.instruction;
                if (opcode2 == Opcode.PACKED_SWITCH || opcode2 == Opcode.SPARSE_SWITCH) {
                    AnalyzedInstruction analyzedInstruction = this.analyzedInstructions.get(offsetInstruction.getCodeOffset() + instructionAddress2);
                    if (analyzedInstruction == null) {
                        throw new AnalysisException("Invalid switch payload offset", new Object[0]);
                    }
                    Iterator<? extends SwitchElement> it = ((SwitchPayload) analyzedInstruction.instruction).getSwitchElements().iterator();
                    while (it.hasNext()) {
                        AnalyzedInstruction analyzedInstruction2 = this.analyzedInstructions.get(it.next().getOffset() + instructionAddress2);
                        if (analyzedInstruction2 == null) {
                            throw new AnalysisException("Invalid switch target offset", new Object[0]);
                        }
                        addPredecessorSuccessor(valueAt2, analyzedInstruction2, analyzedInstructionArr, bitSet);
                    }
                } else if (opcode2 != Opcode.FILL_ARRAY_DATA) {
                    addPredecessorSuccessor(valueAt2, this.analyzedInstructions.get(instructionAddress2 + offsetInstruction.getCodeOffset()), analyzedInstructionArr, bitSet);
                }
            }
        }
    }

    private void addPredecessorSuccessor(AnalyzedInstruction analyzedInstruction, AnalyzedInstruction analyzedInstruction2, AnalyzedInstruction[][] analyzedInstructionArr, BitSet bitSet) {
        addPredecessorSuccessor(analyzedInstruction, analyzedInstruction2, analyzedInstructionArr, bitSet, false);
    }

    private void addPredecessorSuccessor(AnalyzedInstruction analyzedInstruction, AnalyzedInstruction analyzedInstruction2, AnalyzedInstruction[][] analyzedInstructionArr, BitSet bitSet, boolean z) {
        if (!z && analyzedInstruction2.instruction.getOpcode() == Opcode.MOVE_EXCEPTION) {
            throw new AnalysisException("Execution can pass from the " + analyzedInstruction.instruction.getOpcode().name + " instruction at code address 0x" + Integer.toHexString(getInstructionAddress(analyzedInstruction)) + " to the move-exception instruction at address 0x" + Integer.toHexString(getInstructionAddress(analyzedInstruction2)), new Object[0]);
        }
        if (analyzedInstruction2.addPredecessor(analyzedInstruction)) {
            analyzedInstruction.addSuccessor(analyzedInstruction2);
            bitSet.set(analyzedInstruction2.getInstructionIndex());
            AnalyzedInstruction[] analyzedInstructionArr2 = analyzedInstructionArr[analyzedInstruction2.instructionIndex];
            if (analyzedInstructionArr2 != null) {
                for (AnalyzedInstruction analyzedInstruction3 : analyzedInstructionArr2) {
                    addPredecessorSuccessor(analyzedInstruction, analyzedInstruction3, analyzedInstructionArr, bitSet, true);
                }
            }
        }
    }

    private AnalyzedInstruction[] buildExceptionHandlerArray(TryBlock<? extends ExceptionHandler> tryBlock) {
        List<? extends Object> exceptionHandlers = tryBlock.getExceptionHandlers();
        AnalyzedInstruction[] analyzedInstructionArr = new AnalyzedInstruction[exceptionHandlers.size()];
        for (int i = 0; i < exceptionHandlers.size(); i++) {
            analyzedInstructionArr[i] = this.analyzedInstructions.get(((ExceptionHandler) exceptionHandlers.get(i)).getHandlerCodeAddress());
        }
        return analyzedInstructionArr;
    }

    private boolean analyzeInstruction(AnalyzedInstruction analyzedInstruction) {
        switch (C13063.$SwitchMap$org$jf$dexlib2$Opcode[analyzedInstruction.instruction.getOpcode().ordinal()]) {
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
                analyzeMove(analyzedInstruction);
            case 1:
                return true;
            case 11:
            case 12:
            case 13:
                analyzeMoveResult(analyzedInstruction);
                break;
            case 14:
                analyzeMoveException(analyzedInstruction);
                break;
            case 19:
            case 20:
                analyzeOdexReturnVoid(analyzedInstruction);
            case 15:
            case 16:
            case 17:
            case 18:
                return true;
            case 21:
            case 22:
            case 23:
            case 24:
                analyzeConst(analyzedInstruction);
                break;
            case 25:
            case 26:
            case 27:
            case 28:
                analyzeWideConst(analyzedInstruction);
                break;
            case 29:
            case 30:
                analyzeConstString(analyzedInstruction);
                break;
            case 31:
                analyzeConstClass(analyzedInstruction);
                break;
            case 34:
                analyzeCheckCast(analyzedInstruction);
            case 32:
            case 33:
                return true;
            case 35:
                analyzeInstanceOf(analyzedInstruction);
                break;
            case 36:
                analyzeArrayLength(analyzedInstruction);
                break;
            case 37:
                analyzeNewInstance(analyzedInstruction);
                break;
            case 38:
                analyzeNewArray(analyzedInstruction);
                break;
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
                analyzeFloatWideCmp(analyzedInstruction);
            case 39:
            case 40:
            case 41:
            case 42:
            case 43:
            case 44:
            case 45:
            case 46:
            case 47:
                return true;
            case 63:
            case 64:
                analyzeIfEqzNez(analyzedInstruction);
            case 53:
            case 54:
            case 55:
            case 56:
            case 57:
            case 58:
            case 59:
            case 60:
            case 61:
            case 62:
                return true;
            case 65:
                analyze32BitPrimitiveAget(analyzedInstruction, RegisterType.INTEGER_TYPE);
                break;
            case 66:
                analyze32BitPrimitiveAget(analyzedInstruction, RegisterType.BOOLEAN_TYPE);
                break;
            case 67:
                analyze32BitPrimitiveAget(analyzedInstruction, RegisterType.BYTE_TYPE);
                break;
            case 68:
                analyze32BitPrimitiveAget(analyzedInstruction, RegisterType.CHAR_TYPE);
                break;
            case 69:
                analyze32BitPrimitiveAget(analyzedInstruction, RegisterType.SHORT_TYPE);
                break;
            case 70:
                analyzeAgetWide(analyzedInstruction);
                break;
            case 71:
                analyzeAgetObject(analyzedInstruction);
                break;
            case 79:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.INTEGER_TYPE);
            case 72:
            case 73:
            case 74:
            case 75:
            case 76:
            case 77:
            case 78:
                return true;
            case 80:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.BOOLEAN_TYPE);
                break;
            case 81:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.BYTE_TYPE);
                break;
            case 82:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.CHAR_TYPE);
                break;
            case 83:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.SHORT_TYPE);
                break;
            case 84:
            case 85:
                analyzeIgetSgetWideObject(analyzedInstruction);
                break;
            case 93:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.INTEGER_TYPE);
            case 86:
            case 87:
            case 88:
            case 89:
            case 90:
            case 91:
            case 92:
                return true;
            case 94:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.BOOLEAN_TYPE);
                break;
            case 95:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.BYTE_TYPE);
                break;
            case 96:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.CHAR_TYPE);
                break;
            case 97:
                analyze32BitPrimitiveIgetSget(analyzedInstruction, RegisterType.SHORT_TYPE);
                break;
            case 98:
            case 99:
                analyzeIgetSgetWideObject(analyzedInstruction);
                break;
            case 107:
                analyzeInvokeVirtual(analyzedInstruction, false);
            case 100:
            case 101:
            case 102:
            case 103:
            case 104:
            case 105:
            case 106:
                return true;
            case 108:
                analyzeInvokeVirtual(analyzedInstruction, false);
                break;
            case 109:
                analyzeInvokeDirect(analyzedInstruction);
                break;
            case 112:
                analyzeInvokeVirtual(analyzedInstruction, true);
            case 110:
            case 111:
                return true;
            case 113:
                analyzeInvokeVirtual(analyzedInstruction, true);
                break;
            case 114:
                analyzeInvokeDirectRange(analyzedInstruction);
                break;
            case 117:
            case 118:
                analyzeUnaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE);
            case 115:
            case 116:
                return true;
            case 119:
            case 120:
                analyzeUnaryOp(analyzedInstruction, RegisterType.LONG_LO_TYPE);
                break;
            case 121:
                analyzeUnaryOp(analyzedInstruction, RegisterType.FLOAT_TYPE);
                break;
            case 122:
                analyzeUnaryOp(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE);
                break;
            case 123:
                analyzeUnaryOp(analyzedInstruction, RegisterType.LONG_LO_TYPE);
                break;
            case 124:
                analyzeUnaryOp(analyzedInstruction, RegisterType.FLOAT_TYPE);
                break;
            case 125:
                analyzeUnaryOp(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE);
                break;
            case 126:
            case 127:
                analyzeUnaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE);
                break;
            case 128:
            case 129:
                analyzeUnaryOp(analyzedInstruction, RegisterType.FLOAT_TYPE);
                break;
            case 130:
                analyzeUnaryOp(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE);
                break;
            case 131:
                analyzeUnaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE);
                break;
            case 132:
                analyzeUnaryOp(analyzedInstruction, RegisterType.LONG_LO_TYPE);
                break;
            case 133:
                analyzeUnaryOp(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE);
                break;
            case 134:
                analyzeUnaryOp(analyzedInstruction, RegisterType.LONG_LO_TYPE);
                break;
            case 135:
                analyzeUnaryOp(analyzedInstruction, RegisterType.BYTE_TYPE);
                break;
            case 136:
                analyzeUnaryOp(analyzedInstruction, RegisterType.CHAR_TYPE);
                break;
            case 137:
                analyzeUnaryOp(analyzedInstruction, RegisterType.SHORT_TYPE);
                break;
            case 138:
            case 139:
            case 140:
            case 141:
            case 142:
            case 143:
            case 144:
            case 145:
                analyzeBinaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE, false);
                break;
            case 146:
            case 147:
            case 148:
                analyzeBinaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE, true);
                break;
            case 149:
            case 150:
            case 151:
            case 152:
            case 153:
            case 154:
            case 155:
            case 156:
            case 157:
            case 158:
            case 159:
                analyzeBinaryOp(analyzedInstruction, RegisterType.LONG_LO_TYPE, false);
                break;
            case 160:
            case 161:
            case 162:
            case 163:
            case 164:
                analyzeBinaryOp(analyzedInstruction, RegisterType.FLOAT_TYPE, false);
                break;
            case 165:
            case 166:
            case 167:
            case 168:
            case 169:
                analyzeBinaryOp(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE, false);
                break;
            case 170:
            case 171:
            case 172:
            case 173:
            case 174:
            case 175:
            case 176:
            case 177:
                analyzeBinary2AddrOp(analyzedInstruction, RegisterType.INTEGER_TYPE, false);
                break;
            case 178:
            case 179:
            case 180:
                analyzeBinary2AddrOp(analyzedInstruction, RegisterType.INTEGER_TYPE, true);
                break;
            case 181:
            case 182:
            case 183:
            case 184:
            case 185:
            case 186:
            case 187:
            case 188:
            case 189:
            case 190:
            case 191:
                analyzeBinary2AddrOp(analyzedInstruction, RegisterType.LONG_LO_TYPE, false);
                break;
            case 192:
            case 193:
            case 194:
            case 195:
            case 196:
                analyzeBinary2AddrOp(analyzedInstruction, RegisterType.FLOAT_TYPE, false);
                break;
            case 197:
            case 198:
            case 199:
            case 200:
            case 201:
                analyzeBinary2AddrOp(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE, false);
                break;
            case 202:
            case 203:
            case 204:
            case 205:
            case 206:
                analyzeLiteralBinaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE, false);
                break;
            case 207:
            case 208:
            case 209:
                analyzeLiteralBinaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE, true);
                break;
            case 210:
            case 211:
            case 212:
            case 213:
            case 214:
            case 215:
                analyzeLiteralBinaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE, false);
                break;
            case 216:
            case 217:
            case 218:
                analyzeLiteralBinaryOp(analyzedInstruction, RegisterType.INTEGER_TYPE, true);
                break;
            case 219:
                analyzeLiteralBinaryOp(analyzedInstruction, getDestTypeForLiteralShiftRight(analyzedInstruction, true), false);
                break;
            case 220:
                analyzeLiteralBinaryOp(analyzedInstruction, getDestTypeForLiteralShiftRight(analyzedInstruction, false), false);
                break;
            case 221:
            case 222:
            case 223:
            case 224:
            case 225:
            case 226:
            case 227:
            case 228:
            case 229:
                analyzePutGetVolatile(analyzedInstruction);
                break;
            case 231:
                analyzeExecuteInline(analyzedInstruction);
            case 230:
                return true;
            case 232:
                analyzeExecuteInlineRange(analyzedInstruction);
                break;
            case 233:
                analyzeInvokeDirectEmpty(analyzedInstruction);
                break;
            case 234:
                analyzeInvokeObjectInitRange(analyzedInstruction);
                break;
            case 253:
            case 254:
            case 255:
                analyzePutGetVolatile(analyzedInstruction);
                break;
        }
        return true;
    }

    /* renamed from: org.jf.dexlib2.analysis.MethodAnalyzer$3 */
    static /* synthetic */ class C13063 {
        static final /* synthetic */ int[] $SwitchMap$org$jf$dexlib2$Format;
        static final /* synthetic */ int[] $SwitchMap$org$jf$dexlib2$Opcode;

        static {
            int[] iArr = new int[Opcode.values().length];
            $SwitchMap$org$jf$dexlib2$Opcode = iArr;
            try {
                iArr[Opcode.NOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_FROM16.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_16.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_WIDE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_WIDE_FROM16.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_WIDE_16.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_OBJECT.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_OBJECT_FROM16.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_OBJECT_16.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_RESULT.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_RESULT_WIDE.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_RESULT_OBJECT.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MOVE_EXCEPTION.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RETURN_VOID.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RETURN.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RETURN_WIDE.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RETURN_OBJECT.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RETURN_VOID_BARRIER.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RETURN_VOID_NO_BARRIER.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_4.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_16.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST.ordinal()] = 23;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_HIGH16.ordinal()] = 24;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_WIDE_16.ordinal()] = 25;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_WIDE_32.ordinal()] = 26;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_WIDE.ordinal()] = 27;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_WIDE_HIGH16.ordinal()] = 28;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_STRING.ordinal()] = 29;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_STRING_JUMBO.ordinal()] = 30;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CONST_CLASS.ordinal()] = 31;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MONITOR_ENTER.ordinal()] = 32;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MONITOR_EXIT.ordinal()] = 33;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CHECK_CAST.ordinal()] = 34;
            } catch (NoSuchFieldError unused34) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INSTANCE_OF.ordinal()] = 35;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ARRAY_LENGTH.ordinal()] = 36;
            } catch (NoSuchFieldError unused36) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NEW_INSTANCE.ordinal()] = 37;
            } catch (NoSuchFieldError unused37) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NEW_ARRAY.ordinal()] = 38;
            } catch (NoSuchFieldError unused38) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.FILLED_NEW_ARRAY.ordinal()] = 39;
            } catch (NoSuchFieldError unused39) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.FILLED_NEW_ARRAY_RANGE.ordinal()] = 40;
            } catch (NoSuchFieldError unused40) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.FILL_ARRAY_DATA.ordinal()] = 41;
            } catch (NoSuchFieldError unused41) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.THROW.ordinal()] = 42;
            } catch (NoSuchFieldError unused42) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.GOTO.ordinal()] = 43;
            } catch (NoSuchFieldError unused43) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.GOTO_16.ordinal()] = 44;
            } catch (NoSuchFieldError unused44) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.GOTO_32.ordinal()] = 45;
            } catch (NoSuchFieldError unused45) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.PACKED_SWITCH.ordinal()] = 46;
            } catch (NoSuchFieldError unused46) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPARSE_SWITCH.ordinal()] = 47;
            } catch (NoSuchFieldError unused47) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CMPL_FLOAT.ordinal()] = 48;
            } catch (NoSuchFieldError unused48) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CMPG_FLOAT.ordinal()] = 49;
            } catch (NoSuchFieldError unused49) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CMPL_DOUBLE.ordinal()] = 50;
            } catch (NoSuchFieldError unused50) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CMPG_DOUBLE.ordinal()] = 51;
            } catch (NoSuchFieldError unused51) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.CMP_LONG.ordinal()] = 52;
            } catch (NoSuchFieldError unused52) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_EQ.ordinal()] = 53;
            } catch (NoSuchFieldError unused53) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_NE.ordinal()] = 54;
            } catch (NoSuchFieldError unused54) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_LT.ordinal()] = 55;
            } catch (NoSuchFieldError unused55) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_GE.ordinal()] = 56;
            } catch (NoSuchFieldError unused56) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_GT.ordinal()] = 57;
            } catch (NoSuchFieldError unused57) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_LE.ordinal()] = 58;
            } catch (NoSuchFieldError unused58) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_LTZ.ordinal()] = 59;
            } catch (NoSuchFieldError unused59) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_GEZ.ordinal()] = 60;
            } catch (NoSuchFieldError unused60) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_GTZ.ordinal()] = 61;
            } catch (NoSuchFieldError unused61) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_LEZ.ordinal()] = 62;
            } catch (NoSuchFieldError unused62) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_EQZ.ordinal()] = 63;
            } catch (NoSuchFieldError unused63) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IF_NEZ.ordinal()] = 64;
            } catch (NoSuchFieldError unused64) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET.ordinal()] = 65;
            } catch (NoSuchFieldError unused65) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET_BOOLEAN.ordinal()] = 66;
            } catch (NoSuchFieldError unused66) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET_BYTE.ordinal()] = 67;
            } catch (NoSuchFieldError unused67) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET_CHAR.ordinal()] = 68;
            } catch (NoSuchFieldError unused68) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET_SHORT.ordinal()] = 69;
            } catch (NoSuchFieldError unused69) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET_WIDE.ordinal()] = 70;
            } catch (NoSuchFieldError unused70) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AGET_OBJECT.ordinal()] = 71;
            } catch (NoSuchFieldError unused71) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT.ordinal()] = 72;
            } catch (NoSuchFieldError unused72) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT_BOOLEAN.ordinal()] = 73;
            } catch (NoSuchFieldError unused73) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT_BYTE.ordinal()] = 74;
            } catch (NoSuchFieldError unused74) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT_CHAR.ordinal()] = 75;
            } catch (NoSuchFieldError unused75) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT_SHORT.ordinal()] = 76;
            } catch (NoSuchFieldError unused76) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT_WIDE.ordinal()] = 77;
            } catch (NoSuchFieldError unused77) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.APUT_OBJECT.ordinal()] = 78;
            } catch (NoSuchFieldError unused78) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET.ordinal()] = 79;
            } catch (NoSuchFieldError unused79) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_BOOLEAN.ordinal()] = 80;
            } catch (NoSuchFieldError unused80) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_BYTE.ordinal()] = 81;
            } catch (NoSuchFieldError unused81) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_CHAR.ordinal()] = 82;
            } catch (NoSuchFieldError unused82) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_SHORT.ordinal()] = 83;
            } catch (NoSuchFieldError unused83) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_WIDE.ordinal()] = 84;
            } catch (NoSuchFieldError unused84) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_OBJECT.ordinal()] = 85;
            } catch (NoSuchFieldError unused85) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT.ordinal()] = 86;
            } catch (NoSuchFieldError unused86) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_BOOLEAN.ordinal()] = 87;
            } catch (NoSuchFieldError unused87) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_BYTE.ordinal()] = 88;
            } catch (NoSuchFieldError unused88) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_CHAR.ordinal()] = 89;
            } catch (NoSuchFieldError unused89) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_SHORT.ordinal()] = 90;
            } catch (NoSuchFieldError unused90) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_WIDE.ordinal()] = 91;
            } catch (NoSuchFieldError unused91) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_OBJECT.ordinal()] = 92;
            } catch (NoSuchFieldError unused92) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET.ordinal()] = 93;
            } catch (NoSuchFieldError unused93) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_BOOLEAN.ordinal()] = 94;
            } catch (NoSuchFieldError unused94) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_BYTE.ordinal()] = 95;
            } catch (NoSuchFieldError unused95) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_CHAR.ordinal()] = 96;
            } catch (NoSuchFieldError unused96) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_SHORT.ordinal()] = 97;
            } catch (NoSuchFieldError unused97) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_WIDE.ordinal()] = 98;
            } catch (NoSuchFieldError unused98) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_OBJECT.ordinal()] = 99;
            } catch (NoSuchFieldError unused99) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT.ordinal()] = 100;
            } catch (NoSuchFieldError unused100) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_BOOLEAN.ordinal()] = 101;
            } catch (NoSuchFieldError unused101) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_BYTE.ordinal()] = 102;
            } catch (NoSuchFieldError unused102) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_CHAR.ordinal()] = 103;
            } catch (NoSuchFieldError unused103) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_SHORT.ordinal()] = 104;
            } catch (NoSuchFieldError unused104) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_WIDE.ordinal()] = 105;
            } catch (NoSuchFieldError unused105) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_OBJECT.ordinal()] = 106;
            } catch (NoSuchFieldError unused106) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_VIRTUAL.ordinal()] = 107;
            } catch (NoSuchFieldError unused107) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_SUPER.ordinal()] = 108;
            } catch (NoSuchFieldError unused108) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_DIRECT.ordinal()] = 109;
            } catch (NoSuchFieldError unused109) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_STATIC.ordinal()] = 110;
            } catch (NoSuchFieldError unused110) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_INTERFACE.ordinal()] = 111;
            } catch (NoSuchFieldError unused111) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_VIRTUAL_RANGE.ordinal()] = 112;
            } catch (NoSuchFieldError unused112) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_SUPER_RANGE.ordinal()] = 113;
            } catch (NoSuchFieldError unused113) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_DIRECT_RANGE.ordinal()] = 114;
            } catch (NoSuchFieldError unused114) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_STATIC_RANGE.ordinal()] = 115;
            } catch (NoSuchFieldError unused115) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_INTERFACE_RANGE.ordinal()] = 116;
            } catch (NoSuchFieldError unused116) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NEG_INT.ordinal()] = 117;
            } catch (NoSuchFieldError unused117) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NOT_INT.ordinal()] = 118;
            } catch (NoSuchFieldError unused118) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NEG_LONG.ordinal()] = 119;
            } catch (NoSuchFieldError unused119) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NOT_LONG.ordinal()] = 120;
            } catch (NoSuchFieldError unused120) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NEG_FLOAT.ordinal()] = 121;
            } catch (NoSuchFieldError unused121) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.NEG_DOUBLE.ordinal()] = 122;
            } catch (NoSuchFieldError unused122) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INT_TO_LONG.ordinal()] = 123;
            } catch (NoSuchFieldError unused123) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INT_TO_FLOAT.ordinal()] = 124;
            } catch (NoSuchFieldError unused124) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INT_TO_DOUBLE.ordinal()] = 125;
            } catch (NoSuchFieldError unused125) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.LONG_TO_INT.ordinal()] = 126;
            } catch (NoSuchFieldError unused126) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DOUBLE_TO_INT.ordinal()] = 127;
            } catch (NoSuchFieldError unused127) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.LONG_TO_FLOAT.ordinal()] = 128;
            } catch (NoSuchFieldError unused128) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DOUBLE_TO_FLOAT.ordinal()] = 129;
            } catch (NoSuchFieldError unused129) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.LONG_TO_DOUBLE.ordinal()] = 130;
            } catch (NoSuchFieldError unused130) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.FLOAT_TO_INT.ordinal()] = 131;
            } catch (NoSuchFieldError unused131) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.FLOAT_TO_LONG.ordinal()] = 132;
            } catch (NoSuchFieldError unused132) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.FLOAT_TO_DOUBLE.ordinal()] = 133;
            } catch (NoSuchFieldError unused133) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DOUBLE_TO_LONG.ordinal()] = 134;
            } catch (NoSuchFieldError unused134) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INT_TO_BYTE.ordinal()] = 135;
            } catch (NoSuchFieldError unused135) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INT_TO_CHAR.ordinal()] = 136;
            } catch (NoSuchFieldError unused136) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INT_TO_SHORT.ordinal()] = 137;
            } catch (NoSuchFieldError unused137) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_INT.ordinal()] = 138;
            } catch (NoSuchFieldError unused138) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_INT.ordinal()] = 139;
            } catch (NoSuchFieldError unused139) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_INT.ordinal()] = 140;
            } catch (NoSuchFieldError unused140) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_INT.ordinal()] = 141;
            } catch (NoSuchFieldError unused141) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_INT.ordinal()] = 142;
            } catch (NoSuchFieldError unused142) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHL_INT.ordinal()] = 143;
            } catch (NoSuchFieldError unused143) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHR_INT.ordinal()] = 144;
            } catch (NoSuchFieldError unused144) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.USHR_INT.ordinal()] = 145;
            } catch (NoSuchFieldError unused145) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AND_INT.ordinal()] = 146;
            } catch (NoSuchFieldError unused146) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.OR_INT.ordinal()] = 147;
            } catch (NoSuchFieldError unused147) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.XOR_INT.ordinal()] = 148;
            } catch (NoSuchFieldError unused148) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_LONG.ordinal()] = 149;
            } catch (NoSuchFieldError unused149) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_LONG.ordinal()] = 150;
            } catch (NoSuchFieldError unused150) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_LONG.ordinal()] = 151;
            } catch (NoSuchFieldError unused151) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_LONG.ordinal()] = 152;
            } catch (NoSuchFieldError unused152) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_LONG.ordinal()] = 153;
            } catch (NoSuchFieldError unused153) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AND_LONG.ordinal()] = 154;
            } catch (NoSuchFieldError unused154) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.OR_LONG.ordinal()] = 155;
            } catch (NoSuchFieldError unused155) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.XOR_LONG.ordinal()] = 156;
            } catch (NoSuchFieldError unused156) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHL_LONG.ordinal()] = 157;
            } catch (NoSuchFieldError unused157) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHR_LONG.ordinal()] = 158;
            } catch (NoSuchFieldError unused158) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.USHR_LONG.ordinal()] = 159;
            } catch (NoSuchFieldError unused159) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_FLOAT.ordinal()] = 160;
            } catch (NoSuchFieldError unused160) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_FLOAT.ordinal()] = 161;
            } catch (NoSuchFieldError unused161) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_FLOAT.ordinal()] = 162;
            } catch (NoSuchFieldError unused162) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_FLOAT.ordinal()] = 163;
            } catch (NoSuchFieldError unused163) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_FLOAT.ordinal()] = 164;
            } catch (NoSuchFieldError unused164) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_DOUBLE.ordinal()] = 165;
            } catch (NoSuchFieldError unused165) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_DOUBLE.ordinal()] = 166;
            } catch (NoSuchFieldError unused166) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_DOUBLE.ordinal()] = 167;
            } catch (NoSuchFieldError unused167) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_DOUBLE.ordinal()] = 168;
            } catch (NoSuchFieldError unused168) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_DOUBLE.ordinal()] = 169;
            } catch (NoSuchFieldError unused169) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_INT_2ADDR.ordinal()] = 170;
            } catch (NoSuchFieldError unused170) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_INT_2ADDR.ordinal()] = 171;
            } catch (NoSuchFieldError unused171) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_INT_2ADDR.ordinal()] = 172;
            } catch (NoSuchFieldError unused172) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_INT_2ADDR.ordinal()] = 173;
            } catch (NoSuchFieldError unused173) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_INT_2ADDR.ordinal()] = 174;
            } catch (NoSuchFieldError unused174) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHL_INT_2ADDR.ordinal()] = 175;
            } catch (NoSuchFieldError unused175) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHR_INT_2ADDR.ordinal()] = 176;
            } catch (NoSuchFieldError unused176) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.USHR_INT_2ADDR.ordinal()] = 177;
            } catch (NoSuchFieldError unused177) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AND_INT_2ADDR.ordinal()] = 178;
            } catch (NoSuchFieldError unused178) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.OR_INT_2ADDR.ordinal()] = 179;
            } catch (NoSuchFieldError unused179) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.XOR_INT_2ADDR.ordinal()] = 180;
            } catch (NoSuchFieldError unused180) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_LONG_2ADDR.ordinal()] = 181;
            } catch (NoSuchFieldError unused181) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_LONG_2ADDR.ordinal()] = 182;
            } catch (NoSuchFieldError unused182) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_LONG_2ADDR.ordinal()] = 183;
            } catch (NoSuchFieldError unused183) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_LONG_2ADDR.ordinal()] = 184;
            } catch (NoSuchFieldError unused184) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_LONG_2ADDR.ordinal()] = 185;
            } catch (NoSuchFieldError unused185) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AND_LONG_2ADDR.ordinal()] = 186;
            } catch (NoSuchFieldError unused186) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.OR_LONG_2ADDR.ordinal()] = 187;
            } catch (NoSuchFieldError unused187) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.XOR_LONG_2ADDR.ordinal()] = 188;
            } catch (NoSuchFieldError unused188) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHL_LONG_2ADDR.ordinal()] = 189;
            } catch (NoSuchFieldError unused189) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHR_LONG_2ADDR.ordinal()] = 190;
            } catch (NoSuchFieldError unused190) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.USHR_LONG_2ADDR.ordinal()] = 191;
            } catch (NoSuchFieldError unused191) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_FLOAT_2ADDR.ordinal()] = 192;
            } catch (NoSuchFieldError unused192) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_FLOAT_2ADDR.ordinal()] = 193;
            } catch (NoSuchFieldError unused193) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_FLOAT_2ADDR.ordinal()] = 194;
            } catch (NoSuchFieldError unused194) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_FLOAT_2ADDR.ordinal()] = 195;
            } catch (NoSuchFieldError unused195) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_FLOAT_2ADDR.ordinal()] = 196;
            } catch (NoSuchFieldError unused196) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_DOUBLE_2ADDR.ordinal()] = 197;
            } catch (NoSuchFieldError unused197) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SUB_DOUBLE_2ADDR.ordinal()] = 198;
            } catch (NoSuchFieldError unused198) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_DOUBLE_2ADDR.ordinal()] = 199;
            } catch (NoSuchFieldError unused199) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_DOUBLE_2ADDR.ordinal()] = 200;
            } catch (NoSuchFieldError unused200) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_DOUBLE_2ADDR.ordinal()] = 201;
            } catch (NoSuchFieldError unused201) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_INT_LIT16.ordinal()] = 202;
            } catch (NoSuchFieldError unused202) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RSUB_INT.ordinal()] = 203;
            } catch (NoSuchFieldError unused203) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_INT_LIT16.ordinal()] = 204;
            } catch (NoSuchFieldError unused204) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_INT_LIT16.ordinal()] = 205;
            } catch (NoSuchFieldError unused205) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_INT_LIT16.ordinal()] = 206;
            } catch (NoSuchFieldError unused206) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AND_INT_LIT16.ordinal()] = 207;
            } catch (NoSuchFieldError unused207) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.OR_INT_LIT16.ordinal()] = 208;
            } catch (NoSuchFieldError unused208) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.XOR_INT_LIT16.ordinal()] = 209;
            } catch (NoSuchFieldError unused209) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.ADD_INT_LIT8.ordinal()] = 210;
            } catch (NoSuchFieldError unused210) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.RSUB_INT_LIT8.ordinal()] = 211;
            } catch (NoSuchFieldError unused211) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.MUL_INT_LIT8.ordinal()] = 212;
            } catch (NoSuchFieldError unused212) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.DIV_INT_LIT8.ordinal()] = 213;
            } catch (NoSuchFieldError unused213) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.REM_INT_LIT8.ordinal()] = 214;
            } catch (NoSuchFieldError unused214) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHL_INT_LIT8.ordinal()] = 215;
            } catch (NoSuchFieldError unused215) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.AND_INT_LIT8.ordinal()] = 216;
            } catch (NoSuchFieldError unused216) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.OR_INT_LIT8.ordinal()] = 217;
            } catch (NoSuchFieldError unused217) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.XOR_INT_LIT8.ordinal()] = 218;
            } catch (NoSuchFieldError unused218) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SHR_INT_LIT8.ordinal()] = 219;
            } catch (NoSuchFieldError unused219) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.USHR_INT_LIT8.ordinal()] = 220;
            } catch (NoSuchFieldError unused220) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_VOLATILE.ordinal()] = 221;
            } catch (NoSuchFieldError unused221) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_VOLATILE.ordinal()] = 222;
            } catch (NoSuchFieldError unused222) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_VOLATILE.ordinal()] = 223;
            } catch (NoSuchFieldError unused223) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_VOLATILE.ordinal()] = 224;
            } catch (NoSuchFieldError unused224) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_OBJECT_VOLATILE.ordinal()] = 225;
            } catch (NoSuchFieldError unused225) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_WIDE_VOLATILE.ordinal()] = 226;
            } catch (NoSuchFieldError unused226) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_WIDE_VOLATILE.ordinal()] = 227;
            } catch (NoSuchFieldError unused227) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_WIDE_VOLATILE.ordinal()] = 228;
            } catch (NoSuchFieldError unused228) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_WIDE_VOLATILE.ordinal()] = 229;
            } catch (NoSuchFieldError unused229) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.THROW_VERIFICATION_ERROR.ordinal()] = 230;
            } catch (NoSuchFieldError unused230) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.EXECUTE_INLINE.ordinal()] = 231;
            } catch (NoSuchFieldError unused231) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.EXECUTE_INLINE_RANGE.ordinal()] = 232;
            } catch (NoSuchFieldError unused232) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_DIRECT_EMPTY.ordinal()] = 233;
            } catch (NoSuchFieldError unused233) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_OBJECT_INIT_RANGE.ordinal()] = 234;
            } catch (NoSuchFieldError unused234) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_QUICK.ordinal()] = 235;
            } catch (NoSuchFieldError unused235) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_WIDE_QUICK.ordinal()] = 236;
            } catch (NoSuchFieldError unused236) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_OBJECT_QUICK.ordinal()] = 237;
            } catch (NoSuchFieldError unused237) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_QUICK.ordinal()] = 238;
            } catch (NoSuchFieldError unused238) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_WIDE_QUICK.ordinal()] = 239;
            } catch (NoSuchFieldError unused239) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_OBJECT_QUICK.ordinal()] = 240;
            } catch (NoSuchFieldError unused240) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_BOOLEAN_QUICK.ordinal()] = 241;
            } catch (NoSuchFieldError unused241) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_BYTE_QUICK.ordinal()] = 242;
            } catch (NoSuchFieldError unused242) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_CHAR_QUICK.ordinal()] = 243;
            } catch (NoSuchFieldError unused243) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_SHORT_QUICK.ordinal()] = 244;
            } catch (NoSuchFieldError unused244) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_BOOLEAN_QUICK.ordinal()] = 245;
            } catch (NoSuchFieldError unused245) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_BYTE_QUICK.ordinal()] = 246;
            } catch (NoSuchFieldError unused246) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_CHAR_QUICK.ordinal()] = 247;
            } catch (NoSuchFieldError unused247) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IGET_SHORT_QUICK.ordinal()] = 248;
            } catch (NoSuchFieldError unused248) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_VIRTUAL_QUICK.ordinal()] = 249;
            } catch (NoSuchFieldError unused249) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_SUPER_QUICK.ordinal()] = 250;
            } catch (NoSuchFieldError unused250) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_VIRTUAL_QUICK_RANGE.ordinal()] = 251;
            } catch (NoSuchFieldError unused251) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.INVOKE_SUPER_QUICK_RANGE.ordinal()] = 252;
            } catch (NoSuchFieldError unused252) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.IPUT_OBJECT_VOLATILE.ordinal()] = 253;
            } catch (NoSuchFieldError unused253) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SGET_OBJECT_VOLATILE.ordinal()] = 254;
            } catch (NoSuchFieldError unused254) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Opcode[Opcode.SPUT_OBJECT_VOLATILE.ordinal()] = 255;
            } catch (NoSuchFieldError unused255) {
            }
            int[] iArr2 = new int[Format.values().length];
            $SwitchMap$org$jf$dexlib2$Format = iArr2;
            try {
                iArr2[Format.Format10x.ordinal()] = 1;
            } catch (NoSuchFieldError unused256) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format21c.ordinal()] = 2;
            } catch (NoSuchFieldError unused257) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format22c.ordinal()] = 3;
            } catch (NoSuchFieldError unused258) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format35c.ordinal()] = 4;
            } catch (NoSuchFieldError unused259) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format3rc.ordinal()] = 5;
            } catch (NoSuchFieldError unused260) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format22cs.ordinal()] = 6;
            } catch (NoSuchFieldError unused261) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format35mi.ordinal()] = 7;
            } catch (NoSuchFieldError unused262) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format35ms.ordinal()] = 8;
            } catch (NoSuchFieldError unused263) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format3rmi.ordinal()] = 9;
            } catch (NoSuchFieldError unused264) {
            }
            try {
                $SwitchMap$org$jf$dexlib2$Format[Format.Format3rms.ordinal()] = 10;
            } catch (NoSuchFieldError unused265) {
            }
        }
    }

    private void analyzeMove(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, analyzedInstruction.getPreInstructionRegisterType(((TwoRegisterInstruction) analyzedInstruction.instruction).getRegisterB()));
    }

    private void analyzeMoveResult(AnalyzedInstruction analyzedInstruction) {
        RegisterType registerType;
        AnalyzedInstruction valueAt = analyzedInstruction.instructionIndex > 0 ? this.analyzedInstructions.valueAt(analyzedInstruction.instructionIndex - 1) : null;
        if (valueAt == null || !valueAt.instruction.getOpcode().setsResult()) {
            throw new AnalysisException(analyzedInstruction.instruction.getOpcode().name + " must occur after an invoke-*/fill-new-array instruction", new Object[0]);
        }
        Reference reference = ((ReferenceInstruction) valueAt.instruction).getReference();
        boolean z = reference instanceof MethodReference;
        ClassPath classPath = this.classPath;
        if (z) {
            registerType = RegisterType.getRegisterType(classPath, ((MethodReference) reference).getReturnType());
        } else {
            registerType = RegisterType.getRegisterType(classPath, (TypeReference) reference);
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeMoveException(AnalyzedInstruction analyzedInstruction) {
        int instructionAddress = getInstructionAddress(analyzedInstruction);
        RegisterType registerType = RegisterType.UNKNOWN_TYPE;
        Iterator<? extends TryBlock<? extends ExceptionHandler>> it = this.methodImpl.getTryBlocks().iterator();
        while (it.hasNext()) {
            Iterator<? extends Object> it2 = it.next().getExceptionHandlers().iterator();
            while (it2.hasNext()) {
                ExceptionHandler exceptionHandler = (ExceptionHandler) it2.next();
                if (exceptionHandler.getHandlerCodeAddress() == instructionAddress) {
                    String exceptionType = exceptionHandler.getExceptionType();
                    ClassPath classPath = this.classPath;
                    if (exceptionType == null) {
                        registerType = RegisterType.getRegisterType(RegisterType.REFERENCE, classPath.getClass("Ljava/lang/Throwable;"));
                    } else {
                        registerType = RegisterType.getRegisterType(RegisterType.REFERENCE, classPath.getClass(exceptionType)).merge(registerType);
                    }
                }
            }
        }
        if (registerType.category == 0) {
            throw new AnalysisException("move-exception must be the first instruction in an exception handler block", new Object[0]);
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeOdexReturnVoid(AnalyzedInstruction analyzedInstruction) {
        analyzeOdexReturnVoid(analyzedInstruction, true);
    }

    private void analyzeOdexReturnVoid(AnalyzedInstruction analyzedInstruction, boolean z) {
        analyzedInstruction.setDeodexedInstruction(new ImmutableInstruction10x(Opcode.RETURN_VOID));
        if (z) {
            analyzeInstruction(analyzedInstruction);
        }
    }

    private void analyzeConst(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterTypeForLiteral(((NarrowLiteralInstruction) analyzedInstruction.instruction).getNarrowLiteral()));
    }

    private void analyzeWideConst(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.LONG_LO_TYPE);
    }

    private void analyzeConstString(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(RegisterType.REFERENCE, this.classPath.getClass("Ljava/lang/String;")));
    }

    private void analyzeConstClass(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(RegisterType.REFERENCE, this.classPath.getClass("Ljava/lang/Class;")));
    }

    private void analyzeCheckCast(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(this.classPath, (TypeReference) ((ReferenceInstruction) analyzedInstruction.instruction).getReference()));
    }

    public static boolean isNotWideningConversion(RegisterType registerType, RegisterType registerType2) {
        if (registerType.type != null && registerType2.type != null) {
            if (registerType.type.isInterface()) {
                return registerType2.type.implementsInterface(registerType.type.getType());
            }
            TypeProto commonSuperclass = registerType2.type.getCommonSuperclass(registerType.type);
            if (!commonSuperclass.getType().equals(registerType.type.getType()) && commonSuperclass.getType().equals(registerType2.type.getType())) {
                return false;
            }
        }
        return true;
    }

    static boolean canPropagateTypeAfterInstanceOf(AnalyzedInstruction analyzedInstruction, AnalyzedInstruction analyzedInstruction2, ClassPath classPath) {
        if (classPath.isArt() && ((Instruction21t) analyzedInstruction2.instruction).getRegisterA() == analyzedInstruction.getDestinationRegister()) {
            RegisterType registerType = RegisterType.getRegisterType(classPath, (TypeReference) ((Instruction22c) analyzedInstruction.getInstruction()).getReference());
            try {
                if (registerType.type != null && !registerType.type.isInterface()) {
                    return isNotWideningConversion(analyzedInstruction2.getPreInstructionRegisterType(((TwoRegisterInstruction) analyzedInstruction.getInstruction()).getRegisterB()), registerType);
                }
            } catch (UnresolvedClassException unused) {
            }
        }
        return false;
    }

    private void analyzeIfEqzNez(AnalyzedInstruction analyzedInstruction) {
        if (this.classPath.isArt() && analyzedInstruction.getInstructionIndex() > 0 && analyzedInstruction.getPredecessorCount() == 1) {
            AnalyzedInstruction first = analyzedInstruction.getPredecessors().first();
            if (first.instruction.getOpcode() == Opcode.INSTANCE_OF) {
                AnalyzedInstruction valueAt = this.analyzedInstructions.valueAt(analyzedInstruction.getInstructionIndex() + 1);
                AnalyzedInstruction analyzedInstruction2 = this.analyzedInstructions.get(getInstructionAddress(analyzedInstruction) + ((Instruction21t) analyzedInstruction.instruction).getCodeOffset());
                RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(((Instruction22c) first.instruction).getRegisterB());
                RegisterType registerType = RegisterType.getRegisterType(this.classPath, (TypeReference) ((Instruction22c) first.instruction).getReference());
                Iterator<Integer> it = analyzedInstruction.getSetRegisters().iterator();
                while (it.hasNext()) {
                    int intValue = it.next().intValue();
                    if (analyzedInstruction.instruction.getOpcode() == Opcode.IF_EQZ) {
                        overridePredecessorRegisterTypeAndPropagateChanges(valueAt, analyzedInstruction, intValue, registerType);
                        overridePredecessorRegisterTypeAndPropagateChanges(analyzedInstruction2, analyzedInstruction, intValue, preInstructionRegisterType);
                    } else {
                        overridePredecessorRegisterTypeAndPropagateChanges(valueAt, analyzedInstruction, intValue, preInstructionRegisterType);
                        overridePredecessorRegisterTypeAndPropagateChanges(analyzedInstruction2, analyzedInstruction, intValue, registerType);
                    }
                }
            }
        }
    }

    private void analyzeInstanceOf(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.BOOLEAN_TYPE);
    }

    private void analyzeArrayLength(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.INTEGER_TYPE);
    }

    private void analyzeNewInstance(AnalyzedInstruction analyzedInstruction) {
        ReferenceInstruction referenceInstruction = (ReferenceInstruction) analyzedInstruction.instruction;
        if (analyzedInstruction.getPostInstructionRegisterType(((OneRegisterInstruction) analyzedInstruction.instruction).getRegisterA()).category != 0) {
            return;
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(RegisterType.UNINIT_REF, RegisterType.getRegisterType(this.classPath, (TypeReference) referenceInstruction.getReference()).type));
    }

    private void analyzeNewArray(AnalyzedInstruction analyzedInstruction) {
        TypeReference typeReference = (TypeReference) ((ReferenceInstruction) analyzedInstruction.instruction).getReference();
        if (typeReference.getType().charAt(0) != '[') {
            throw new AnalysisException("new-array used with non-array type", new Object[0]);
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(this.classPath, typeReference));
    }

    private void analyzeFloatWideCmp(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.BYTE_TYPE);
    }

    private void analyze32BitPrimitiveAget(AnalyzedInstruction analyzedInstruction, RegisterType registerType) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeAgetWide(AnalyzedInstruction analyzedInstruction) {
        RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(((ThreeRegisterInstruction) analyzedInstruction.instruction).getRegisterB());
        if (preInstructionRegisterType.category != 2) {
            if (preInstructionRegisterType.category != 18 || !(preInstructionRegisterType.type instanceof ArrayProto)) {
                throw new AnalysisException("aget-wide used with non-array register: %s", preInstructionRegisterType.toString());
            }
            ArrayProto arrayProto = (ArrayProto) preInstructionRegisterType.type;
            if (arrayProto.dimensions != 1) {
                throw new AnalysisException("aget-wide used with multi-dimensional array: %s", preInstructionRegisterType.toString());
            }
            char charAt = arrayProto.getElementType().charAt(0);
            if (charAt == 'J') {
                setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.LONG_LO_TYPE);
                return;
            } else {
                if (charAt == 'D') {
                    setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.DOUBLE_LO_TYPE);
                    return;
                }
                throw new AnalysisException("aget-wide used with narrow array: %s", preInstructionRegisterType);
            }
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.LONG_LO_TYPE);
    }

    private void analyzeAgetObject(AnalyzedInstruction analyzedInstruction) {
        RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(((ThreeRegisterInstruction) analyzedInstruction.instruction).getRegisterB());
        if (preInstructionRegisterType.category != 2) {
            if (preInstructionRegisterType.category != 18 || !(preInstructionRegisterType.type instanceof ArrayProto)) {
                throw new AnalysisException("aget-object used with non-array register: %s", preInstructionRegisterType.toString());
            }
            setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(RegisterType.REFERENCE, this.classPath.getClass(((ArrayProto) preInstructionRegisterType.type).getImmediateElementType())));
            return;
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.NULL_TYPE);
    }

    private void analyze32BitPrimitiveIgetSget(AnalyzedInstruction analyzedInstruction, RegisterType registerType) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeIgetSgetWideObject(AnalyzedInstruction analyzedInstruction) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, RegisterType.getRegisterType(this.classPath, ((FieldReference) ((ReferenceInstruction) analyzedInstruction.instruction).getReference()).getType()));
    }

    private void analyzeInvokeDirect(AnalyzedInstruction analyzedInstruction) {
        analyzeInvokeDirectCommon(analyzedInstruction, ((FiveRegisterInstruction) analyzedInstruction.instruction).getRegisterC());
    }

    private void analyzeInvokeDirectRange(AnalyzedInstruction analyzedInstruction) {
        analyzeInvokeDirectCommon(analyzedInstruction, ((RegisterRangeInstruction) analyzedInstruction.instruction).getStartRegister());
    }

    private void analyzeInvokeDirectCommon(AnalyzedInstruction analyzedInstruction, int i) {
        if (analyzedInstruction.isInvokeInit()) {
            RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(i);
            if (preInstructionRegisterType.category == 16 || preInstructionRegisterType.category == 17) {
                RegisterType registerType = RegisterType.getRegisterType(RegisterType.REFERENCE, preInstructionRegisterType.type);
                Iterator<Integer> it = analyzedInstruction.getSetRegisters().iterator();
                while (it.hasNext()) {
                    int intValue = it.next().intValue();
                    RegisterType preInstructionRegisterType2 = analyzedInstruction.getPreInstructionRegisterType(intValue);
                    if (preInstructionRegisterType2 == preInstructionRegisterType) {
                        setPostRegisterTypeAndPropagateChanges(analyzedInstruction, intValue, registerType);
                    } else {
                        setPostRegisterTypeAndPropagateChanges(analyzedInstruction, intValue, preInstructionRegisterType2);
                    }
                }
            }
        }
    }

    private void analyzeUnaryOp(AnalyzedInstruction analyzedInstruction, RegisterType registerType) {
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeBinaryOp(AnalyzedInstruction analyzedInstruction, RegisterType registerType, boolean z) {
        if (z) {
            ThreeRegisterInstruction threeRegisterInstruction = (ThreeRegisterInstruction) analyzedInstruction.instruction;
            RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(threeRegisterInstruction.getRegisterB());
            RegisterType preInstructionRegisterType2 = analyzedInstruction.getPreInstructionRegisterType(threeRegisterInstruction.getRegisterC());
            BitSet bitSet = BooleanCategories;
            if (bitSet.get(preInstructionRegisterType.category) && bitSet.get(preInstructionRegisterType2.category)) {
                registerType = RegisterType.BOOLEAN_TYPE;
            }
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeBinary2AddrOp(AnalyzedInstruction analyzedInstruction, RegisterType registerType, boolean z) {
        if (z) {
            TwoRegisterInstruction twoRegisterInstruction = (TwoRegisterInstruction) analyzedInstruction.instruction;
            RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(twoRegisterInstruction.getRegisterA());
            RegisterType preInstructionRegisterType2 = analyzedInstruction.getPreInstructionRegisterType(twoRegisterInstruction.getRegisterB());
            BitSet bitSet = BooleanCategories;
            if (bitSet.get(preInstructionRegisterType.category) && bitSet.get(preInstructionRegisterType2.category)) {
                registerType = RegisterType.BOOLEAN_TYPE;
            }
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    private void analyzeLiteralBinaryOp(AnalyzedInstruction analyzedInstruction, RegisterType registerType, boolean z) {
        int narrowLiteral;
        if (z) {
            if (BooleanCategories.get(analyzedInstruction.getPreInstructionRegisterType(((TwoRegisterInstruction) analyzedInstruction.instruction).getRegisterB()).category) && ((narrowLiteral = ((NarrowLiteralInstruction) analyzedInstruction.instruction).getNarrowLiteral()) == 0 || narrowLiteral == 1)) {
                registerType = RegisterType.BOOLEAN_TYPE;
            }
        }
        setDestinationRegisterTypeAndPropagateChanges(analyzedInstruction, registerType);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private RegisterType getDestTypeForLiteralShiftRight(AnalyzedInstruction analyzedInstruction, boolean z) {
        RegisterType andCheckSourceRegister = getAndCheckSourceRegister(analyzedInstruction, ((TwoRegisterInstruction) analyzedInstruction.instruction).getRegisterB(), Primitive32BitCategories);
        long narrowLiteral = ((NarrowLiteralInstruction) analyzedInstruction.instruction).getNarrowLiteral();
        if (narrowLiteral == 0) {
            return andCheckSourceRegister;
        }
        RegisterType registerType = !z ? RegisterType.INTEGER_TYPE : andCheckSourceRegister;
        long j = narrowLiteral & 31;
        switch (andCheckSourceRegister.category) {
            case 2:
            case 3:
            case 4:
                return RegisterType.NULL_TYPE;
            case 5:
                return registerType;
            case 6:
                return RegisterType.POS_BYTE_TYPE;
            case 7:
                if (z && j >= 8) {
                    return RegisterType.BYTE_TYPE;
                }
                return registerType;
            case 8:
                if (j >= 8) {
                    return RegisterType.POS_BYTE_TYPE;
                }
                return registerType;
            case 9:
                if (j > 8) {
                    return RegisterType.POS_BYTE_TYPE;
                }
                return registerType;
            case 10:
            case 11:
                if (z) {
                    if (j >= 24) {
                        return RegisterType.BYTE_TYPE;
                    }
                    if (j >= 16) {
                        return RegisterType.SHORT_TYPE;
                    }
                } else {
                    if (j > 24) {
                        return RegisterType.POS_BYTE_TYPE;
                    }
                    if (j >= 16) {
                        return RegisterType.CHAR_TYPE;
                    }
                }
                return registerType;
            default:
                return registerType;
        }
    }

    private void analyzeExecuteInline(AnalyzedInstruction analyzedInstruction) {
        Opcode opcode;
        if (this.inlineResolver == null) {
            throw new AnalysisException("Cannot analyze an odexed instruction unless we are deodexing", new Object[0]);
        }
        Instruction35mi instruction35mi = (Instruction35mi) analyzedInstruction.instruction;
        Method resolveExecuteInline = this.inlineResolver.resolveExecuteInline(analyzedInstruction);
        int accessFlags = resolveExecuteInline.getAccessFlags();
        if (AccessFlags.STATIC.isSet(accessFlags)) {
            opcode = Opcode.INVOKE_STATIC;
        } else if (AccessFlags.PRIVATE.isSet(accessFlags)) {
            opcode = Opcode.INVOKE_DIRECT;
        } else {
            opcode = Opcode.INVOKE_VIRTUAL;
        }
        analyzedInstruction.setDeodexedInstruction(new ImmutableInstruction35c(opcode, instruction35mi.getRegisterCount(), instruction35mi.getRegisterC(), instruction35mi.getRegisterD(), instruction35mi.getRegisterE(), instruction35mi.getRegisterF(), instruction35mi.getRegisterG(), resolveExecuteInline));
        analyzeInstruction(analyzedInstruction);
    }

    private void analyzeExecuteInlineRange(AnalyzedInstruction analyzedInstruction) {
        Opcode opcode;
        if (this.inlineResolver == null) {
            throw new AnalysisException("Cannot analyze an odexed instruction unless we are deodexing", new Object[0]);
        }
        Instruction3rmi instruction3rmi = (Instruction3rmi) analyzedInstruction.instruction;
        Method resolveExecuteInline = this.inlineResolver.resolveExecuteInline(analyzedInstruction);
        int accessFlags = resolveExecuteInline.getAccessFlags();
        if (AccessFlags.STATIC.isSet(accessFlags)) {
            opcode = Opcode.INVOKE_STATIC_RANGE;
        } else if (AccessFlags.PRIVATE.isSet(accessFlags)) {
            opcode = Opcode.INVOKE_DIRECT_RANGE;
        } else {
            opcode = Opcode.INVOKE_VIRTUAL_RANGE;
        }
        analyzedInstruction.setDeodexedInstruction(new ImmutableInstruction3rc(opcode, instruction3rmi.getStartRegister(), instruction3rmi.getRegisterCount(), resolveExecuteInline));
        analyzeInstruction(analyzedInstruction);
    }

    private void analyzeInvokeDirectEmpty(AnalyzedInstruction analyzedInstruction) {
        analyzeInvokeDirectEmpty(analyzedInstruction, true);
    }

    private void analyzeInvokeDirectEmpty(AnalyzedInstruction analyzedInstruction, boolean z) {
        Instruction35c instruction35c = (Instruction35c) analyzedInstruction.instruction;
        analyzedInstruction.setDeodexedInstruction(new ImmutableInstruction35c(Opcode.INVOKE_DIRECT, instruction35c.getRegisterCount(), instruction35c.getRegisterC(), instruction35c.getRegisterD(), instruction35c.getRegisterE(), instruction35c.getRegisterF(), instruction35c.getRegisterG(), instruction35c.getReference()));
        if (z) {
            analyzeInstruction(analyzedInstruction);
        }
    }

    private void analyzeInvokeObjectInitRange(AnalyzedInstruction analyzedInstruction) {
        analyzeInvokeObjectInitRange(analyzedInstruction, true);
    }

    private void analyzeInvokeObjectInitRange(AnalyzedInstruction analyzedInstruction, boolean z) {
        Instruction immutableInstruction3rc;
        Instruction3rc instruction3rc = (Instruction3rc) analyzedInstruction.instruction;
        int startRegister = instruction3rc.getStartRegister();
        if (startRegister < 16) {
            immutableInstruction3rc = new ImmutableInstruction35c(Opcode.INVOKE_DIRECT, 1, startRegister, 0, 0, 0, 0, instruction3rc.getReference());
        } else {
            immutableInstruction3rc = new ImmutableInstruction3rc(Opcode.INVOKE_DIRECT_RANGE, startRegister, 1, instruction3rc.getReference());
        }
        analyzedInstruction.setDeodexedInstruction(immutableInstruction3rc);
        if (z) {
            analyzeInstruction(analyzedInstruction);
        }
    }

    private boolean analyzeIputIgetQuick(AnalyzedInstruction analyzedInstruction) {
        Instruction22cs instruction22cs = (Instruction22cs) analyzedInstruction.instruction;
        int fieldOffset = instruction22cs.getFieldOffset();
        RegisterType andCheckSourceRegister = getAndCheckSourceRegister(analyzedInstruction, instruction22cs.getRegisterB(), ReferenceOrUninitCategories);
        if (andCheckSourceRegister.category == 2) {
            return false;
        }
        TypeProto typeProto = andCheckSourceRegister.type;
        FieldReference fieldByOffset = this.classPath.getClass(typeProto.getType()).getFieldByOffset(fieldOffset);
        if (fieldByOffset == null) {
            throw new AnalysisException("Could not resolve the field in class %s at offset %d", andCheckSourceRegister.type.getType(), Integer.valueOf(fieldOffset));
        }
        ClassDef classDef = this.classPath.getClassDef(this.method.getDefiningClass());
        if (!TypeUtils.canAccessClass(classDef.getType(), this.classPath.getClassDef(fieldByOffset.getDefiningClass()))) {
            ClassDef classDef2 = this.classPath.getClassDef(typeProto.getType());
            while (!TypeUtils.canAccessClass(classDef.getType(), classDef2)) {
                String superclass = classDef2.getSuperclass();
                if (superclass == null) {
                    throw new ExceptionWithContext("Couldn't find accessible class while resolving field %s", fieldByOffset);
                }
                classDef2 = this.classPath.getClassDef(superclass);
            }
            FieldReference fieldByOffset2 = this.classPath.getClass(classDef2.getType()).getFieldByOffset(fieldOffset);
            if (fieldByOffset2 == null) {
                throw new ExceptionWithContext("Couldn't find accessible class while resolving field %s", fieldByOffset);
            }
            fieldByOffset = new ImmutableFieldReference(classDef2.getType(), fieldByOffset2.getName(), fieldByOffset2.getType());
        }
        analyzedInstruction.setDeodexedInstruction(new ImmutableInstruction22c(this.classPath.getFieldInstructionMapper().getAndCheckDeodexedOpcode(fieldByOffset.getType(), instruction22cs.getOpcode()), (byte) instruction22cs.getRegisterA(), (byte) instruction22cs.getRegisterB(), fieldByOffset));
        analyzeInstruction(analyzedInstruction);
        return true;
    }

    private boolean analyzeInvokeVirtual(AnalyzedInstruction analyzedInstruction, boolean z) {
        MethodReference methodReference;
        Instruction immutableInstruction35c;
        if (!this.normalizeVirtualMethods) {
            return true;
        }
        if (z) {
            methodReference = (MethodReference) ((Instruction3rc) analyzedInstruction.instruction).getReference();
        } else {
            methodReference = (MethodReference) ((Instruction35c) analyzedInstruction.instruction).getReference();
        }
        MethodReference normalizeMethodReference = normalizeMethodReference(methodReference);
        if (normalizeMethodReference != null && !normalizeMethodReference.equals(methodReference)) {
            if (z) {
                Instruction3rc instruction3rc = (Instruction3rc) analyzedInstruction.instruction;
                immutableInstruction35c = new ImmutableInstruction3rc(instruction3rc.getOpcode(), instruction3rc.getStartRegister(), instruction3rc.getRegisterCount(), normalizeMethodReference);
            } else {
                Instruction35c instruction35c = (Instruction35c) analyzedInstruction.instruction;
                immutableInstruction35c = new ImmutableInstruction35c(instruction35c.getOpcode(), instruction35c.getRegisterCount(), instruction35c.getRegisterC(), instruction35c.getRegisterD(), instruction35c.getRegisterE(), instruction35c.getRegisterF(), instruction35c.getRegisterG(), normalizeMethodReference);
            }
            analyzedInstruction.setDeodexedInstruction(immutableInstruction35c);
        }
        return true;
    }

    private boolean analyzeInvokeVirtualQuick(AnalyzedInstruction analyzedInstruction, boolean z, boolean z2) {
        int vtableIndex;
        int registerC;
        MethodReference methodByVtableIndex;
        Opcode opcode;
        Instruction immutableInstruction35c;
        Opcode opcode2;
        MethodReference normalizeMethodReference;
        if (z2) {
            Instruction3rms instruction3rms = (Instruction3rms) analyzedInstruction.instruction;
            vtableIndex = instruction3rms.getVtableIndex();
            registerC = instruction3rms.getStartRegister();
        } else {
            Instruction35ms instruction35ms = (Instruction35ms) analyzedInstruction.instruction;
            vtableIndex = instruction35ms.getVtableIndex();
            registerC = instruction35ms.getRegisterC();
        }
        RegisterType andCheckSourceRegister = getAndCheckSourceRegister(analyzedInstruction, registerC, ReferenceOrUninitCategories);
        TypeProto typeProto = andCheckSourceRegister.type;
        if (andCheckSourceRegister.category == 2) {
            return false;
        }
        if (z) {
            TypeProto typeProto2 = this.classPath.getClass(this.method.getDefiningClass());
            String superclass = typeProto2.getSuperclass();
            if (superclass != null) {
                typeProto2 = this.classPath.getClass(superclass);
            }
            methodByVtableIndex = typeProto2.getMethodByVtableIndex(vtableIndex);
        } else {
            methodByVtableIndex = typeProto.getMethodByVtableIndex(vtableIndex);
        }
        if (methodByVtableIndex == null) {
            throw new AnalysisException("Could not resolve the method in class %s at index %d", andCheckSourceRegister.type.getType(), Integer.valueOf(vtableIndex));
        }
        ClassDef classDef = this.classPath.getClassDef(this.method.getDefiningClass());
        if (this.classPath.getClass(methodByVtableIndex.getDefiningClass()).isInterface()) {
            methodByVtableIndex = new ReparentedMethodReference(methodByVtableIndex, typeProto.getType());
        } else if (!z && !TypeUtils.canAccessClass(classDef.getType(), this.classPath.getClassDef(methodByVtableIndex.getDefiningClass()))) {
            ClassDef classDef2 = this.classPath.getClassDef(typeProto.getType());
            while (!TypeUtils.canAccessClass(classDef.getType(), classDef2)) {
                String superclass2 = classDef2.getSuperclass();
                if (superclass2 == null) {
                    throw new ExceptionWithContext("Couldn't find accessible class while resolving method %s", methodByVtableIndex);
                }
                classDef2 = this.classPath.getClassDef(superclass2);
            }
            Method methodByVtableIndex2 = this.classPath.getClass(classDef2.getType()).getMethodByVtableIndex(vtableIndex);
            if (methodByVtableIndex2 == null) {
                throw new ExceptionWithContext("Couldn't find accessible class while resolving method %s", methodByVtableIndex);
            }
            methodByVtableIndex = new ImmutableMethodReference(classDef2.getType(), methodByVtableIndex2.getName(), methodByVtableIndex2.getParameterTypes(), methodByVtableIndex2.getReturnType());
        }
        MethodReference methodReference = (!this.normalizeVirtualMethods || (normalizeMethodReference = normalizeMethodReference(methodByVtableIndex)) == null) ? methodByVtableIndex : normalizeMethodReference;
        if (z2) {
            Instruction3rms instruction3rms2 = (Instruction3rms) analyzedInstruction.instruction;
            if (z) {
                opcode2 = Opcode.INVOKE_SUPER_RANGE;
            } else {
                opcode2 = Opcode.INVOKE_VIRTUAL_RANGE;
            }
            immutableInstruction35c = new ImmutableInstruction3rc(opcode2, instruction3rms2.getStartRegister(), instruction3rms2.getRegisterCount(), methodReference);
        } else {
            Instruction35ms instruction35ms2 = (Instruction35ms) analyzedInstruction.instruction;
            if (z) {
                opcode = Opcode.INVOKE_SUPER;
            } else {
                opcode = Opcode.INVOKE_VIRTUAL;
            }
            immutableInstruction35c = new ImmutableInstruction35c(opcode, instruction35ms2.getRegisterCount(), instruction35ms2.getRegisterC(), instruction35ms2.getRegisterD(), instruction35ms2.getRegisterE(), instruction35ms2.getRegisterF(), instruction35ms2.getRegisterG(), methodReference);
        }
        analyzedInstruction.setDeodexedInstruction(immutableInstruction35c);
        analyzeInstruction(analyzedInstruction);
        return true;
    }

    private boolean analyzePutGetVolatile(AnalyzedInstruction analyzedInstruction) {
        return analyzePutGetVolatile(analyzedInstruction, true);
    }

    private boolean analyzePutGetVolatile(AnalyzedInstruction analyzedInstruction, boolean z) {
        Instruction immutableInstruction22c;
        FieldReference fieldReference = (FieldReference) ((ReferenceInstruction) analyzedInstruction.instruction).getReference();
        String type = fieldReference.getType();
        Opcode opcode = analyzedInstruction.instruction.getOpcode();
        Opcode andCheckDeodexedOpcode = this.classPath.getFieldInstructionMapper().getAndCheckDeodexedOpcode(type, opcode);
        if (opcode.isStaticFieldAccessor()) {
            immutableInstruction22c = new ImmutableInstruction21c(andCheckDeodexedOpcode, ((OneRegisterInstruction) analyzedInstruction.instruction).getRegisterA(), fieldReference);
        } else {
            TwoRegisterInstruction twoRegisterInstruction = (TwoRegisterInstruction) analyzedInstruction.instruction;
            immutableInstruction22c = new ImmutableInstruction22c(andCheckDeodexedOpcode, twoRegisterInstruction.getRegisterA(), twoRegisterInstruction.getRegisterB(), fieldReference);
        }
        analyzedInstruction.setDeodexedInstruction(immutableInstruction22c);
        if (!z) {
            return true;
        }
        analyzeInstruction(analyzedInstruction);
        return true;
    }

    private static RegisterType getAndCheckSourceRegister(AnalyzedInstruction analyzedInstruction, int i, BitSet bitSet) {
        RegisterType preInstructionRegisterType = analyzedInstruction.getPreInstructionRegisterType(i);
        checkRegister(preInstructionRegisterType, i, bitSet);
        BitSet bitSet2 = WideLowCategories;
        if (bitSet == bitSet2) {
            checkRegister(preInstructionRegisterType, i, bitSet2);
            checkWidePair(i, analyzedInstruction);
            int i2 = i + 1;
            checkRegister(analyzedInstruction.getPreInstructionRegisterType(i2), i2, WideHighCategories);
        }
        return preInstructionRegisterType;
    }

    private static void checkRegister(RegisterType registerType, int i, BitSet bitSet) {
        if (!bitSet.get(registerType.category)) {
            throw new AnalysisException(String.format("Invalid register type %s for register v%d.", registerType.toString(), Integer.valueOf(i)), new Object[0]);
        }
    }

    private static void checkWidePair(int i, AnalyzedInstruction analyzedInstruction) {
        if (i + 1 >= analyzedInstruction.postRegisterMap.length) {
            throw new AnalysisException(String.format("v%d cannot be used as the first register in a wide registerpair because it is the last register.", Integer.valueOf(i)), new Object[0]);
        }
    }

    private MethodReference normalizeMethodReference(MethodReference methodReference) {
        Method methodByVtableIndex;
        TypeProto typeProto = this.classPath.getClass(methodReference.getDefiningClass());
        try {
            int findMethodIndexInVtable = typeProto.findMethodIndexInVtable(methodReference);
            if (findMethodIndexInVtable < 0) {
                return null;
            }
            ClassProto classProto = (ClassProto) this.classPath.getClass(this.method.getDefiningClass());
            Method methodByVtableIndex2 = typeProto.getMethodByVtableIndex(findMethodIndexInVtable);
            while (true) {
                String superclass = typeProto.getSuperclass();
                if (superclass == null || (methodByVtableIndex = (typeProto = this.classPath.getClass(superclass)).getMethodByVtableIndex(findMethodIndexInVtable)) == null) {
                    break;
                }
                if (!methodByVtableIndex.equals(methodByVtableIndex2) && AnalyzedMethodUtil.canAccess(classProto, methodByVtableIndex, false, false, true)) {
                    methodByVtableIndex2 = methodByVtableIndex;
                }
            }
            return methodByVtableIndex2;
        } catch (UnresolvedClassException unused) {
            return null;
        }
    }

    private static class ReparentedMethodReference extends BaseMethodReference {
        private final MethodReference baseReference;
        private final String definingClass;

        public ReparentedMethodReference(MethodReference methodReference, String str) {
            this.baseReference = methodReference;
            this.definingClass = str;
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
        public String getName() {
            return this.baseReference.getName();
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference
        public List<? extends CharSequence> getParameterTypes() {
            return this.baseReference.getParameterTypes();
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method
        public String getReturnType() {
            return this.baseReference.getReturnType();
        }

        @Override // org.p017jf.dexlib2.iface.reference.MethodReference, org.p017jf.dexlib2.iface.Method, org.p017jf.dexlib2.iface.Member
        public String getDefiningClass() {
            return this.definingClass;
        }
    }
}
