package com.reandroid.dex.common;

/* loaded from: classes2.dex */
public class RegisterFormat {
    public static final RegisterFormat NONE;
    public static final RegisterFormat OUT;
    public static final RegisterFormat OUT_RANGE;
    public static final RegisterFormat READ16;
    public static final RegisterFormat READ4W_READ4;
    public static final RegisterFormat READ4_READ4;
    public static final RegisterFormat READ8;
    public static final RegisterFormat READ8W;
    public static final RegisterFormat READ8W_READ8_READ8;
    public static final RegisterFormat READ8_READ8_READ8;
    public static final RegisterFormat RW4W_READ4;
    public static final RegisterFormat RW4W_READ4W;
    public static final RegisterFormat RW4_READ4;
    public static final RegisterFormat WRITE16W_READ16W;
    public static final RegisterFormat WRITE16_READ16;
    public static final RegisterFormat WRITE4;
    public static final RegisterFormat WRITE4W_READ4;
    public static final RegisterFormat WRITE4W_READ4W;
    public static final RegisterFormat WRITE4_READ4;
    public static final RegisterFormat WRITE4_READ4W;
    public static final RegisterFormat WRITE8;
    public static final RegisterFormat WRITE8W;
    public static final RegisterFormat WRITE8W_READ16W;
    public static final RegisterFormat WRITE8W_READ8W_READ8;
    public static final RegisterFormat WRITE8W_READ8W_READ8W;
    public static final RegisterFormat WRITE8W_READ8_READ8;
    public static final RegisterFormat WRITE8_READ16;
    public static final RegisterFormat WRITE8_READ8;
    public static final RegisterFormat WRITE8_READ8W_READ8W;
    public static final RegisterFormat WRITE8_READ8_READ8;
    private final int[] limits;
    private final String name;
    private final RegisterType[] types;
    private final boolean[] wide;

    public boolean equals(Object obj) {
        return obj == this;
    }

    public boolean isOut() {
        return false;
    }

    public boolean isRange() {
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    static {
        RegisterType[] registerTypeArr = {RegisterType.READ};
        RegisterType[] registerTypeArr2 = {RegisterType.READ, RegisterType.READ};
        RegisterType[] registerTypeArr3 = {RegisterType.READ, RegisterType.READ, RegisterType.READ};
        RegisterType[] registerTypeArr4 = {RegisterType.f324RW, RegisterType.READ};
        RegisterType[] registerTypeArr5 = {RegisterType.WRITE};
        RegisterType[] registerTypeArr6 = {RegisterType.WRITE, RegisterType.READ};
        RegisterType[] registerTypeArr7 = {RegisterType.WRITE, RegisterType.READ, RegisterType.READ};
        int[] iArr = {255};
        int[] iArr2 = {15, 15};
        int[] iArr3 = {255, 65535};
        int[] iArr4 = {65535, 65535};
        int[] iArr5 = {255, 255, 255};
        boolean[] zArr = {true};
        boolean[] zArr2 = {true, false};
        boolean[] zArr3 = {true, true};
        boolean[] zArr4 = {true, false, false};
        NONE = new RegisterFormat("NONE", null, null);
        READ8 = new RegisterFormat("READ8", registerTypeArr, iArr);
        READ8W = new RegisterFormat("READ8W", registerTypeArr, iArr, zArr);
        READ16 = new RegisterFormat("READ16", registerTypeArr, new int[]{65535});
        WRITE4 = new RegisterFormat("WRITE4", registerTypeArr5, new int[]{15});
        WRITE8 = new RegisterFormat("WRITE8", registerTypeArr5, iArr);
        WRITE8W = new RegisterFormat("WRITE8W", registerTypeArr5, iArr, zArr);
        READ4_READ4 = new RegisterFormat("READ4_READ4", registerTypeArr2, iArr2);
        READ4W_READ4 = new RegisterFormat("READ4W_READ4", registerTypeArr2, iArr2, zArr2);
        READ8_READ8_READ8 = new RegisterFormat("READ8_READ8_READ8", registerTypeArr3, iArr5);
        READ8W_READ8_READ8 = new RegisterFormat("READ8W_READ8_READ8", registerTypeArr3, iArr5, zArr4);
        RW4_READ4 = new RegisterFormat("RW4_READ4", registerTypeArr4, iArr2);
        RW4W_READ4 = new RegisterFormat("RW4W_READ4", registerTypeArr4, iArr2, zArr2);
        RW4W_READ4W = new RegisterFormat("RW4W_READ4W", registerTypeArr4, iArr2, zArr3);
        WRITE4_READ4 = new RegisterFormat("WRITE4_READ4", registerTypeArr6, iArr2);
        WRITE4_READ4W = new RegisterFormat("WRITE4_READ4W", registerTypeArr6, iArr2, new boolean[]{false, true});
        WRITE4W_READ4 = new RegisterFormat("WRITE4W_READ4", registerTypeArr6, iArr2, zArr2);
        WRITE4W_READ4W = new RegisterFormat("WRITE4W_READ4W", registerTypeArr6, iArr2, zArr3);
        WRITE8_READ8 = new RegisterFormat("WRITE8_READ8", registerTypeArr6, new int[]{255, 255});
        WRITE8_READ16 = new RegisterFormat("WRITE8_READ16", registerTypeArr6, iArr3);
        WRITE8W_READ16W = new RegisterFormat("WRITE8W_READ16W", registerTypeArr6, iArr3, zArr3);
        WRITE16_READ16 = new RegisterFormat("WRITE16_READ16", registerTypeArr6, iArr4);
        WRITE16W_READ16W = new RegisterFormat("WRITE16W_READ16W", registerTypeArr6, iArr4, zArr3);
        WRITE8_READ8_READ8 = new RegisterFormat("WRITE8_READ8_READ8", registerTypeArr7, iArr5);
        WRITE8_READ8W_READ8W = new RegisterFormat("WRITE8_READ8W_READ8W", registerTypeArr7, iArr5, new boolean[]{false, true, true});
        WRITE8W_READ8_READ8 = new RegisterFormat("WRITE8W_READ8_READ8", registerTypeArr7, iArr5, zArr4);
        WRITE8W_READ8W_READ8 = new RegisterFormat("WRITE8W_READ8W_READ8", registerTypeArr7, iArr5, new boolean[]{true, true, false});
        WRITE8W_READ8W_READ8W = new RegisterFormat("WRITE8W_READ8W_READ8W", registerTypeArr7, iArr5, new boolean[]{true, true, true});
        OUT = new RegisterFormat("OUT", null, 0 == true ? 1 : 0) { // from class: com.reandroid.dex.common.RegisterFormat.1
            @Override // com.reandroid.dex.common.RegisterFormat
            public boolean isOut() {
                return true;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public boolean isWide(int i) {
                return false;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public int limit(int i) {
                return 15;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public RegisterType get(int i) {
                return RegisterType.READ;
            }
        };
        OUT_RANGE = new RegisterFormat("OUT_RANGE", 0 == true ? 1 : 0, 0 == true ? 1 : 0) { // from class: com.reandroid.dex.common.RegisterFormat.2
            @Override // com.reandroid.dex.common.RegisterFormat
            public boolean isOut() {
                return true;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public boolean isRange() {
                return true;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public boolean isWide(int i) {
                return false;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public int limit(int i) {
                return 65535;
            }

            @Override // com.reandroid.dex.common.RegisterFormat
            public RegisterType get(int i) {
                return RegisterType.READ;
            }
        };
    }

    RegisterFormat(String str, RegisterType[] registerTypeArr, int[] iArr) {
        this(str, registerTypeArr, iArr, null);
    }

    RegisterFormat(String str, RegisterType[] registerTypeArr, int[] iArr, boolean[] zArr) {
        this.name = str;
        this.types = registerTypeArr;
        this.limits = iArr;
        this.wide = zArr;
    }

    public RegisterType get(int i) {
        RegisterType[] registerTypeArr = this.types;
        if (registerTypeArr == null || i < 0 || i >= registerTypeArr.length) {
            return null;
        }
        return registerTypeArr[i];
    }

    public int size() {
        RegisterType[] registerTypeArr = this.types;
        if (registerTypeArr != null) {
            return registerTypeArr.length;
        }
        return 0;
    }

    public int limit(int i) {
        int[] iArr = this.limits;
        if (iArr == null || i < 0 || i > iArr.length) {
            return 0;
        }
        return iArr[i];
    }

    public boolean isWide(int i) {
        boolean[] zArr = this.wide;
        if (zArr == null || i < 0 || i > zArr.length) {
            return false;
        }
        return zArr[i];
    }

    public int hashCode() {
        RegisterType[] registerTypeArr = this.types;
        return ((registerTypeArr != null ? 961 + registerTypeArr.length : 31) * 31) + this.name.hashCode();
    }

    public String toString() {
        return this.name;
    }
}
