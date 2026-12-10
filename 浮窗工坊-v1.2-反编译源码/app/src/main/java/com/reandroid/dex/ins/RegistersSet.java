package com.reandroid.dex.ins;

import com.reandroid.dex.common.RegisterFormat;

/* loaded from: classes2.dex */
public interface RegistersSet {
    public static final RegistersSet NO_REGISTERS = new RegistersSet() { // from class: com.reandroid.dex.ins.RegistersSet.1
        @Override // com.reandroid.dex.ins.RegistersSet
        public int getRegister() {
            return -1;
        }

        @Override // com.reandroid.dex.ins.RegistersSet
        public int getRegister(int i) {
            return -1;
        }

        @Override // com.reandroid.dex.ins.RegistersSet
        public int getRegistersCount() {
            return 0;
        }

        @Override // com.reandroid.dex.ins.RegistersSet
        public void setRegister(int i, int i2) {
        }

        @Override // com.reandroid.dex.ins.RegistersSet
        public void setRegistersCount(int i) {
        }

        @Override // com.reandroid.dex.ins.RegistersSet
        public RegisterFormat getRegisterFormat() {
            return RegisterFormat.NONE;
        }
    };

    int getRegister(int i);

    int getRegistersCount();

    void setRegister(int i, int i2);

    void setRegistersCount(int i);

    default int getRegister() {
        return getRegister(0);
    }

    default void setRegister(int i) {
        setRegister(0, i);
    }

    default RegisterFormat getRegisterFormat() {
        throw new RuntimeException("getRegisterFormat not implemented at: " + getClass());
    }

    default boolean removeRegisterAt(int i) {
        int registersCount;
        if (i < 0 || i >= (registersCount = getRegistersCount())) {
            return false;
        }
        int i2 = registersCount - 1;
        if (getRegisterFormat().isRange()) {
            if (i == 0) {
                setRegister(getRegister() + 1);
                return true;
            }
            if (i != i2) {
                return false;
            }
            setRegistersCount(i2);
            return true;
        }
        while (i < i2) {
            int i3 = i + 1;
            setRegister(i, getRegister(i3));
            i = i3;
        }
        setRegister(i2, 0);
        setRegistersCount(i2);
        return true;
    }

    default int[] getRegisters() {
        int registersCount = getRegistersCount();
        int[] iArr = registersCount == 0 ? null : new int[registersCount];
        for (int i = 0; i < registersCount; i++) {
            iArr[i] = getRegister(i);
        }
        return iArr;
    }

    default void setRegisters(int[] iArr) {
        int length = iArr == null ? 0 : iArr.length;
        setRegistersCount(length);
        for (int i = 0; i < length; i++) {
            setRegister(i, iArr[i]);
        }
    }
}
