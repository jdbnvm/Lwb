package com.reandroid.dex.ins;

import com.reandroid.dex.data.InstructionList;
import java.util.Iterator;

/* loaded from: classes2.dex */
public abstract class InsSwitch extends Ins31t {
    private InsSwitchPayload<?> switchPayload;

    public abstract Opcode<? extends InsSwitchPayload<?>> getPayloadOpcode();

    public InsSwitch(Opcode<?> opcode) {
        super(opcode);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public InsSwitchPayload<? extends SwitchEntry> getPayload() {
        InsSwitchPayload insSwitchPayload = this.switchPayload;
        InsSwitchPayload insSwitchPayload2 = insSwitchPayload;
        if (insSwitchPayload == null) {
            InsSwitchPayload findByAddress = findByAddress();
            insSwitchPayload2 = findByAddress;
            if (findByAddress != null) {
                this.switchPayload = findByAddress;
                findByAddress.setSwitch(this);
                insSwitchPayload2 = findByAddress;
            }
        }
        return insSwitchPayload2;
    }

    public void setPayload(InsSwitchPayload<?> insSwitchPayload) {
        this.switchPayload = insSwitchPayload;
        setTargetAddress(insSwitchPayload.getAddress());
    }

    private InsSwitchPayload<?> findByAddress() {
        InstructionList instructionList = getInstructionList();
        if (instructionList == null) {
            return null;
        }
        Iterator it = instructionList.iterator(getPayloadOpcode());
        int targetAddress = getTargetAddress();
        while (it.hasNext()) {
            InsSwitchPayload<?> insSwitchPayload = (InsSwitchPayload) it.next();
            if (insSwitchPayload.getAddress() == targetAddress) {
                return insSwitchPayload;
            }
        }
        return null;
    }
}
