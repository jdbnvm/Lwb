package com.reandroid.dex.ins;

import com.reandroid.dex.common.DexUtils;
import com.reandroid.dex.data.InstructionList;
import com.reandroid.dex.data.MethodDef;
import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.Key;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.program.Instruction;

/* loaded from: classes2.dex */
class InsConstCommentHelper {
    InsConstCommentHelper() {
    }

    public static String getCommentForConstNumber(SizeXIns sizeXIns) {
        TypeKey findDataTypeFromNextInsLazy;
        if (!(sizeXIns instanceof ConstNumber)) {
            return null;
        }
        long dataAsLong = sizeXIns.getDataAsLong();
        if (dataAsLong == 0 || (findDataTypeFromNextInsLazy = findDataTypeFromNextInsLazy(sizeXIns)) == null) {
            return null;
        }
        if (TypeKey.TYPE_D.equals(findDataTypeFromNextInsLazy)) {
            return Double.toString(Double.longBitsToDouble(dataAsLong));
        }
        if (TypeKey.TYPE_F.equals(findDataTypeFromNextInsLazy)) {
            return Float.intBitsToFloat((int) dataAsLong) + "f";
        }
        if (TypeKey.TYPE_C.equals(findDataTypeFromNextInsLazy)) {
            return safeQuotedChar((char) dataAsLong);
        }
        return null;
    }

    private static String safeQuotedChar(char c) {
        if (c == '\n') {
            return "'\\n'";
        }
        if (c == '\r') {
            return "'\\r'";
        }
        if (c == '\t') {
            return "'\\t'";
        }
        if (c == '\b') {
            return "'\\b'";
        }
        if (c == '\f') {
            return "'\\f'";
        }
        return DexUtils.quoteChar(c);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static TypeKey findDataTypeFromNextInsLazy(SizeXIns sizeXIns) {
        InstructionList instructionList = sizeXIns.getInstructionList();
        TypeKey typeKey = null;
        if (instructionList == null) {
            return null;
        }
        Instruction instruction = instructionList.get(sizeXIns.getIndex() + 1);
        if ((instruction instanceof RegistersSet) && (instruction instanceof SizeXIns)) {
            int register = ((RegistersSet) sizeXIns).getRegister();
            if (indexOfRegister(register, (RegistersSet) instruction) < 0) {
                return null;
            }
            String name = instruction.getOpcode().getName();
            if (name.contains("float")) {
                return TypeKey.TYPE_F;
            }
            if (name.contains("double")) {
                return TypeKey.TYPE_D;
            }
            SizeXIns sizeXIns2 = (SizeXIns) instruction;
            typeKey = findDataTypeFromFieldInsLazy(sizeXIns2);
            if (typeKey == null) {
                typeKey = findDataTypeFromInvokeInsLazy(register, sizeXIns2);
            }
            if (typeKey == null) {
                return findDataTypeFromReturnInsLazy(sizeXIns2);
            }
        }
        return typeKey;
    }

    private static TypeKey findDataTypeFromReturnInsLazy(SizeXIns sizeXIns) {
        MethodDef methodDef;
        MethodKey key;
        if (!sizeXIns.getOpcode().isReturn() || (methodDef = sizeXIns.getMethodDef()) == null || (key = methodDef.getKey()) == null) {
            return null;
        }
        return key.getReturnType();
    }

    private static TypeKey findDataTypeFromFieldInsLazy(SizeXIns sizeXIns) {
        Key key = sizeXIns.getKey();
        if ((key instanceof FieldKey) && sizeXIns.getOpcode().isFieldPut()) {
            return ((FieldKey) key).getType();
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static TypeKey findDataTypeFromInvokeInsLazy(int i, SizeXIns sizeXIns) {
        Key key = sizeXIns.getKey();
        if (!(key instanceof MethodKey)) {
            return null;
        }
        MethodKey methodKey = (MethodKey) key;
        return methodKey.getParameter(methodKey.getParameterIndex(indexOfRegister(i, (RegistersSet) sizeXIns)));
    }

    private static int indexOfRegister(int i, RegistersSet registersSet) {
        int registersCount = registersSet.getRegistersCount();
        for (int i2 = 0; i2 < registersCount; i2++) {
            if (i == registersSet.getRegister(i2)) {
                return i2;
            }
        }
        return -1;
    }
}
