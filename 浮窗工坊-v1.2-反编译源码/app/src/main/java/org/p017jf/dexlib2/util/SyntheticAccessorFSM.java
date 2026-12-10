package org.p017jf.dexlib2.util;

import java.util.List;
import org.p017jf.dexlib2.Opcodes;
import org.p017jf.dexlib2.analysis.RegisterType;
import org.p017jf.dexlib2.iface.instruction.Instruction;
import org.p017jf.dexlib2.iface.instruction.OneRegisterInstruction;
import org.p017jf.dexlib2.iface.instruction.WideLiteralInstruction;

/* loaded from: classes3.dex */
public class SyntheticAccessorFSM {
    public static final int ADD = 7;
    public static final int AND = 12;
    public static final int DIV = 10;
    public static final int DOUBLE = 3;
    public static final int FLOAT = 2;
    public static final int INT = 0;
    public static final int LONG = 1;
    public static final int MUL = 9;
    public static final int NEGATIVE_ONE = -1;

    /* renamed from: OR */
    public static final int f411OR = 13;
    public static final int OTHER = 0;
    public static final int POSITIVE_ONE = 1;
    public static final int REM = 11;
    public static final int SHL = 15;
    public static final int SHR = 16;
    public static final int SUB = 8;
    static final int SyntheticAccessorFSM_en_main = 1;
    static final int SyntheticAccessorFSM_error = 0;
    static final int SyntheticAccessorFSM_first_final = 17;
    static final int SyntheticAccessorFSM_start = 1;
    public static final int USHR = 17;
    public static final int XOR = 14;
    private final Opcodes opcodes;
    private static final byte[] _SyntheticAccessorFSM_actions = init__SyntheticAccessorFSM_actions_0();
    private static final short[] _SyntheticAccessorFSM_key_offsets = init__SyntheticAccessorFSM_key_offsets_0();
    private static final short[] _SyntheticAccessorFSM_trans_keys = init__SyntheticAccessorFSM_trans_keys_0();
    private static final byte[] _SyntheticAccessorFSM_single_lengths = init__SyntheticAccessorFSM_single_lengths_0();
    private static final byte[] _SyntheticAccessorFSM_range_lengths = init__SyntheticAccessorFSM_range_lengths_0();
    private static final short[] _SyntheticAccessorFSM_index_offsets = init__SyntheticAccessorFSM_index_offsets_0();
    private static final byte[] _SyntheticAccessorFSM_indicies = init__SyntheticAccessorFSM_indicies_0();
    private static final byte[] _SyntheticAccessorFSM_trans_targs = init__SyntheticAccessorFSM_trans_targs_0();
    private static final byte[] _SyntheticAccessorFSM_trans_actions = init__SyntheticAccessorFSM_trans_actions_0();

    private static byte[] init__SyntheticAccessorFSM_actions_0() {
        return new byte[]{0, 1, 0, 1, 1, 1, 2, 1, RegisterType.LONG_HI, 1, RegisterType.DOUBLE_LO, 1, RegisterType.DOUBLE_HI, 1, RegisterType.UNINIT_REF, 1, RegisterType.UNINIT_THIS, 1, RegisterType.REFERENCE, 1, RegisterType.CONFLICTED, 1, 20, 1, 21, 1, 25, 2, 3, 7, 2, 4, 7, 2, 5, 7, 2, 6, 7, 2, 8, 12, 2, 9, 12, 2, 10, 12, 2, RegisterType.FLOAT, 12, 2, 22, 23, 2, 22, 24, 2, 22, 25, 2, 22, 26, 2, 22, 27, 2, 22, 28};
    }

    private static short[] init__SyntheticAccessorFSM_key_offsets_0() {
        return new short[]{0, 0, 12, 82, 98, 102, 104, 166, 172, 174, 180, 184, 190, 192, 196, 198, 201, 203};
    }

    private static short[] init__SyntheticAccessorFSM_trans_keys_0() {
        return new short[]{82, 88, 89, 95, 96, 102, 103, 109, 110, 114, 116, 120, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 177, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 201, 202, 203, 204, 206, 207, 208, 216, 15, 17, 18, 25, 129, 143, 144, 176, 178, 205, 144, 145, 155, 156, 166, 167, 171, 172, 176, 177, 187, 188, 198, 199, 203, 204, 89, 95, 103, 109, 15, 17, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 177, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 201, 202, 203, 204, 206, 207, 144, 176, 178, 205, 89, 95, 103, 109, 129, 143, 15, 17, 89, 95, 103, 109, 129, 143, 89, 95, 103, 109, 89, 95, 103, 109, 129, 143, 15, 17, 89, 95, 103, 109, 15, 17, 14, 10, 12, 15, 17, 0};
    }

    private static byte[] init__SyntheticAccessorFSM_single_lengths_0() {
        return new byte[]{0, 0, 60, RegisterType.UNINIT_REF, 0, 0, 58, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0};
    }

    private static byte[] init__SyntheticAccessorFSM_range_lengths_0() {
        return new byte[]{0, 6, 5, 0, 2, 1, 2, 3, 1, 3, 2, 3, 1, 2, 1, 1, 1, 0};
    }

    private static short[] init__SyntheticAccessorFSM_index_offsets_0() {
        return new short[]{0, 0, 7, 73, 90, 93, 95, 156, 160, 162, 166, 169, 173, 175, 178, 180, 183, 185};
    }

    private static byte[] init__SyntheticAccessorFSM_indicies_0() {
        return new byte[]{0, 2, 0, 2, 3, 3, 1, 8, 9, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, RegisterType.REFERENCE, RegisterType.CONFLICTED, 9, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, 20, 21, 9, 10, RegisterType.FLOAT, 22, 23, 9, 10, RegisterType.FLOAT, 8, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, RegisterType.REFERENCE, RegisterType.CONFLICTED, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, 20, 21, 10, RegisterType.FLOAT, 22, 23, 10, RegisterType.FLOAT, 24, 24, 4, 5, 6, 7, 9, 1, 25, 26, 27, 28, 29, 30, 31, 32, 25, 26, 27, 28, 29, 30, 31, 32, 1, 33, 33, 1, 34, 1, 8, 9, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, RegisterType.REFERENCE, RegisterType.CONFLICTED, 9, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, 20, 21, 9, 10, RegisterType.FLOAT, 22, 23, 9, 10, RegisterType.FLOAT, 8, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, RegisterType.REFERENCE, RegisterType.CONFLICTED, 10, RegisterType.FLOAT, 12, RegisterType.LONG_HI, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, 20, 21, 10, RegisterType.FLOAT, 22, 23, 10, RegisterType.FLOAT, 7, 9, 1, 35, 35, 36, 1, 37, 1, 35, 35, 38, 1, 35, 35, 1, 39, 39, 40, 1, 41, 1, 39, 39, 1, 42, 1, 44, 43, 1, 45, 1, 1, 0};
    }

    private static byte[] init__SyntheticAccessorFSM_trans_targs_0() {
        return new byte[]{2, 0, RegisterType.DOUBLE_LO, RegisterType.DOUBLE_HI, RegisterType.UNINIT_THIS, 3, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, RegisterType.FLOAT, 4, 4, 4, 4, 4, 4, 4, 4, 5, RegisterType.UNINIT_THIS, 8, 9, RegisterType.UNINIT_THIS, 10, 12, RegisterType.LONG_HI, RegisterType.UNINIT_THIS, RegisterType.UNINIT_THIS, RegisterType.UNINIT_REF, RegisterType.UNINIT_THIS, RegisterType.UNINIT_THIS};
    }

    private static byte[] init__SyntheticAccessorFSM_trans_actions_0() {
        return new byte[]{0, 0, 1, 0, 51, 3, 0, 27, 39, 7, 9, RegisterType.FLOAT, RegisterType.LONG_HI, RegisterType.DOUBLE_HI, RegisterType.UNINIT_THIS, RegisterType.CONFLICTED, 21, 23, 30, 42, 33, 45, 36, 48, 5, 27, 39, 30, 42, 33, 45, 36, 48, 1, 63, 1, 0, 66, 0, 1, 0, 60, 54, 0, 25, 57};
    }

    public SyntheticAccessorFSM(Opcodes opcodes) {
        this.opcodes = opcodes;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:102:0x01ad A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0104  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x01b6 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x01b1 A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r12v7, types: [int] */
    /* JADX WARN: Type inference failed for: r16v3, types: [int] */
    /* JADX WARN: Type inference failed for: r16v4, types: [int] */
    /* JADX WARN: Type inference failed for: r16v6, types: [int] */
    /* JADX WARN: Type inference failed for: r16v7, types: [int] */
    /* JADX WARN: Type inference failed for: r18v1, types: [int] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int test(List<? extends Instruction> list) {
        int i;
        int i2;
        short s;
        int i3;
        short s2;
        byte b;
        int incrementType;
        int size = list.size();
        int i4 = -1;
        int i5 = 1;
        int i6 = -1;
        int i7 = -1;
        long j = 0;
        byte b2 = 1;
        int i8 = 0;
        int i9 = 0;
        int i10 = -1;
        int i11 = -1;
        while (true) {
            if (i8 != 0) {
                if (i8 != i5) {
                    if (i8 != 2) {
                        return i4;
                    }
                    i = i5;
                    if (b2 == 0) {
                        i5 = i;
                        i8 = 5;
                    } else {
                        i9++;
                        if (i9 == size) {
                            return i4;
                        }
                        i5 = i;
                        i8 = i5;
                    }
                }
            } else if (i9 == size) {
                i8 = 4;
            } else if (b2 == 0) {
                i8 = 5;
            }
            short s3 = _SyntheticAccessorFSM_key_offsets[b2];
            short s4 = _SyntheticAccessorFSM_index_offsets[b2];
            byte b3 = _SyntheticAccessorFSM_single_lengths[b2];
            if (b3 > 0) {
                ?? r18 = s3 + b3;
                i2 = 2;
                int i12 = r18 - 1;
                i = i5;
                int i13 = s3;
                while (i12 >= i13) {
                    int i14 = i13 + ((i12 - i13) >> 1);
                    i3 = i4;
                    short shortValue = this.opcodes.getOpcodeValue(list.get(i9).getOpcode()).shortValue();
                    short[] sArr = _SyntheticAccessorFSM_trans_keys;
                    int i15 = i12;
                    if (shortValue < sArr[i14]) {
                        i12 = i14 - 1;
                    } else if (this.opcodes.getOpcodeValue(list.get(i9).getOpcode()).shortValue() > sArr[i14]) {
                        i13 = i14 + 1;
                        i12 = i15;
                    } else {
                        s2 = s4 + (i14 - s3);
                        byte b4 = _SyntheticAccessorFSM_indicies[s2];
                        b2 = _SyntheticAccessorFSM_trans_targs[b4];
                        b = _SyntheticAccessorFSM_trans_actions[b4];
                        if (b == 0) {
                            int i16 = b + 1;
                            byte b5 = _SyntheticAccessorFSM_actions[b];
                            int i17 = i10;
                            int i18 = i11;
                            while (true) {
                                ?? r12 = b5 - 1;
                                if (b5 > 0) {
                                    int i19 = i16 + 1;
                                    switch (_SyntheticAccessorFSM_actions[i16]) {
                                        case 0:
                                            i6 = ((OneRegisterInstruction) list.get(i9)).getRegisterA();
                                            b5 = r12;
                                            i16 = i19;
                                        case 1:
                                            j = ((WideLiteralInstruction) list.get(i9)).getWideLiteral();
                                            b5 = r12;
                                            i16 = i19;
                                        case 2:
                                            j = ((WideLiteralInstruction) list.get(i9)).getWideLiteral();
                                            i17 = 7;
                                        case 3:
                                        case 8:
                                            i18 = 0;
                                            b5 = r12;
                                            i16 = i19;
                                        case 4:
                                        case 9:
                                            i18 = i;
                                            b5 = r12;
                                            i16 = i19;
                                        case 5:
                                        case 10:
                                            i18 = i2;
                                            b5 = r12;
                                            i16 = i19;
                                        case 6:
                                        case 11:
                                            i18 = 3;
                                            b5 = r12;
                                            i16 = i19;
                                        case 7:
                                            i17 = 7;
                                            b5 = r12;
                                            i16 = i19;
                                        case 12:
                                            i17 = 8;
                                            b5 = r12;
                                            i16 = i19;
                                        case 13:
                                            i17 = 9;
                                            b5 = r12;
                                            i16 = i19;
                                        case 14:
                                            i17 = 10;
                                            b5 = r12;
                                            i16 = i19;
                                        case 15:
                                            i17 = 11;
                                            b5 = r12;
                                            i16 = i19;
                                        case 16:
                                            i17 = 12;
                                            b5 = r12;
                                            i16 = i19;
                                        case 17:
                                            i17 = 13;
                                            b5 = r12;
                                            i16 = i19;
                                        case 18:
                                            i17 = 14;
                                            b5 = r12;
                                            i16 = i19;
                                        case 19:
                                            i17 = 15;
                                            b5 = r12;
                                            i16 = i19;
                                        case 20:
                                            i17 = 16;
                                            b5 = r12;
                                            i16 = i19;
                                        case 21:
                                            i17 = 17;
                                            b5 = r12;
                                            i16 = i19;
                                        case 22:
                                            i7 = ((OneRegisterInstruction) list.get(i9)).getRegisterA();
                                            b5 = r12;
                                            i16 = i19;
                                        case 23:
                                            i9++;
                                            i11 = i18;
                                            i4 = i;
                                            i5 = i4;
                                            break;
                                        case 24:
                                            i9++;
                                            i11 = i18;
                                            i5 = i;
                                            i4 = i2;
                                            break;
                                        case 25:
                                            i9++;
                                            i11 = i18;
                                            i5 = i;
                                            i4 = 0;
                                            break;
                                        case 26:
                                            incrementType = getIncrementType(i17, i18, j, i6, i7);
                                            i3 = incrementType;
                                            b5 = r12;
                                            i16 = i19;
                                        case 27:
                                            incrementType = getIncrementType(i17, i18, j, i6, i7);
                                            i3 = incrementType;
                                            b5 = r12;
                                            i16 = i19;
                                        case 28:
                                            i9++;
                                            i4 = i17;
                                            i11 = i18;
                                            i5 = i;
                                            i8 = 5;
                                            i10 = i4;
                                            break;
                                        default:
                                            b5 = r12;
                                            i16 = i19;
                                    }
                                    return i4;
                                }
                                i11 = i18;
                                i4 = i3;
                                i10 = i17;
                            }
                            i8 = 5;
                            i10 = i17;
                        } else {
                            i4 = i3;
                        }
                        if (b2 == 0) {
                        }
                    }
                    i4 = i3;
                }
                s3 = r18;
                s = s4 + b3;
            } else {
                i2 = 2;
                i = i5;
                s = s4;
            }
            i3 = i4;
            byte b6 = _SyntheticAccessorFSM_range_lengths[b2];
            s2 = s;
            if (b6 > 0) {
                int i20 = ((b6 << 1) + s3) - 2;
                int i21 = s3;
                while (true) {
                    if (i20 < i21) {
                        s2 = s + b6;
                    } else {
                        int i22 = (((i20 - i21) >> 1) & (-2)) + i21;
                        byte b7 = b6;
                        short shortValue2 = this.opcodes.getOpcodeValue(list.get(i9).getOpcode()).shortValue();
                        short[] sArr2 = _SyntheticAccessorFSM_trans_keys;
                        int i23 = i20;
                        if (shortValue2 < sArr2[i22]) {
                            i20 = i22 - 2;
                        } else if (this.opcodes.getOpcodeValue(list.get(i9).getOpcode()).shortValue() > sArr2[i22 + 1]) {
                            i21 = i22 + 2;
                            i20 = i23;
                        } else {
                            s2 = s + ((i22 - s3) >> 1);
                        }
                        b6 = b7;
                    }
                }
            }
            byte b42 = _SyntheticAccessorFSM_indicies[s2];
            b2 = _SyntheticAccessorFSM_trans_targs[b42];
            b = _SyntheticAccessorFSM_trans_actions[b42];
            if (b == 0) {
            }
            if (b2 == 0) {
            }
        }
    }

    private static int getIncrementType(int i, int i2, long j, int i3, int i4) {
        boolean z;
        boolean z2 = true;
        boolean z3 = i3 == i4;
        if (i2 == 0 || i2 == 1) {
            if (j != 1) {
                if (j != -1) {
                    return -1;
                }
                z = true;
            }
            z = false;
        } else if (i2 != 2) {
            if (i2 == 3) {
                double longBitsToDouble = Double.longBitsToDouble(j);
                if (longBitsToDouble != 1.0d) {
                    if (longBitsToDouble != -1.0d) {
                        return -1;
                    }
                    z = true;
                }
            }
            z = false;
        } else {
            float intBitsToFloat = Float.intBitsToFloat((int) j);
            if (intBitsToFloat != 1.0f) {
                if (intBitsToFloat != -1.0f) {
                    return -1;
                }
                z = true;
            }
            z = false;
        }
        if ((i != 7 || z) && (i != 8 || !z)) {
            z2 = false;
        }
        return z3 ? z2 ? 4 : 6 : z2 ? 3 : 5;
    }
}
