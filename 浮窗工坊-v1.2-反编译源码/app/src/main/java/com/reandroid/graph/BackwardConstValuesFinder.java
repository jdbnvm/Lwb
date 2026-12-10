package com.reandroid.graph;

import com.reandroid.dex.common.RegisterType;
import com.reandroid.dex.ins.Opcode;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.model.DexCatch;
import com.reandroid.dex.model.DexInstruction;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.collection.ComputeIterator;
import com.reandroid.utils.collection.EmptyList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.function.Function;

/* loaded from: classes2.dex */
public class BackwardConstValuesFinder {
    private final Set<Integer> mDiscoveredAddresses = new HashSet();
    private List<DexInstruction> mResults;

    public Object findSingleConstValue(int i, DexInstruction dexInstruction) {
        Object[] findConstValues = findConstValues(i, dexInstruction);
        if (findConstValues == null || findConstValues.length != 1) {
            return null;
        }
        return findConstValues[0];
    }

    public Object[] findConstValues(int i, DexInstruction dexInstruction) {
        TypeKey arrayDimension;
        if (dexInstruction.isMethodInvoke()) {
            arrayDimension = dexInstruction.getKeyAsMethod().getParameter(i);
        } else if (dexInstruction.isFieldOp()) {
            arrayDimension = dexInstruction.getKeyAsField().getType();
        } else if (dexInstruction.m153is(Opcode.FILLED_NEW_ARRAY) || dexInstruction.m153is(Opcode.FILLED_NEW_ARRAY_RANGE)) {
            arrayDimension = ((TypeKey) dexInstruction.getKey()).setArrayDimension(0);
        } else if (!dexInstruction.isArrayOp()) {
            arrayDimension = null;
        } else if (i == 2) {
            arrayDimension = TypeKey.TYPE_I;
        } else {
            arrayDimension = Opcode.typeOfArrayOperation(dexInstruction.getOpcode());
            if (i == 1 && arrayDimension != null) {
                arrayDimension = arrayDimension.setArrayDimension(1);
            }
        }
        List<DexInstruction> findForParameter = findForParameter(dexInstruction, i);
        int size = findForParameter.size();
        Object[] objArr = new Object[size];
        for (int i2 = 0; i2 < size; i2++) {
            objArr[i2] = findForParameter.get(i2).getAsConstValue(arrayDimension);
        }
        return objArr;
    }

    public List<DexInstruction> findForParameter(DexInstruction dexInstruction, int i) {
        int i2;
        if (i < 0 || i > dexInstruction.getRegistersCount()) {
            throw new IndexOutOfBoundsException("Invalid parameter index: " + i + ", expecting: 0 - " + dexInstruction.getRegistersCount());
        }
        if (dexInstruction.isMethodInvoke()) {
            i2 = dexInstruction.getKeyAsMethod().getRegister(i);
            if (!dexInstruction.isMethodInvokeStatic()) {
                i2++;
            }
        } else {
            i2 = i;
        }
        int register = dexInstruction.getRegister(i2);
        if (!dexInstruction.usesRegister(register, RegisterType.READ)) {
            throw new IllegalArgumentException("Instruction doesn't read register at register index: " + i);
        }
        return findForRegister(dexInstruction, register);
    }

    public List<DexInstruction> findForRegister(DexInstruction dexInstruction, int i) {
        reset();
        scanPrevious(dexInstruction, i, false);
        List<DexInstruction> results = getResults();
        reset();
        return results;
    }

    private void scanPrevious(DexInstruction dexInstruction, int i, boolean z) {
        if (!addDiscovered(dexInstruction) || dexInstruction.isReturn() || dexInstruction.m153is(Opcode.THROW)) {
            return;
        }
        if (z || !dexInstruction.isGoto()) {
            if (dexInstruction.usesRegister(i, RegisterType.WRITE)) {
                if (dexInstruction.isMove()) {
                    i = dexInstruction.getRegister(1);
                } else {
                    addResult(dexInstruction);
                    return;
                }
            }
            Iterator<DexInstruction> tryForCatchPoint = getTryForCatchPoint(dexInstruction);
            while (tryForCatchPoint.hasNext()) {
                scanPrevious(tryForCatchPoint.next(), i, false);
            }
            Iterator<DexInstruction> targetingInstructions = dexInstruction.getTargetingInstructions();
            while (targetingInstructions.hasNext()) {
                scanPrevious(targetingInstructions.next(), i, true);
            }
            DexInstruction targetingSwitch = dexInstruction.getTargetingSwitch();
            if (targetingSwitch != null) {
                scanPrevious(targetingSwitch, i, false);
            } else {
                scanPrevious(dexInstruction.getPrevious(), i, false);
            }
        }
    }

    private Iterator<DexInstruction> getTryForCatchPoint(DexInstruction dexInstruction) {
        return ComputeIterator.m186of(dexInstruction.getTargetingCatches(), new Function() { // from class: com.reandroid.graph.BackwardConstValuesFinder$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                DexInstruction first;
                first = ((DexCatch) obj).getDexTry().getFirst();
                return first;
            }
        });
    }

    private void reset() {
        this.mResults = null;
        this.mDiscoveredAddresses.clear();
    }

    private List<DexInstruction> getResults() {
        List<DexInstruction> list = this.mResults;
        return list == null ? EmptyList.m188of() : list;
    }

    private void addResult(DexInstruction dexInstruction) {
        if (dexInstruction != null) {
            List list = this.mResults;
            if (list == null) {
                list = new ArrayCollection(2);
                this.mResults = list;
            }
            list.add(dexInstruction);
        }
    }

    private boolean addDiscovered(DexInstruction dexInstruction) {
        if (dexInstruction != null) {
            return this.mDiscoveredAddresses.add(Integer.valueOf(dexInstruction.getAddress()));
        }
        return false;
    }
}
