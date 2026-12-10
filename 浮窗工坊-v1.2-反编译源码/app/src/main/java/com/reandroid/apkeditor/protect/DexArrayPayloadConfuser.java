package com.reandroid.apkeditor.protect;

import com.reandroid.dex.ins.InsArrayData;
import com.reandroid.dex.ins.Opcode;
import com.reandroid.dex.model.DexInstruction;
import com.reandroid.dex.model.DexMethod;
import java.util.Random;

/* loaded from: classes2.dex */
public class DexArrayPayloadConfuser extends DexConfuseTask {
    private final Random mRandom;

    @Override // com.reandroid.apkeditor.protect.DexConfuseTask
    public int confuseLevel() {
        return 1;
    }

    public DexArrayPayloadConfuser() {
        super("array-data-confuser: ");
        this.mRandom = new Random();
    }

    @Override // com.reandroid.apkeditor.protect.DexConfuseTask
    public boolean apply(DexMethod dexMethod) {
        if (isBlankOrAlreadyConfused(dexMethod)) {
            return false;
        }
        InsArrayData insArrayData = (InsArrayData) dexMethod.addInstruction(Opcode.ARRAY_PAYLOAD).getIns();
        insArrayData.setWidth(getRandomWidth());
        insArrayData.setSize(getRandomCount());
        int size = insArrayData.size();
        for (int i = 0; i < size; i++) {
            fillRandom(insArrayData.get(i).getBytes());
        }
        return true;
    }

    private boolean isBlankOrAlreadyConfused(DexMethod dexMethod) {
        int instructionsCount = dexMethod.getInstructionsCount();
        if (instructionsCount == 0) {
            return true;
        }
        DexInstruction instruction = dexMethod.getInstruction(instructionsCount - 1);
        if (!instruction.m153is(Opcode.ARRAY_PAYLOAD)) {
            return false;
        }
        int width = ((InsArrayData) instruction.getIns()).getWidth();
        return width == 0 || width > 8 || width % 2 == 1;
    }

    private void fillRandom(byte[] bArr) {
        int random = getRandom();
        int length = bArr.length;
        for (int i = 0; i < length; i++) {
            if (random == 0) {
                random = getRandom();
            }
            bArr[i] = (byte) (random & 255);
            random >>>= 8;
        }
    }

    private int getRandomWidth() {
        int nextInt = this.mRandom.nextInt(16);
        int i = nextInt + 3;
        return i % 2 == 0 ? nextInt + 4 : i;
    }

    private int getRandomCount() {
        return this.mRandom.nextInt(6) + 1;
    }

    private int getRandom() {
        return this.mRandom.nextInt(Integer.MAX_VALUE);
    }
}
