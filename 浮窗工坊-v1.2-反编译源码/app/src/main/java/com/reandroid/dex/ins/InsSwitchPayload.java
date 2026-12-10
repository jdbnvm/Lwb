package com.reandroid.dex.ins;

import com.reandroid.arsc.item.IntegerReference;
import com.reandroid.dex.common.Register;
import com.reandroid.dex.common.RegistersTable;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.ins.SwitchEntry;
import com.reandroid.dex.program.Instruction;
import com.reandroid.dex.program.InstructionLabel;
import com.reandroid.dex.program.InstructionLabelSet;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliRegion;
import com.reandroid.utils.ObjectsUtil;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public abstract class InsSwitchPayload<T extends SwitchEntry> extends PayloadData<T> implements InstructionLabelSet, SmaliRegion, SmaliFormat {
    private InsSwitch insSwitch;

    public abstract Opcode<? extends InsSwitch> getSwitchOpcode();

    public InsSwitchPayload(int i, Opcode<?> opcode) {
        super(i, opcode);
    }

    @Override // com.reandroid.dex.ins.Ins
    public void updateTargetAddress() {
        super.updateTargetAddress();
        getSwitch().setTargetInstruction(this);
        getSwitch().updateTargetAddress();
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            ((SwitchEntry) it.next()).updateTargetAddress();
        }
    }

    @Override // com.reandroid.dex.ins.Ins
    void linkTargetInstruction() {
        super.linkTargetInstruction();
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            ((SwitchEntry) it.next()).getTargetInstruction();
        }
    }

    @Override // com.reandroid.dex.ins.Ins
    void detachTargetInstructions() {
        super.detachTargetInstructions();
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            ((SwitchEntry) it.next()).setTargetInstruction(null);
        }
    }

    @Override // com.reandroid.dex.ins.PayloadData
    public Iterator<IntegerReference> getReferences() {
        return (Iterator) ObjectsUtil.cast(iterator());
    }

    public InsSwitch getSwitch() {
        InsSwitch insSwitch = this.insSwitch;
        if (insSwitch == null) {
            insSwitch = findOnReferencingLabels();
            if (insSwitch == null) {
                insSwitch = findByAddress();
            }
            this.insSwitch = insSwitch;
            if (insSwitch != null) {
                insSwitch.setPayload(this);
            }
        }
        return insSwitch;
    }

    public void setSwitch(InsSwitch insSwitch) {
        if (insSwitch == null) {
            this.insSwitch = null;
        } else {
            if (getSwitchOpcode() != insSwitch.getOpcode()) {
                throw new ClassCastException("Incompatible switch opcode: '" + getSwitchOpcode() + "' vs '" + insSwitch.getOpcode() + "'");
            }
            this.insSwitch = insSwitch;
            addReferencingLabel(insSwitch);
            insSwitch.setPayload(this);
        }
    }

    private InsSwitch findOnReferencingLabels() {
        Iterator<InstructionLabel> referencingLabels = getReferencingLabels();
        while (referencingLabels.hasNext()) {
            Instruction mo7810getOwnerInstruction = referencingLabels.next().mo7810getOwnerInstruction();
            if (mo7810getOwnerInstruction instanceof InsSwitch) {
                InsSwitch insSwitch = (InsSwitch) mo7810getOwnerInstruction;
                if (insSwitch.getOpcode() == getSwitchOpcode()) {
                    return insSwitch;
                }
            }
        }
        return null;
    }

    private InsSwitch findByAddress() {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return null;
        }
        Iterator it = instructionList.iterator(getSwitchOpcode());
        int address = getAddress();
        while (it.hasNext()) {
            InsSwitch insSwitch = (InsSwitch) it.next();
            if (insSwitch.getTargetAddress() == address) {
                return insSwitch;
            }
        }
        return null;
    }

    public boolean replaceByIfEq() {
        InstructionList instructionList = getInstructionList();
        RegistersTable registersTable = instructionList.getRegistersTable();
        int localRegistersCount = registersTable.getLocalRegistersCount();
        InsSwitch insSwitch = getSwitch();
        if (!registersTable.ensureLocalRegistersCount(localRegistersCount + 1)) {
            List<Register> localFreeRegisters = instructionList.getLocalFreeRegisters(insSwitch.getIndex());
            if (localFreeRegisters.isEmpty()) {
                return false;
            }
            localRegistersCount = localFreeRegisters.get(0).getValue();
        }
        if (localRegistersCount > 15) {
            return false;
        }
        replaceByIfEq(localRegistersCount);
        return true;
    }

    public void replaceByIfEq(int i) {
        InsSwitch insSwitch = getSwitch();
        InsBlockList insBlockList = getInsBlockList();
        Object link = insBlockList.link(new Object());
        linkTargetInstruction();
        Iterator<T> it = iterator();
        while (it.hasNext()) {
            ((SwitchEntry) it.next()).addEquivalentIfEq(i);
        }
        InstructionList instructionList = getInstructionList();
        instructionList.remove(insSwitch);
        instructionList.remove(this);
        insBlockList.unlinkLocked(link);
    }
}
