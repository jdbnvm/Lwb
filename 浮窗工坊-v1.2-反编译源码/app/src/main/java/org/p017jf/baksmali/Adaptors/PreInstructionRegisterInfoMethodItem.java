package org.p017jf.baksmali.Adaptors;

import java.io.IOException;
import java.util.BitSet;
import java.util.Iterator;
import org.p017jf.baksmali.formatter.BaksmaliWriter;
import org.p017jf.dexlib2.analysis.AnalyzedInstruction;
import org.p017jf.dexlib2.analysis.MethodAnalyzer;
import org.p017jf.dexlib2.analysis.RegisterType;
import org.p017jf.dexlib2.iface.instruction.FiveRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.RegisterRangeInstruction;
import org.p017jf.dexlib2.iface.instruction.ThreeRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.TwoRegisterInstruction;

/* loaded from: classes3.dex */
public class PreInstructionRegisterInfoMethodItem extends MethodItem {
    private final AnalyzedInstruction analyzedInstruction;
    private final MethodAnalyzer methodAnalyzer;
    private final RegisterFormatter registerFormatter;
    private final int registerInfo;

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public double getSortOrder() {
        return 99.9d;
    }

    public PreInstructionRegisterInfoMethodItem(int i, MethodAnalyzer methodAnalyzer, RegisterFormatter registerFormatter, AnalyzedInstruction analyzedInstruction, int i2) {
        super(i2);
        this.registerInfo = i;
        this.methodAnalyzer = methodAnalyzer;
        this.registerFormatter = registerFormatter;
        this.analyzedInstruction = analyzedInstruction;
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0065  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0056  */
    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        BitSet bitSet;
        int registerCount = this.analyzedInstruction.getRegisterCount();
        BitSet bitSet2 = new BitSet(registerCount);
        int i = this.registerInfo;
        BitSet bitSet3 = null;
        if ((i & 1) != 0) {
            bitSet2.set(0, registerCount);
        } else if ((i & 2) != 0) {
            bitSet2.set(0, registerCount);
        } else {
            if ((i & 8) != 0) {
                addArgsRegs(bitSet2);
            }
            int i2 = this.registerInfo;
            if ((i2 & 32) != 0) {
                if (this.analyzedInstruction.isBeginningInstruction()) {
                    addParamRegs(bitSet2, registerCount);
                }
                bitSet = new BitSet(registerCount);
                addMergeRegs(bitSet, registerCount);
                if ((this.registerInfo & 64) == 0) {
                    if (bitSet == null) {
                        bitSet = new BitSet(registerCount);
                        addMergeRegs(bitSet, registerCount);
                    }
                    bitSet3 = bitSet;
                    bitSet2.or(bitSet3);
                } else if (bitSet != null) {
                    bitSet2.or(bitSet);
                } else {
                    bitSet3 = bitSet;
                }
                return writeRegisterInfo(baksmaliWriter, bitSet2, bitSet3);
            }
            if ((i2 & 64) != 0 && this.analyzedInstruction.isBeginningInstruction()) {
                addParamRegs(bitSet2, registerCount);
            }
        }
        bitSet = null;
        if ((this.registerInfo & 64) == 0) {
        }
        return writeRegisterInfo(baksmaliWriter, bitSet2, bitSet3);
    }

    private void addArgsRegs(BitSet bitSet) {
        boolean z = this.analyzedInstruction.getInstruction() instanceof RegisterRangeInstruction;
        AnalyzedInstruction analyzedInstruction = this.analyzedInstruction;
        if (z) {
            RegisterRangeInstruction registerRangeInstruction = (RegisterRangeInstruction) analyzedInstruction.getInstruction();
            bitSet.set(registerRangeInstruction.getStartRegister(), registerRangeInstruction.getStartRegister() + registerRangeInstruction.getRegisterCount());
            return;
        }
        boolean z2 = analyzedInstruction.getInstruction() instanceof FiveRegisterInstruction;
        AnalyzedInstruction analyzedInstruction2 = this.analyzedInstruction;
        if (z2) {
            FiveRegisterInstruction fiveRegisterInstruction = (FiveRegisterInstruction) analyzedInstruction2.getInstruction();
            int registerCount = fiveRegisterInstruction.getRegisterCount();
            if (registerCount != 1) {
                if (registerCount != 2) {
                    if (registerCount != 3) {
                        if (registerCount != 4) {
                            if (registerCount != 5) {
                                return;
                            } else {
                                bitSet.set(fiveRegisterInstruction.getRegisterG());
                            }
                        }
                        bitSet.set(fiveRegisterInstruction.getRegisterF());
                    }
                    bitSet.set(fiveRegisterInstruction.getRegisterE());
                }
                bitSet.set(fiveRegisterInstruction.getRegisterD());
            }
            bitSet.set(fiveRegisterInstruction.getRegisterC());
            return;
        }
        boolean z3 = analyzedInstruction2.getInstruction() instanceof ThreeRegisterInstruction;
        AnalyzedInstruction analyzedInstruction3 = this.analyzedInstruction;
        if (z3) {
            ThreeRegisterInstruction threeRegisterInstruction = (ThreeRegisterInstruction) analyzedInstruction3.getInstruction();
            bitSet.set(threeRegisterInstruction.getRegisterA());
            bitSet.set(threeRegisterInstruction.getRegisterB());
            bitSet.set(threeRegisterInstruction.getRegisterC());
            return;
        }
        boolean z4 = analyzedInstruction3.getInstruction() instanceof TwoRegisterInstruction;
        AnalyzedInstruction analyzedInstruction4 = this.analyzedInstruction;
        if (z4) {
            TwoRegisterInstruction twoRegisterInstruction = (TwoRegisterInstruction) analyzedInstruction4.getInstruction();
            bitSet.set(twoRegisterInstruction.getRegisterA());
            bitSet.set(twoRegisterInstruction.getRegisterB());
        } else if (analyzedInstruction4.getInstruction() instanceof OneRegisterInstruction) {
            bitSet.set(((OneRegisterInstruction) this.analyzedInstruction.getInstruction()).getRegisterA());
        }
    }

    private void addMergeRegs(BitSet bitSet, int i) {
        if (this.analyzedInstruction.getPredecessorCount() > 1) {
            for (int i2 = 0; i2 < i; i2++) {
                RegisterType preInstructionRegisterType = this.analyzedInstruction.getPreInstructionRegisterType(i2);
                Iterator<AnalyzedInstruction> it = this.analyzedInstruction.getPredecessors().iterator();
                while (it.hasNext()) {
                    RegisterType predecessorRegisterType = this.analyzedInstruction.getPredecessorRegisterType(it.next(), i2);
                    if (predecessorRegisterType.category != 0 && !predecessorRegisterType.equals(preInstructionRegisterType)) {
                        bitSet.set(i2);
                    }
                }
            }
        }
    }

    private void addParamRegs(BitSet bitSet, int i) {
        bitSet.set(i - this.methodAnalyzer.getParamRegisterCount(), i);
    }

    private void writeFullMerge(BaksmaliWriter baksmaliWriter, int i) throws IOException {
        this.registerFormatter.writeTo(baksmaliWriter, i);
        baksmaliWriter.write(61);
        this.analyzedInstruction.getPreInstructionRegisterType(i).writeTo(baksmaliWriter);
        baksmaliWriter.write(":merge{");
        boolean z = true;
        for (AnalyzedInstruction analyzedInstruction : this.analyzedInstruction.getPredecessors()) {
            RegisterType predecessorRegisterType = this.analyzedInstruction.getPredecessorRegisterType(analyzedInstruction, i);
            if (!z) {
                baksmaliWriter.write(44);
            }
            if (analyzedInstruction.getInstructionIndex() == -1) {
                baksmaliWriter.write("Start:");
            } else {
                baksmaliWriter.write("0x");
                baksmaliWriter.writeUnsignedLongAsHex(this.methodAnalyzer.getInstructionAddress(analyzedInstruction));
                baksmaliWriter.write(58);
            }
            predecessorRegisterType.writeTo(baksmaliWriter);
            z = false;
        }
        baksmaliWriter.write(125);
    }

    private boolean writeRegisterInfo(BaksmaliWriter baksmaliWriter, BitSet bitSet, BitSet bitSet2) throws IOException {
        int nextSetBit = bitSet.nextSetBit(0);
        if (nextSetBit < 0) {
            return false;
        }
        baksmaliWriter.write(35);
        boolean z = false;
        boolean z2 = true;
        while (nextSetBit >= 0) {
            if (bitSet2 != null && bitSet2.get(nextSetBit)) {
                if (!z2) {
                    baksmaliWriter.write(10);
                    baksmaliWriter.write(35);
                }
                writeFullMerge(baksmaliWriter, nextSetBit);
                z = true;
            } else {
                if (z) {
                    baksmaliWriter.write(10);
                    baksmaliWriter.write(35);
                    z = false;
                }
                RegisterType preInstructionRegisterType = this.analyzedInstruction.getPreInstructionRegisterType(nextSetBit);
                this.registerFormatter.writeTo(baksmaliWriter, nextSetBit);
                baksmaliWriter.write(61);
                preInstructionRegisterType.writeTo(baksmaliWriter);
                baksmaliWriter.write(59);
            }
            nextSetBit = bitSet.nextSetBit(nextSetBit + 1);
            z2 = false;
        }
        return true;
    }
}
