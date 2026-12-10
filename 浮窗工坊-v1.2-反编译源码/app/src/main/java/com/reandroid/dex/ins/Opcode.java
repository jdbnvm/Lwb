package com.reandroid.dex.ins;

import androidx.collection.SieveCacheKt;
import androidx.compose.material3.ProgressIndicatorKt;
import com.reandroid.arsc.base.BlockCreator;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.common.OperandType;
import com.reandroid.dex.common.RegisterFormat;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.ins.OpcodeFormat;
import com.reandroid.dex.key.TypeKey;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.program.InstructionOpcode;
import com.reandroid.dex.program.Opcodes;
import com.reandroid.dex.program.ProgramType;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliFormat;
import com.reandroid.dex.smali.SmaliReader;
import com.reandroid.dex.smali.SmaliWriter;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayIterator;
import com.reandroid.utils.collection.CombiningIterator;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* loaded from: classes3.dex */
public class Opcode<T extends Ins> implements InstructionOpcode, BlockCreator<T>, SmaliFormat {
    public static final Opcode<Ins23x> ADD_DOUBLE;
    public static final Opcode<Ins12x> ADD_DOUBLE_2ADDR;
    public static final Opcode<Ins23x> ADD_FLOAT;
    public static final Opcode<Ins12x> ADD_FLOAT_2ADDR;
    public static final Opcode<Ins23x> ADD_INT;
    public static final Opcode<Ins12x> ADD_INT_2ADDR;
    public static final Opcode<Ins22s> ADD_INT_LIT16;
    public static final Opcode<Ins22b> ADD_INT_LIT8;
    public static final Opcode<Ins23x> ADD_LONG;
    public static final Opcode<Ins12x> ADD_LONG_2ADDR;
    public static final Opcode<Ins23x> AGET;
    public static final Opcode<Ins23x> AGET_BOOLEAN;
    public static final Opcode<Ins23x> AGET_BYTE;
    public static final Opcode<Ins23x> AGET_CHAR;
    public static final Opcode<Ins23x> AGET_OBJECT;
    public static final Opcode<Ins23x> AGET_SHORT;
    public static final Opcode<Ins23x> AGET_WIDE;
    public static final Opcode<Ins23x> AND_INT;
    public static final Opcode<Ins12x> AND_INT_2ADDR;
    public static final Opcode<Ins22s> AND_INT_LIT16;
    public static final Opcode<Ins22b> AND_INT_LIT8;
    public static final Opcode<Ins23x> AND_LONG;
    public static final Opcode<Ins12x> AND_LONG_2ADDR;
    public static final Opcode<Ins23x> APUT;
    public static final Opcode<Ins23x> APUT_BOOLEAN;
    public static final Opcode<Ins23x> APUT_BYTE;
    public static final Opcode<Ins23x> APUT_CHAR;
    public static final Opcode<Ins23x> APUT_OBJECT;
    public static final Opcode<Ins23x> APUT_SHORT;
    public static final Opcode<Ins23x> APUT_WIDE;
    public static final Opcode<Ins12x> ARRAY_LENGTH;
    public static final Opcode<InsArrayData> ARRAY_PAYLOAD;
    public static final Opcode<Ins21c> CHECK_CAST;
    public static final Opcode<Ins23x> CMPG_DOUBLE;
    public static final Opcode<Ins23x> CMPG_FLOAT;
    public static final Opcode<Ins23x> CMPL_DOUBLE;
    public static final Opcode<Ins23x> CMPL_FLOAT;
    public static final Opcode<Ins23x> CMP_LONG;
    public static final Opcode<InsConst> CONST;
    public static final Opcode<InsConst16> CONST_16;
    public static final Opcode<InsConst4> CONST_4;
    public static final Opcode<Ins21c> CONST_CLASS;
    public static final Opcode<InsConst16High> CONST_HIGH16;
    public static final Opcode<Ins21c> CONST_METHOD_HANDLE;
    public static final Opcode<Ins21c> CONST_METHOD_TYPE;
    public static final Opcode<InsConstString> CONST_STRING;
    public static final Opcode<InsConstStringJumbo> CONST_STRING_JUMBO;
    public static final Opcode<InsConstWide> CONST_WIDE;
    public static final Opcode<InsConstWide16> CONST_WIDE_16;
    public static final Opcode<InsConstWide32> CONST_WIDE_32;
    public static final Opcode<InsConstWideHigh16> CONST_WIDE_HIGH16;
    public static final Opcode<Ins23x> DIV_DOUBLE;
    public static final Opcode<Ins12x> DIV_DOUBLE_2ADDR;
    public static final Opcode<Ins23x> DIV_FLOAT;
    public static final Opcode<Ins12x> DIV_FLOAT_2ADDR;
    public static final Opcode<Ins23x> DIV_INT;
    public static final Opcode<Ins12x> DIV_INT_2ADDR;
    public static final Opcode<Ins22s> DIV_INT_LIT16;
    public static final Opcode<Ins22b> DIV_INT_LIT8;
    public static final Opcode<Ins23x> DIV_LONG;
    public static final Opcode<Ins12x> DIV_LONG_2ADDR;
    public static final Opcode<Ins12x> DOUBLE_TO_FLOAT;
    public static final Opcode<Ins12x> DOUBLE_TO_INT;
    public static final Opcode<Ins12x> DOUBLE_TO_LONG;
    public static final Opcode<Ins35mi> EXECUTE_INLINE;
    public static final Opcode<Ins3rmi> EXECUTE_INLINE_RANGE;
    public static final Opcode<Ins35c> FILLED_NEW_ARRAY;
    public static final Opcode<Ins3rc> FILLED_NEW_ARRAY_RANGE;
    public static final Opcode<InsFillArrayData> FILL_ARRAY_DATA;
    public static final Opcode<Ins12x> FLOAT_TO_DOUBLE;
    public static final Opcode<Ins12x> FLOAT_TO_INT;
    public static final Opcode<Ins12x> FLOAT_TO_LONG;
    public static final Opcode<InsGoto> GOTO;
    public static final Opcode<InsGoto> GOTO_16;
    public static final Opcode<InsGoto> GOTO_32;
    public static final Opcode<Ins22t> IF_EQ;
    public static final Opcode<Ins21t> IF_EQZ;
    public static final Opcode<Ins22t> IF_GE;
    public static final Opcode<Ins21t> IF_GEZ;
    public static final Opcode<Ins22t> IF_GT;
    public static final Opcode<Ins21t> IF_GTZ;
    public static final Opcode<Ins22t> IF_LE;
    public static final Opcode<Ins21t> IF_LEZ;
    public static final Opcode<Ins22t> IF_LT;
    public static final Opcode<Ins21t> IF_LTZ;
    public static final Opcode<Ins22t> IF_NE;
    public static final Opcode<Ins21t> IF_NEZ;
    public static final Opcode<Ins22c> IGET;
    public static final Opcode<Ins22c> IGET_BOOLEAN;
    public static final Opcode<Ins22cs> IGET_BOOLEAN_QUICK;
    public static final Opcode<Ins22c> IGET_BYTE;
    public static final Opcode<Ins22cs> IGET_BYTE_QUICK;
    public static final Opcode<Ins22c> IGET_CHAR;
    public static final Opcode<Ins22cs> IGET_CHAR_QUICK;
    public static final Opcode<Ins22c> IGET_OBJECT;
    public static final Opcode<Ins22cs> IGET_OBJECT_QUICK;
    public static final Opcode<Ins22c> IGET_OBJECT_VOLATILE;
    public static final Opcode<Ins22cs> IGET_QUICK;
    public static final Opcode<Ins22c> IGET_SHORT;
    public static final Opcode<Ins22cs> IGET_SHORT_QUICK;
    public static final Opcode<Ins22c> IGET_VOLATILE;
    public static final Opcode<Ins22c> IGET_WIDE;
    public static final Opcode<Ins22cs> IGET_WIDE_QUICK;
    public static final Opcode<Ins22c> IGET_WIDE_VOLATILE;
    public static final Opcode<Ins22c> INSTANCE_OF;
    public static final Opcode<Ins12x> INT_TO_BYTE;
    public static final Opcode<Ins12x> INT_TO_CHAR;
    public static final Opcode<Ins12x> INT_TO_DOUBLE;
    public static final Opcode<Ins12x> INT_TO_FLOAT;
    public static final Opcode<Ins12x> INT_TO_LONG;
    public static final Opcode<Ins12x> INT_TO_SHORT;
    public static final Opcode<Ins35c> INVOKE_CUSTOM;
    public static final Opcode<Ins3rc> INVOKE_CUSTOM_RANGE;
    public static final Opcode<Ins35c> INVOKE_DIRECT;
    public static final Opcode<Ins35c> INVOKE_DIRECT_EMPTY;
    public static final Opcode<Ins3rc> INVOKE_DIRECT_RANGE;
    public static final Opcode<Ins35c> INVOKE_INTERFACE;
    public static final Opcode<Ins3rc> INVOKE_INTERFACE_RANGE;
    public static final Opcode<Ins3rc> INVOKE_OBJECT_INIT_RANGE;
    public static final Opcode<Ins45cc> INVOKE_POLYMORPHIC;
    public static final Opcode<Ins4rcc> INVOKE_POLYMORPHIC_RANGE;
    public static final Opcode<Ins35c> INVOKE_STATIC;
    public static final Opcode<Ins3rc> INVOKE_STATIC_RANGE;
    public static final Opcode<Ins35c> INVOKE_SUPER;
    public static final Opcode<Ins35ms> INVOKE_SUPER_QUICK;
    public static final Opcode<Ins3rms> INVOKE_SUPER_QUICK_RANGE;
    public static final Opcode<Ins3rc> INVOKE_SUPER_RANGE;
    public static final Opcode<Ins35c> INVOKE_VIRTUAL;
    public static final Opcode<Ins35ms> INVOKE_VIRTUAL_QUICK;
    public static final Opcode<Ins3rms> INVOKE_VIRTUAL_QUICK_RANGE;
    public static final Opcode<Ins3rc> INVOKE_VIRTUAL_RANGE;
    public static final Opcode<Ins22c> IPUT;
    public static final Opcode<Ins22c> IPUT_BOOLEAN;
    public static final Opcode<Ins22cs> IPUT_BOOLEAN_QUICK;
    public static final Opcode<Ins22c> IPUT_BYTE;
    public static final Opcode<Ins22cs> IPUT_BYTE_QUICK;
    public static final Opcode<Ins22c> IPUT_CHAR;
    public static final Opcode<Ins22cs> IPUT_CHAR_QUICK;
    public static final Opcode<Ins22c> IPUT_OBJECT;
    public static final Opcode<Ins22cs> IPUT_OBJECT_QUICK;
    public static final Opcode<Ins22c> IPUT_OBJECT_VOLATILE;
    public static final Opcode<Ins22cs> IPUT_QUICK;
    public static final Opcode<Ins22c> IPUT_SHORT;
    public static final Opcode<Ins22cs> IPUT_SHORT_QUICK;
    public static final Opcode<Ins22c> IPUT_VOLATILE;
    public static final Opcode<Ins22c> IPUT_WIDE;
    public static final Opcode<Ins22cs> IPUT_WIDE_QUICK;
    public static final Opcode<Ins22c> IPUT_WIDE_VOLATILE;
    public static final Opcode<Ins12x> LONG_TO_DOUBLE;
    public static final Opcode<Ins12x> LONG_TO_FLOAT;
    public static final Opcode<Ins12x> LONG_TO_INT;
    public static final Opcode<Ins11x> MONITOR_ENTER;
    public static final Opcode<Ins11x> MONITOR_EXIT;
    public static final Opcode<Ins12x> MOVE;
    public static final Opcode<Ins32x> MOVE_16;
    public static final Opcode<Ins11x> MOVE_EXCEPTION;
    public static final Opcode<Ins22x> MOVE_FROM16;
    public static final Opcode<Ins12x> MOVE_OBJECT;
    public static final Opcode<Ins32x> MOVE_OBJECT_16;
    public static final Opcode<Ins22x> MOVE_OBJECT_FROM16;
    public static final Opcode<Ins11x> MOVE_RESULT;
    public static final Opcode<Ins11x> MOVE_RESULT_OBJECT;
    public static final Opcode<Ins11x> MOVE_RESULT_WIDE;
    public static final Opcode<Ins12x> MOVE_WIDE;
    public static final Opcode<Ins32x> MOVE_WIDE_16;
    public static final Opcode<Ins22x> MOVE_WIDE_FROM16;
    public static final Opcode<Ins23x> MUL_DOUBLE;
    public static final Opcode<Ins12x> MUL_DOUBLE_2ADDR;
    public static final Opcode<Ins23x> MUL_FLOAT;
    public static final Opcode<Ins12x> MUL_FLOAT_2ADDR;
    public static final Opcode<Ins23x> MUL_INT;
    public static final Opcode<Ins12x> MUL_INT_2ADDR;
    public static final Opcode<Ins22s> MUL_INT_LIT16;
    public static final Opcode<Ins22b> MUL_INT_LIT8;
    public static final Opcode<Ins23x> MUL_LONG;
    public static final Opcode<Ins12x> MUL_LONG_2ADDR;
    private static final Map<String, Opcode<?>> NAME_MAP;
    public static final Opcode<Ins12x> NEG_DOUBLE;
    public static final Opcode<Ins12x> NEG_FLOAT;
    public static final Opcode<Ins12x> NEG_INT;
    public static final Opcode<Ins12x> NEG_LONG;
    public static final Opcode<Ins22c> NEW_ARRAY;
    public static final Opcode<Ins21c> NEW_INSTANCE;
    public static final Opcode<InsNop> NOP;
    public static final Opcode<Ins12x> NOT_INT;
    public static final Opcode<Ins12x> NOT_LONG;
    public static final Opcodes<Opcode<?>> OPCODES;
    public static final Opcode<Ins23x> OR_INT;
    public static final Opcode<Ins12x> OR_INT_2ADDR;
    public static final Opcode<Ins22s> OR_INT_LIT16;
    public static final Opcode<Ins22b> OR_INT_LIT8;
    public static final Opcode<Ins23x> OR_LONG;
    public static final Opcode<Ins12x> OR_LONG_2ADDR;
    public static final Opcode<InsPackedSwitch> PACKED_SWITCH;
    public static final Opcode<InsPackedSwitchData> PACKED_SWITCH_PAYLOAD;
    private static final Opcode<?>[] PAYLOADS;
    public static final Opcode<Ins23x> REM_DOUBLE;
    public static final Opcode<Ins12x> REM_DOUBLE_2ADDR;
    public static final Opcode<Ins23x> REM_FLOAT;
    public static final Opcode<Ins12x> REM_FLOAT_2ADDR;
    public static final Opcode<Ins23x> REM_INT;
    public static final Opcode<Ins12x> REM_INT_2ADDR;
    public static final Opcode<Ins22s> REM_INT_LIT16;
    public static final Opcode<Ins22b> REM_INT_LIT8;
    public static final Opcode<Ins23x> REM_LONG;
    public static final Opcode<Ins12x> REM_LONG_2ADDR;
    public static final Opcode<Ins11x> RETURN;
    public static final Opcode<Ins11x> RETURN_OBJECT;
    public static final Opcode<Ins10x> RETURN_VOID;
    public static final Opcode<Ins10x> RETURN_VOID_BARRIER;
    public static final Opcode<Ins10x> RETURN_VOID_NO_BARRIER;
    public static final Opcode<Ins11x> RETURN_WIDE;
    public static final Opcode<Ins22s> RSUB_INT;
    public static final Opcode<Ins22b> RSUB_INT_LIT8;
    public static final Opcode<Ins21c> SGET;
    public static final Opcode<Ins21c> SGET_BOOLEAN;
    public static final Opcode<Ins21c> SGET_BYTE;
    public static final Opcode<Ins21c> SGET_CHAR;
    public static final Opcode<Ins21c> SGET_OBJECT;
    public static final Opcode<Ins21c> SGET_OBJECT_VOLATILE;
    public static final Opcode<Ins21c> SGET_SHORT;
    public static final Opcode<Ins21c> SGET_VOLATILE;
    public static final Opcode<Ins21c> SGET_WIDE;
    public static final Opcode<Ins21c> SGET_WIDE_VOLATILE;
    public static final Opcode<Ins23x> SHL_INT;
    public static final Opcode<Ins12x> SHL_INT_2ADDR;
    public static final Opcode<Ins22b> SHL_INT_LIT8;
    public static final Opcode<Ins23x> SHL_LONG;
    public static final Opcode<Ins12x> SHL_LONG_2ADDR;
    public static final Opcode<Ins23x> SHR_INT;
    public static final Opcode<Ins12x> SHR_INT_2ADDR;
    public static final Opcode<Ins22b> SHR_INT_LIT8;
    public static final Opcode<Ins23x> SHR_LONG;
    public static final Opcode<Ins12x> SHR_LONG_2ADDR;
    public static final Opcode<InsSparseSwitch> SPARSE_SWITCH;
    public static final Opcode<InsSparseSwitchData> SPARSE_SWITCH_PAYLOAD;
    public static final Opcode<Ins21c> SPUT;
    public static final Opcode<Ins21c> SPUT_BOOLEAN;
    public static final Opcode<Ins21c> SPUT_BYTE;
    public static final Opcode<Ins21c> SPUT_CHAR;
    public static final Opcode<Ins21c> SPUT_OBJECT;
    public static final Opcode<Ins21c> SPUT_OBJECT_VOLATILE;
    public static final Opcode<Ins21c> SPUT_SHORT;
    public static final Opcode<Ins21c> SPUT_VOLATILE;
    public static final Opcode<Ins21c> SPUT_WIDE;
    public static final Opcode<Ins21c> SPUT_WIDE_VOLATILE;
    public static final Opcode<Ins23x> SUB_DOUBLE;
    public static final Opcode<Ins12x> SUB_DOUBLE_2ADDR;
    public static final Opcode<Ins23x> SUB_FLOAT;
    public static final Opcode<Ins12x> SUB_FLOAT_2ADDR;
    public static final Opcode<Ins23x> SUB_INT;
    public static final Opcode<Ins12x> SUB_INT_2ADDR;
    public static final Opcode<Ins23x> SUB_LONG;
    public static final Opcode<Ins12x> SUB_LONG_2ADDR;
    public static final Opcode<Ins11x> THROW;
    public static final Opcode<Ins20bc> THROW_VERIFICATION_ERROR;
    public static final Opcode<Ins23x> USHR_INT;
    public static final Opcode<Ins12x> USHR_INT_2ADDR;
    public static final Opcode<Ins22b> USHR_INT_LIT8;
    public static final Opcode<Ins23x> USHR_LONG;
    public static final Opcode<Ins12x> USHR_LONG_2ADDR;
    private static final Opcode<?>[] VALUES;
    private static final Opcode<?>[] VALUES_2;
    private static final Opcode<?>[] VALUES_3;
    public static final Opcode<Ins23x> XOR_INT;
    public static final Opcode<Ins12x> XOR_INT_2ADDR;
    public static final Opcode<Ins22s> XOR_INT_LIT16;
    public static final Opcode<Ins22b> XOR_INT_LIT8;
    public static final Opcode<Ins23x> XOR_LONG;
    public static final Opcode<Ins12x> XOR_LONG_2ADDR;
    private final String name;
    private final OpcodeFormat<T> opcodeFormat;
    private final int size;
    private final int value;

    private static boolean isPrefix(byte b) {
        switch (b) {
            case 97:
            case 99:
            case 100:
            case 101:
            case 102:
            case 103:
            case 105:
            case 108:
            case 109:
            case 110:
            case 111:
            case 112:
            case 114:
            case 115:
            case 116:
            case 117:
            case 120:
                return true;
            case 98:
            case 104:
            case 106:
            case 107:
            case 113:
            case 118:
            case 119:
            default:
                return false;
        }
    }

    static {
        HashMap hashMap;
        OpcodeFormat.Format10x format10x = new OpcodeFormat.Format10x();
        OpcodeFormat.Format11x format11x = new OpcodeFormat.Format11x();
        OpcodeFormat.Format11x format11x2 = new OpcodeFormat.Format11x(RegisterFormat.WRITE8);
        OpcodeFormat.Format12x format12x = new OpcodeFormat.Format12x();
        OpcodeFormat.Format12x format12x2 = new OpcodeFormat.Format12x(RegisterFormat.RW4_READ4);
        OpcodeFormat.Format12x format12x3 = new OpcodeFormat.Format12x(RegisterFormat.RW4W_READ4);
        OpcodeFormat.Format12x format12x4 = new OpcodeFormat.Format12x(RegisterFormat.RW4W_READ4W);
        OpcodeFormat.Format20bc format20bc = new OpcodeFormat.Format20bc();
        OpcodeFormat.Format21c format21c = new OpcodeFormat.Format21c(OperandType.TYPE);
        OpcodeFormat.Format21c format21c2 = new OpcodeFormat.Format21c(OperandType.FIELD);
        OpcodeFormat.Format21c format21c3 = new OpcodeFormat.Format21c(RegisterFormat.READ8, OperandType.FIELD);
        OpcodeFormat.Format21t format21t = new OpcodeFormat.Format21t();
        OpcodeFormat.Format22b format22b = new OpcodeFormat.Format22b();
        OpcodeFormat.Format22c format22c = new OpcodeFormat.Format22c(OperandType.FIELD);
        OpcodeFormat.Format22c format22c2 = new OpcodeFormat.Format22c(RegisterFormat.READ4_READ4, OperandType.FIELD);
        OpcodeFormat.Format22c format22c3 = new OpcodeFormat.Format22c(OperandType.TYPE);
        OpcodeFormat.Format22cs format22cs = new OpcodeFormat.Format22cs(OperandType.FIELD);
        OpcodeFormat.Format22s format22s = new OpcodeFormat.Format22s();
        OpcodeFormat.Format22t format22t = new OpcodeFormat.Format22t();
        OpcodeFormat.Format22x format22x = new OpcodeFormat.Format22x();
        OpcodeFormat.Format23x format23x = new OpcodeFormat.Format23x();
        OpcodeFormat.Format23x format23x2 = new OpcodeFormat.Format23x(RegisterFormat.WRITE8W_READ8W_READ8W);
        OpcodeFormat.Format23xAput format23xAput = new OpcodeFormat.Format23xAput();
        OpcodeFormat.Format32x format32x = new OpcodeFormat.Format32x();
        OpcodeFormat.Format35c format35c = new OpcodeFormat.Format35c(OperandType.METHOD);
        OpcodeFormat.Format3rc format3rc = new OpcodeFormat.Format3rc(OperandType.METHOD);
        OpcodeFormat.FormatGoto formatGoto = new OpcodeFormat.FormatGoto();
        Opcode[] opcodeArr = new Opcode[256];
        VALUES = opcodeArr;
        PAYLOADS = new Opcode[]{r0, r0, r0};
        VALUES_2 = new Opcode[]{r0, r0, r0, r0, r0, r0, r0, r0, r0, r0, r0, r0};
        VALUES_3 = new Opcode[]{r0};
        HashMap hashMap2 = new HashMap();
        NAME_MAP = hashMap2;
        HashMap hashMap3 = hashMap2;
        Opcode<InsNop> opcode = new Opcode<>(0, 2, "nop", new OpcodeFormat.FormatNop());
        NOP = opcode;
        opcodeArr[0] = opcode;
        Opcode<Ins12x> opcode2 = new Opcode<>(1, 2, "move", format12x);
        MOVE = opcode2;
        opcodeArr[1] = opcode2;
        Opcode<Ins22x> opcode3 = new Opcode<>(2, 4, "move/from16", format22x);
        MOVE_FROM16 = opcode3;
        opcodeArr[2] = opcode3;
        Opcode<Ins32x> opcode4 = new Opcode<>(3, 6, "move/16", format32x);
        MOVE_16 = opcode4;
        opcodeArr[3] = opcode4;
        Opcode<Ins12x> opcode5 = new Opcode<>(4, 2, "move-wide", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4));
        MOVE_WIDE = opcode5;
        opcodeArr[4] = opcode5;
        Opcode<Ins22x> opcode6 = new Opcode<>(5, 4, "move-wide/from16", new OpcodeFormat.Format22x(RegisterFormat.WRITE8W_READ16W));
        MOVE_WIDE_FROM16 = opcode6;
        opcodeArr[5] = opcode6;
        Opcode<Ins32x> opcode7 = new Opcode<>(6, 6, "move-wide/16", new OpcodeFormat.Format32x(RegisterFormat.WRITE16W_READ16W));
        MOVE_WIDE_16 = opcode7;
        opcodeArr[6] = opcode7;
        Opcode<Ins12x> opcode8 = new Opcode<>(7, 2, "move-object", format12x);
        MOVE_OBJECT = opcode8;
        opcodeArr[7] = opcode8;
        Opcode<Ins22x> opcode9 = new Opcode<>(8, 4, "move-object/from16", format22x);
        MOVE_OBJECT_FROM16 = opcode9;
        opcodeArr[8] = opcode9;
        Opcode<Ins32x> opcode10 = new Opcode<>(9, 6, "move-object/16", format32x);
        MOVE_OBJECT_16 = opcode10;
        opcodeArr[9] = opcode10;
        Opcode<Ins11x> opcode11 = new Opcode<>(10, 2, "move-result", format11x2);
        MOVE_RESULT = opcode11;
        opcodeArr[10] = opcode11;
        Opcode<Ins11x> opcode12 = new Opcode<>(11, 2, "move-result-wide", new OpcodeFormat.Format11x(RegisterFormat.WRITE8W));
        MOVE_RESULT_WIDE = opcode12;
        opcodeArr[11] = opcode12;
        Opcode<Ins11x> opcode13 = new Opcode<>(12, 2, "move-result-object", format11x2);
        MOVE_RESULT_OBJECT = opcode13;
        opcodeArr[12] = opcode13;
        Opcode<Ins11x> opcode14 = new Opcode<>(13, 2, "move-exception", format11x2);
        MOVE_EXCEPTION = opcode14;
        opcodeArr[13] = opcode14;
        Opcode<Ins10x> opcode15 = new Opcode<>(14, 2, "return-void", format10x);
        RETURN_VOID = opcode15;
        opcodeArr[14] = opcode15;
        Opcode<Ins11x> opcode16 = new Opcode<>(15, 2, "return", format11x);
        RETURN = opcode16;
        opcodeArr[15] = opcode16;
        Opcode<Ins11x> opcode17 = new Opcode<>(16, 2, "return-wide", new OpcodeFormat.Format11x(RegisterFormat.READ8W));
        RETURN_WIDE = opcode17;
        opcodeArr[16] = opcode17;
        Opcode<Ins11x> opcode18 = new Opcode<>(17, 2, "return-object", format11x);
        RETURN_OBJECT = opcode18;
        opcodeArr[17] = opcode18;
        Opcode<InsConst4> opcode19 = new Opcode<>(18, 2, "const/4", new OpcodeFormat.FormatConst4());
        CONST_4 = opcode19;
        opcodeArr[18] = opcode19;
        Opcode<InsConst16> opcode20 = new Opcode<>(19, 4, "const/16", new OpcodeFormat.FormatConst16());
        CONST_16 = opcode20;
        opcodeArr[19] = opcode20;
        Opcode<InsConst> opcode21 = new Opcode<>(20, 6, "const", new OpcodeFormat.FormatConst());
        CONST = opcode21;
        opcodeArr[20] = opcode21;
        Opcode<InsConst16High> opcode22 = new Opcode<>(21, 4, "const/high16", new OpcodeFormat.FormatConst16High());
        CONST_HIGH16 = opcode22;
        opcodeArr[21] = opcode22;
        Opcode<InsConstWide16> opcode23 = new Opcode<>(22, 4, "const-wide/16", new OpcodeFormat.FormatConstWide16());
        CONST_WIDE_16 = opcode23;
        opcodeArr[22] = opcode23;
        Opcode<InsConstWide32> opcode24 = new Opcode<>(23, 6, "const-wide/32", new OpcodeFormat.FormatConstWide32());
        CONST_WIDE_32 = opcode24;
        opcodeArr[23] = opcode24;
        Opcode<InsConstWide> opcode25 = new Opcode<>(24, 10, "const-wide", new OpcodeFormat.FormatConstWide());
        CONST_WIDE = opcode25;
        opcodeArr[24] = opcode25;
        Opcode<InsConstWideHigh16> opcode26 = new Opcode<>(25, 4, "const-wide/high16", new OpcodeFormat.FormatConstWideHigh16());
        CONST_WIDE_HIGH16 = opcode26;
        opcodeArr[25] = opcode26;
        Opcode<InsConstString> opcode27 = new Opcode<>(26, 4, "const-string", new OpcodeFormat.FormatConstString());
        CONST_STRING = opcode27;
        opcodeArr[26] = opcode27;
        Opcode<InsConstStringJumbo> opcode28 = new Opcode<>(27, 6, "const-string/jumbo", new OpcodeFormat.FormatConstStringJumbo());
        CONST_STRING_JUMBO = opcode28;
        opcodeArr[27] = opcode28;
        Opcode<Ins21c> opcode29 = new Opcode<>(28, 4, "const-class", format21c);
        CONST_CLASS = opcode29;
        opcodeArr[28] = opcode29;
        Opcode<Ins11x> opcode30 = new Opcode<>(29, 2, "monitor-enter", format11x);
        MONITOR_ENTER = opcode30;
        opcodeArr[29] = opcode30;
        Opcode<Ins11x> opcode31 = new Opcode<>(30, 2, "monitor-exit", format11x);
        MONITOR_EXIT = opcode31;
        opcodeArr[30] = opcode31;
        Opcode<Ins21c> opcode32 = new Opcode<>(31, 4, "check-cast", format21c);
        CHECK_CAST = opcode32;
        opcodeArr[31] = opcode32;
        Opcode<Ins22c> opcode33 = new Opcode<>(32, 4, "instance-of", format22c3);
        INSTANCE_OF = opcode33;
        opcodeArr[32] = opcode33;
        Opcode<Ins12x> opcode34 = new Opcode<>(33, 2, "array-length", format12x);
        ARRAY_LENGTH = opcode34;
        opcodeArr[33] = opcode34;
        Opcode<Ins21c> opcode35 = new Opcode<>(34, 4, "new-instance", format21c);
        NEW_INSTANCE = opcode35;
        opcodeArr[34] = opcode35;
        Opcode<Ins22c> opcode36 = new Opcode<>(35, 4, "new-array", format22c3);
        NEW_ARRAY = opcode36;
        opcodeArr[35] = opcode36;
        Opcode<Ins35c> opcode37 = new Opcode<>(36, 6, "filled-new-array", new OpcodeFormat.Format35c(OperandType.TYPE));
        FILLED_NEW_ARRAY = opcode37;
        opcodeArr[36] = opcode37;
        Opcode<Ins3rc> opcode38 = new Opcode<>(37, 6, "filled-new-array/range", new OpcodeFormat.Format3rc(OperandType.TYPE));
        FILLED_NEW_ARRAY_RANGE = opcode38;
        opcodeArr[37] = opcode38;
        Opcode<InsFillArrayData> opcode39 = new Opcode<>(38, 6, "fill-array-data", new OpcodeFormat.FormatFillArrayData());
        FILL_ARRAY_DATA = opcode39;
        opcodeArr[38] = opcode39;
        Opcode<Ins11x> opcode40 = new Opcode<>(39, 2, "throw", format11x);
        THROW = opcode40;
        opcodeArr[39] = opcode40;
        Opcode<InsGoto> opcode41 = new Opcode<>(40, 2, "goto", formatGoto);
        GOTO = opcode41;
        opcodeArr[40] = opcode41;
        Opcode<InsGoto> opcode42 = new Opcode<>(41, 4, "goto/16", formatGoto);
        GOTO_16 = opcode42;
        opcodeArr[41] = opcode42;
        Opcode<InsGoto> opcode43 = new Opcode<>(42, 6, "goto/32", formatGoto);
        GOTO_32 = opcode43;
        opcodeArr[42] = opcode43;
        Opcode<InsPackedSwitch> opcode44 = new Opcode<>(43, 6, "packed-switch", new OpcodeFormat.FormatPackedSwitch());
        PACKED_SWITCH = opcode44;
        opcodeArr[43] = opcode44;
        Opcode<InsSparseSwitch> opcode45 = new Opcode<>(44, 6, "sparse-switch", new OpcodeFormat.FormatSparseSwitch());
        SPARSE_SWITCH = opcode45;
        opcodeArr[44] = opcode45;
        Opcode<Ins23x> opcode46 = new Opcode<>(45, 4, "cmpl-float", format23x);
        CMPL_FLOAT = opcode46;
        opcodeArr[45] = opcode46;
        Opcode<Ins23x> opcode47 = new Opcode<>(46, 4, "cmpg-float", format23x);
        CMPG_FLOAT = opcode47;
        opcodeArr[46] = opcode47;
        Opcode<Ins23x> opcode48 = new Opcode<>(47, 4, "cmpl-double", new OpcodeFormat.Format23x(RegisterFormat.WRITE8_READ8W_READ8W));
        CMPL_DOUBLE = opcode48;
        opcodeArr[47] = opcode48;
        Opcode<Ins23x> opcode49 = new Opcode<>(48, 4, "cmpg-double", new OpcodeFormat.Format23x(RegisterFormat.WRITE8_READ8W_READ8W));
        CMPG_DOUBLE = opcode49;
        opcodeArr[48] = opcode49;
        Opcode<Ins23x> opcode50 = new Opcode<>(49, 4, "cmp-long", new OpcodeFormat.Format23x(RegisterFormat.WRITE8_READ8W_READ8W));
        CMP_LONG = opcode50;
        opcodeArr[49] = opcode50;
        Opcode<Ins22t> opcode51 = new Opcode<>(50, 4, "if-eq", format22t);
        IF_EQ = opcode51;
        opcodeArr[50] = opcode51;
        Opcode<Ins22t> opcode52 = new Opcode<>(51, 4, "if-ne", format22t);
        IF_NE = opcode52;
        opcodeArr[51] = opcode52;
        Opcode<Ins22t> opcode53 = new Opcode<>(52, 4, "if-lt", format22t);
        IF_LT = opcode53;
        opcodeArr[52] = opcode53;
        Opcode<Ins22t> opcode54 = new Opcode<>(53, 4, "if-ge", format22t);
        IF_GE = opcode54;
        opcodeArr[53] = opcode54;
        Opcode<Ins22t> opcode55 = new Opcode<>(54, 4, "if-gt", format22t);
        IF_GT = opcode55;
        opcodeArr[54] = opcode55;
        Opcode<Ins22t> opcode56 = new Opcode<>(55, 4, "if-le", format22t);
        IF_LE = opcode56;
        opcodeArr[55] = opcode56;
        Opcode<Ins21t> opcode57 = new Opcode<>(56, 4, "if-eqz", format21t);
        IF_EQZ = opcode57;
        opcodeArr[56] = opcode57;
        Opcode<Ins21t> opcode58 = new Opcode<>(57, 4, "if-nez", format21t);
        IF_NEZ = opcode58;
        opcodeArr[57] = opcode58;
        Opcode<Ins21t> opcode59 = new Opcode<>(58, 4, "if-ltz", format21t);
        IF_LTZ = opcode59;
        opcodeArr[58] = opcode59;
        Opcode<Ins21t> opcode60 = new Opcode<>(59, 4, "if-gez", format21t);
        IF_GEZ = opcode60;
        opcodeArr[59] = opcode60;
        Opcode<Ins21t> opcode61 = new Opcode<>(60, 4, "if-gtz", format21t);
        IF_GTZ = opcode61;
        opcodeArr[60] = opcode61;
        Opcode<Ins21t> opcode62 = new Opcode<>(61, 4, "if-lez", format21t);
        IF_LEZ = opcode62;
        opcodeArr[61] = opcode62;
        Opcode<Ins23x> opcode63 = new Opcode<>(68, 4, "aget", format23x);
        AGET = opcode63;
        opcodeArr[68] = opcode63;
        Opcode<Ins23x> opcode64 = new Opcode<>(69, 4, "aget-wide", new OpcodeFormat.Format23x(RegisterFormat.WRITE8W_READ8_READ8));
        AGET_WIDE = opcode64;
        opcodeArr[69] = opcode64;
        Opcode<Ins23x> opcode65 = new Opcode<>(70, 4, "aget-object", format23x);
        AGET_OBJECT = opcode65;
        opcodeArr[70] = opcode65;
        Opcode<Ins23x> opcode66 = new Opcode<>(71, 4, "aget-boolean", format23x);
        AGET_BOOLEAN = opcode66;
        opcodeArr[71] = opcode66;
        Opcode<Ins23x> opcode67 = new Opcode<>(72, 4, "aget-byte", format23x);
        AGET_BYTE = opcode67;
        opcodeArr[72] = opcode67;
        Opcode<Ins23x> opcode68 = new Opcode<>(73, 4, "aget-char", format23x);
        AGET_CHAR = opcode68;
        opcodeArr[73] = opcode68;
        Opcode<Ins23x> opcode69 = new Opcode<>(74, 4, "aget-short", format23x);
        AGET_SHORT = opcode69;
        opcodeArr[74] = opcode69;
        Opcode<Ins23x> opcode70 = new Opcode<>(75, 4, "aput", format23xAput);
        APUT = opcode70;
        opcodeArr[75] = opcode70;
        Opcode<Ins23x> opcode71 = new Opcode<>(76, 4, "aput-wide", new OpcodeFormat.Format23xAput(RegisterFormat.READ8W_READ8_READ8));
        APUT_WIDE = opcode71;
        opcodeArr[76] = opcode71;
        Opcode<Ins23x> opcode72 = new Opcode<>(77, 4, "aput-object", format23xAput);
        APUT_OBJECT = opcode72;
        opcodeArr[77] = opcode72;
        Opcode<Ins23x> opcode73 = new Opcode<>(78, 4, "aput-boolean", format23xAput);
        APUT_BOOLEAN = opcode73;
        opcodeArr[78] = opcode73;
        Opcode<Ins23x> opcode74 = new Opcode<>(79, 4, "aput-byte", format23xAput);
        APUT_BYTE = opcode74;
        opcodeArr[79] = opcode74;
        Opcode<Ins23x> opcode75 = new Opcode<>(80, 4, "aput-char", format23xAput);
        APUT_CHAR = opcode75;
        opcodeArr[80] = opcode75;
        Opcode<Ins23x> opcode76 = new Opcode<>(81, 4, "aput-short", format23xAput);
        APUT_SHORT = opcode76;
        opcodeArr[81] = opcode76;
        Opcode<Ins22c> opcode77 = new Opcode<>(82, 4, "iget", format22c);
        IGET = opcode77;
        opcodeArr[82] = opcode77;
        Opcode<Ins22c> opcode78 = new Opcode<>(83, 4, "iget-wide", new OpcodeFormat.Format22c(RegisterFormat.WRITE4W_READ4, OperandType.FIELD));
        IGET_WIDE = opcode78;
        opcodeArr[83] = opcode78;
        Opcode<Ins22c> opcode79 = new Opcode<>(84, 4, "iget-object", format22c);
        IGET_OBJECT = opcode79;
        opcodeArr[84] = opcode79;
        Opcode<Ins22c> opcode80 = new Opcode<>(85, 4, "iget-boolean", format22c);
        IGET_BOOLEAN = opcode80;
        opcodeArr[85] = opcode80;
        Opcode<Ins22c> opcode81 = new Opcode<>(86, 4, "iget-byte", format22c);
        IGET_BYTE = opcode81;
        opcodeArr[86] = opcode81;
        Opcode<Ins22c> opcode82 = new Opcode<>(87, 4, "iget-char", format22c);
        IGET_CHAR = opcode82;
        opcodeArr[87] = opcode82;
        Opcode<Ins22c> opcode83 = new Opcode<>(88, 4, "iget-short", format22c);
        IGET_SHORT = opcode83;
        opcodeArr[88] = opcode83;
        Opcode<Ins22c> opcode84 = new Opcode<>(89, 4, "iput", format22c2);
        IPUT = opcode84;
        opcodeArr[89] = opcode84;
        Opcode<Ins22c> opcode85 = new Opcode<>(90, 4, "iput-wide", new OpcodeFormat.Format22c(RegisterFormat.READ4W_READ4, OperandType.FIELD));
        IPUT_WIDE = opcode85;
        opcodeArr[90] = opcode85;
        Opcode<Ins22c> opcode86 = new Opcode<>(91, 4, "iput-object", format22c2);
        IPUT_OBJECT = opcode86;
        opcodeArr[91] = opcode86;
        Opcode<Ins22c> opcode87 = new Opcode<>(92, 4, "iput-boolean", format22c2);
        IPUT_BOOLEAN = opcode87;
        opcodeArr[92] = opcode87;
        Opcode<Ins22c> opcode88 = new Opcode<>(93, 4, "iput-byte", format22c2);
        IPUT_BYTE = opcode88;
        opcodeArr[93] = opcode88;
        Opcode<Ins22c> opcode89 = new Opcode<>(94, 4, "iput-char", format22c2);
        IPUT_CHAR = opcode89;
        opcodeArr[94] = opcode89;
        Opcode<Ins22c> opcode90 = new Opcode<>(95, 4, "iput-short", format22c2);
        IPUT_SHORT = opcode90;
        opcodeArr[95] = opcode90;
        Opcode<Ins21c> opcode91 = new Opcode<>(96, 4, "sget", format21c2);
        SGET = opcode91;
        opcodeArr[96] = opcode91;
        Opcode<Ins21c> opcode92 = new Opcode<>(97, 4, "sget-wide", new OpcodeFormat.Format21c(RegisterFormat.WRITE8W, OperandType.FIELD));
        SGET_WIDE = opcode92;
        opcodeArr[97] = opcode92;
        Opcode<Ins21c> opcode93 = new Opcode<>(98, 4, "sget-object", format21c2);
        SGET_OBJECT = opcode93;
        opcodeArr[98] = opcode93;
        Opcode<Ins21c> opcode94 = new Opcode<>(99, 4, "sget-boolean", format21c2);
        SGET_BOOLEAN = opcode94;
        opcodeArr[99] = opcode94;
        Opcode<Ins21c> opcode95 = new Opcode<>(100, 4, "sget-byte", format21c2);
        SGET_BYTE = opcode95;
        opcodeArr[100] = opcode95;
        Opcode<Ins21c> opcode96 = new Opcode<>(101, 4, "sget-char", format21c2);
        SGET_CHAR = opcode96;
        opcodeArr[101] = opcode96;
        Opcode<Ins21c> opcode97 = new Opcode<>(102, 4, "sget-short", format21c2);
        SGET_SHORT = opcode97;
        opcodeArr[102] = opcode97;
        Opcode<Ins21c> opcode98 = new Opcode<>(103, 4, "sput", format21c3);
        SPUT = opcode98;
        opcodeArr[103] = opcode98;
        Opcode<Ins21c> opcode99 = new Opcode<>(104, 4, "sput-wide", new OpcodeFormat.Format21c(RegisterFormat.READ8W, OperandType.FIELD));
        SPUT_WIDE = opcode99;
        opcodeArr[104] = opcode99;
        Opcode<Ins21c> opcode100 = new Opcode<>(105, 4, "sput-object", format21c3);
        SPUT_OBJECT = opcode100;
        opcodeArr[105] = opcode100;
        Opcode<Ins21c> opcode101 = new Opcode<>(106, 4, "sput-boolean", format21c3);
        SPUT_BOOLEAN = opcode101;
        opcodeArr[106] = opcode101;
        Opcode<Ins21c> opcode102 = new Opcode<>(107, 4, "sput-byte", format21c3);
        SPUT_BYTE = opcode102;
        opcodeArr[107] = opcode102;
        Opcode<Ins21c> opcode103 = new Opcode<>(108, 4, "sput-char", format21c3);
        SPUT_CHAR = opcode103;
        opcodeArr[108] = opcode103;
        Opcode<Ins21c> opcode104 = new Opcode<>(109, 4, "sput-short", format21c3);
        SPUT_SHORT = opcode104;
        opcodeArr[109] = opcode104;
        Opcode<Ins35c> opcode105 = new Opcode<>(110, 6, "invoke-virtual", format35c);
        INVOKE_VIRTUAL = opcode105;
        opcodeArr[110] = opcode105;
        Opcode<Ins35c> opcode106 = new Opcode<>(111, 6, "invoke-super", format35c);
        INVOKE_SUPER = opcode106;
        opcodeArr[111] = opcode106;
        Opcode<Ins35c> opcode107 = new Opcode<>(112, 6, "invoke-direct", format35c);
        INVOKE_DIRECT = opcode107;
        opcodeArr[112] = opcode107;
        Opcode<Ins35c> opcode108 = new Opcode<>(113, 6, "invoke-static", format35c);
        INVOKE_STATIC = opcode108;
        opcodeArr[113] = opcode108;
        Opcode<Ins35c> opcode109 = new Opcode<>(114, 6, "invoke-interface", format35c);
        INVOKE_INTERFACE = opcode109;
        opcodeArr[114] = opcode109;
        Opcode<Ins10x> opcode110 = new Opcode<>(115, 2, "return-void-no-barrier", format10x);
        RETURN_VOID_NO_BARRIER = opcode110;
        opcodeArr[115] = opcode110;
        Opcode<Ins3rc> opcode111 = new Opcode<>(116, 6, "invoke-virtual/range", format3rc);
        INVOKE_VIRTUAL_RANGE = opcode111;
        opcodeArr[116] = opcode111;
        Opcode<Ins3rc> opcode112 = new Opcode<>(117, 6, "invoke-super/range", format3rc);
        INVOKE_SUPER_RANGE = opcode112;
        opcodeArr[117] = opcode112;
        Opcode<Ins3rc> opcode113 = new Opcode<>(118, 6, "invoke-direct/range", format3rc);
        INVOKE_DIRECT_RANGE = opcode113;
        opcodeArr[118] = opcode113;
        Opcode<Ins3rc> opcode114 = new Opcode<>(119, 6, "invoke-static/range", format3rc);
        INVOKE_STATIC_RANGE = opcode114;
        opcodeArr[119] = opcode114;
        Opcode<Ins3rc> opcode115 = new Opcode<>(120, 6, "invoke-interface/range", format3rc);
        INVOKE_INTERFACE_RANGE = opcode115;
        opcodeArr[120] = opcode115;
        Opcode<Ins12x> opcode116 = new Opcode<>(123, 2, "neg-int", format12x);
        NEG_INT = opcode116;
        opcodeArr[123] = opcode116;
        Opcode<Ins12x> opcode117 = new Opcode<>(124, 2, "not-int", format12x);
        NOT_INT = opcode117;
        opcodeArr[124] = opcode117;
        Opcode<Ins12x> opcode118 = new Opcode<>(125, 2, "neg-long", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4W));
        NEG_LONG = opcode118;
        opcodeArr[125] = opcode118;
        Opcode<Ins12x> opcode119 = new Opcode<>(126, 2, "not-long", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4W));
        NOT_LONG = opcode119;
        opcodeArr[126] = opcode119;
        Opcode<Ins12x> opcode120 = new Opcode<>(127, 2, "neg-float", format12x);
        NEG_FLOAT = opcode120;
        opcodeArr[127] = opcode120;
        Opcode<Ins12x> opcode121 = new Opcode<>(128, 2, "neg-double", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4W));
        NEG_DOUBLE = opcode121;
        opcodeArr[128] = opcode121;
        Opcode<Ins12x> opcode122 = new Opcode<>(129, 2, "int-to-long", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4));
        INT_TO_LONG = opcode122;
        opcodeArr[129] = opcode122;
        Opcode<Ins12x> opcode123 = new Opcode<>(130, 2, "int-to-float", format12x);
        INT_TO_FLOAT = opcode123;
        opcodeArr[130] = opcode123;
        Opcode<Ins12x> opcode124 = new Opcode<>(131, 2, "int-to-double", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4));
        INT_TO_DOUBLE = opcode124;
        opcodeArr[131] = opcode124;
        Opcode<Ins12x> opcode125 = new Opcode<>(132, 2, "long-to-int", new OpcodeFormat.Format12x(RegisterFormat.WRITE4_READ4W));
        LONG_TO_INT = opcode125;
        opcodeArr[132] = opcode125;
        Opcode<Ins12x> opcode126 = new Opcode<>(133, 2, "long-to-float", new OpcodeFormat.Format12x(RegisterFormat.WRITE4_READ4W));
        LONG_TO_FLOAT = opcode126;
        opcodeArr[133] = opcode126;
        Opcode<Ins12x> opcode127 = new Opcode<>(134, 2, "long-to-double", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4W));
        LONG_TO_DOUBLE = opcode127;
        opcodeArr[134] = opcode127;
        Opcode<Ins12x> opcode128 = new Opcode<>(135, 2, "float-to-int", format12x);
        FLOAT_TO_INT = opcode128;
        opcodeArr[135] = opcode128;
        Opcode<Ins12x> opcode129 = new Opcode<>(136, 2, "float-to-long", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4));
        FLOAT_TO_LONG = opcode129;
        opcodeArr[136] = opcode129;
        Opcode<Ins12x> opcode130 = new Opcode<>(137, 2, "float-to-double", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4));
        FLOAT_TO_DOUBLE = opcode130;
        opcodeArr[137] = opcode130;
        Opcode<Ins12x> opcode131 = new Opcode<>(138, 2, "double-to-int", new OpcodeFormat.Format12x(RegisterFormat.WRITE4_READ4W));
        DOUBLE_TO_INT = opcode131;
        opcodeArr[138] = opcode131;
        Opcode<Ins12x> opcode132 = new Opcode<>(139, 2, "double-to-long", new OpcodeFormat.Format12x(RegisterFormat.WRITE4W_READ4W));
        DOUBLE_TO_LONG = opcode132;
        opcodeArr[139] = opcode132;
        Opcode<Ins12x> opcode133 = new Opcode<>(140, 2, "double-to-float", new OpcodeFormat.Format12x(RegisterFormat.WRITE4_READ4W));
        DOUBLE_TO_FLOAT = opcode133;
        opcodeArr[140] = opcode133;
        Opcode<Ins12x> opcode134 = new Opcode<>(141, 2, "int-to-byte", format12x);
        INT_TO_BYTE = opcode134;
        opcodeArr[141] = opcode134;
        Opcode<Ins12x> opcode135 = new Opcode<>(142, 2, "int-to-char", format12x);
        INT_TO_CHAR = opcode135;
        opcodeArr[142] = opcode135;
        Opcode<Ins12x> opcode136 = new Opcode<>(143, 2, "int-to-short", format12x);
        INT_TO_SHORT = opcode136;
        opcodeArr[143] = opcode136;
        Opcode<Ins23x> opcode137 = new Opcode<>(144, 4, "add-int", format23x);
        ADD_INT = opcode137;
        opcodeArr[144] = opcode137;
        Opcode<Ins23x> opcode138 = new Opcode<>(145, 4, "sub-int", format23x);
        SUB_INT = opcode138;
        opcodeArr[145] = opcode138;
        Opcode<Ins23x> opcode139 = new Opcode<>(146, 4, "mul-int", format23x);
        MUL_INT = opcode139;
        opcodeArr[146] = opcode139;
        Opcode<Ins23x> opcode140 = new Opcode<>(147, 4, "div-int", format23x);
        DIV_INT = opcode140;
        opcodeArr[147] = opcode140;
        Opcode<Ins23x> opcode141 = new Opcode<>(148, 4, "rem-int", format23x);
        REM_INT = opcode141;
        opcodeArr[148] = opcode141;
        Opcode<Ins23x> opcode142 = new Opcode<>(149, 4, "and-int", format23x);
        AND_INT = opcode142;
        opcodeArr[149] = opcode142;
        Opcode<Ins23x> opcode143 = new Opcode<>(150, 4, "or-int", format23x);
        OR_INT = opcode143;
        opcodeArr[150] = opcode143;
        Opcode<Ins23x> opcode144 = new Opcode<>(151, 4, "xor-int", format23x);
        XOR_INT = opcode144;
        opcodeArr[151] = opcode144;
        Opcode<Ins23x> opcode145 = new Opcode<>(152, 4, "shl-int", format23x);
        SHL_INT = opcode145;
        opcodeArr[152] = opcode145;
        Opcode<Ins23x> opcode146 = new Opcode<>(153, 4, "shr-int", format23x);
        SHR_INT = opcode146;
        opcodeArr[153] = opcode146;
        Opcode<Ins23x> opcode147 = new Opcode<>(154, 4, "ushr-int", format23x);
        USHR_INT = opcode147;
        opcodeArr[154] = opcode147;
        Opcode<Ins23x> opcode148 = new Opcode<>(155, 4, "add-long", format23x2);
        ADD_LONG = opcode148;
        opcodeArr[155] = opcode148;
        Opcode<Ins23x> opcode149 = new Opcode<>(156, 4, "sub-long", format23x2);
        SUB_LONG = opcode149;
        opcodeArr[156] = opcode149;
        Opcode<Ins23x> opcode150 = new Opcode<>(157, 4, "mul-long", format23x2);
        MUL_LONG = opcode150;
        opcodeArr[157] = opcode150;
        Opcode<Ins23x> opcode151 = new Opcode<>(158, 4, "div-long", format23x2);
        DIV_LONG = opcode151;
        opcodeArr[158] = opcode151;
        Opcode<Ins23x> opcode152 = new Opcode<>(159, 4, "rem-long", format23x2);
        REM_LONG = opcode152;
        opcodeArr[159] = opcode152;
        Opcode<Ins23x> opcode153 = new Opcode<>(160, 4, "and-long", format23x2);
        AND_LONG = opcode153;
        opcodeArr[160] = opcode153;
        Opcode<Ins23x> opcode154 = new Opcode<>(161, 4, "or-long", format23x2);
        OR_LONG = opcode154;
        opcodeArr[161] = opcode154;
        Opcode<Ins23x> opcode155 = new Opcode<>(162, 4, "xor-long", format23x2);
        XOR_LONG = opcode155;
        opcodeArr[162] = opcode155;
        Opcode<Ins23x> opcode156 = new Opcode<>(163, 4, "shl-long", new OpcodeFormat.Format23x(RegisterFormat.WRITE8W_READ8W_READ8));
        SHL_LONG = opcode156;
        opcodeArr[163] = opcode156;
        Opcode<Ins23x> opcode157 = new Opcode<>(164, 4, "shr-long", new OpcodeFormat.Format23x(RegisterFormat.WRITE8W_READ8W_READ8));
        SHR_LONG = opcode157;
        opcodeArr[164] = opcode157;
        Opcode<Ins23x> opcode158 = new Opcode<>(165, 4, "ushr-long", new OpcodeFormat.Format23x(RegisterFormat.WRITE8W_READ8W_READ8));
        USHR_LONG = opcode158;
        opcodeArr[165] = opcode158;
        Opcode<Ins23x> opcode159 = new Opcode<>(166, 4, "add-float", format23x);
        ADD_FLOAT = opcode159;
        opcodeArr[166] = opcode159;
        Opcode<Ins23x> opcode160 = new Opcode<>(167, 4, "sub-float", format23x);
        SUB_FLOAT = opcode160;
        opcodeArr[167] = opcode160;
        Opcode<Ins23x> opcode161 = new Opcode<>(168, 4, "mul-float", format23x);
        MUL_FLOAT = opcode161;
        opcodeArr[168] = opcode161;
        Opcode<Ins23x> opcode162 = new Opcode<>(169, 4, "div-float", format23x);
        DIV_FLOAT = opcode162;
        opcodeArr[169] = opcode162;
        Opcode<Ins23x> opcode163 = new Opcode<>(170, 4, "rem-float", format23x);
        REM_FLOAT = opcode163;
        opcodeArr[170] = opcode163;
        Opcode<Ins23x> opcode164 = new Opcode<>(171, 4, "add-double", format23x2);
        ADD_DOUBLE = opcode164;
        opcodeArr[171] = opcode164;
        Opcode<Ins23x> opcode165 = new Opcode<>(172, 4, "sub-double", format23x2);
        SUB_DOUBLE = opcode165;
        opcodeArr[172] = opcode165;
        Opcode<Ins23x> opcode166 = new Opcode<>(173, 4, "mul-double", format23x2);
        MUL_DOUBLE = opcode166;
        opcodeArr[173] = opcode166;
        Opcode<Ins23x> opcode167 = new Opcode<>(174, 4, "div-double", format23x2);
        DIV_DOUBLE = opcode167;
        opcodeArr[174] = opcode167;
        Opcode<Ins23x> opcode168 = new Opcode<>(175, 4, "rem-double", format23x2);
        REM_DOUBLE = opcode168;
        opcodeArr[175] = opcode168;
        Opcode<Ins12x> opcode169 = new Opcode<>(176, 2, "add-int/2addr", format12x2);
        ADD_INT_2ADDR = opcode169;
        opcodeArr[176] = opcode169;
        Opcode<Ins12x> opcode170 = new Opcode<>(177, 2, "sub-int/2addr", format12x2);
        SUB_INT_2ADDR = opcode170;
        opcodeArr[177] = opcode170;
        Opcode<Ins12x> opcode171 = new Opcode<>(178, 2, "mul-int/2addr", format12x2);
        MUL_INT_2ADDR = opcode171;
        opcodeArr[178] = opcode171;
        Opcode<Ins12x> opcode172 = new Opcode<>(179, 2, "div-int/2addr", format12x2);
        DIV_INT_2ADDR = opcode172;
        opcodeArr[179] = opcode172;
        Opcode<Ins12x> opcode173 = new Opcode<>(180, 2, "rem-int/2addr", format12x2);
        REM_INT_2ADDR = opcode173;
        opcodeArr[180] = opcode173;
        Opcode<Ins12x> opcode174 = new Opcode<>(181, 2, "and-int/2addr", format12x2);
        AND_INT_2ADDR = opcode174;
        opcodeArr[181] = opcode174;
        Opcode<Ins12x> opcode175 = new Opcode<>(182, 2, "or-int/2addr", format12x2);
        OR_INT_2ADDR = opcode175;
        opcodeArr[182] = opcode175;
        Opcode<Ins12x> opcode176 = new Opcode<>(183, 2, "xor-int/2addr", format12x2);
        XOR_INT_2ADDR = opcode176;
        opcodeArr[183] = opcode176;
        Opcode<Ins12x> opcode177 = new Opcode<>(184, 2, "shl-int/2addr", format12x2);
        SHL_INT_2ADDR = opcode177;
        opcodeArr[184] = opcode177;
        Opcode<Ins12x> opcode178 = new Opcode<>(185, 2, "shr-int/2addr", format12x2);
        SHR_INT_2ADDR = opcode178;
        opcodeArr[185] = opcode178;
        Opcode<Ins12x> opcode179 = new Opcode<>(186, 2, "ushr-int/2addr", format12x2);
        USHR_INT_2ADDR = opcode179;
        opcodeArr[186] = opcode179;
        Opcode<Ins12x> opcode180 = new Opcode<>(187, 2, "add-long/2addr", format12x4);
        ADD_LONG_2ADDR = opcode180;
        opcodeArr[187] = opcode180;
        Opcode<Ins12x> opcode181 = new Opcode<>(188, 2, "sub-long/2addr", format12x4);
        SUB_LONG_2ADDR = opcode181;
        opcodeArr[188] = opcode181;
        Opcode<Ins12x> opcode182 = new Opcode<>(189, 2, "mul-long/2addr", new OpcodeFormat.Format12x(RegisterFormat.RW4W_READ4W));
        MUL_LONG_2ADDR = opcode182;
        opcodeArr[189] = opcode182;
        Opcode<Ins12x> opcode183 = new Opcode<>(190, 2, "div-long/2addr", format12x4);
        DIV_LONG_2ADDR = opcode183;
        opcodeArr[190] = opcode183;
        Opcode<Ins12x> opcode184 = new Opcode<>(191, 2, "rem-long/2addr", format12x4);
        REM_LONG_2ADDR = opcode184;
        opcodeArr[191] = opcode184;
        Opcode<Ins12x> opcode185 = new Opcode<>(192, 2, "and-long/2addr", format12x4);
        AND_LONG_2ADDR = opcode185;
        opcodeArr[192] = opcode185;
        Opcode<Ins12x> opcode186 = new Opcode<>(193, 2, "or-long/2addr", format12x3);
        OR_LONG_2ADDR = opcode186;
        opcodeArr[193] = opcode186;
        Opcode<Ins12x> opcode187 = new Opcode<>(194, 2, "xor-long/2addr", format12x3);
        XOR_LONG_2ADDR = opcode187;
        opcodeArr[194] = opcode187;
        Opcode<Ins12x> opcode188 = new Opcode<>(195, 2, "shl-long/2addr", format12x3);
        SHL_LONG_2ADDR = opcode188;
        opcodeArr[195] = opcode188;
        Opcode<Ins12x> opcode189 = new Opcode<>(196, 2, "shr-long/2addr", format12x3);
        SHR_LONG_2ADDR = opcode189;
        opcodeArr[196] = opcode189;
        Opcode<Ins12x> opcode190 = new Opcode<>(197, 2, "ushr-long/2addr", format12x3);
        USHR_LONG_2ADDR = opcode190;
        opcodeArr[197] = opcode190;
        Opcode<Ins12x> opcode191 = new Opcode<>(198, 2, "add-float/2addr", format12x2);
        ADD_FLOAT_2ADDR = opcode191;
        opcodeArr[198] = opcode191;
        Opcode<Ins12x> opcode192 = new Opcode<>(199, 2, "sub-float/2addr", format12x2);
        SUB_FLOAT_2ADDR = opcode192;
        opcodeArr[199] = opcode192;
        Opcode<Ins12x> opcode193 = new Opcode<>(200, 2, "mul-float/2addr", format12x2);
        MUL_FLOAT_2ADDR = opcode193;
        opcodeArr[200] = opcode193;
        Opcode<Ins12x> opcode194 = new Opcode<>(201, 2, "div-float/2addr", format12x2);
        DIV_FLOAT_2ADDR = opcode194;
        opcodeArr[201] = opcode194;
        Opcode<Ins12x> opcode195 = new Opcode<>(202, 2, "rem-float/2addr", format12x2);
        REM_FLOAT_2ADDR = opcode195;
        opcodeArr[202] = opcode195;
        Opcode<Ins12x> opcode196 = new Opcode<>(203, 2, "add-double/2addr", format12x4);
        ADD_DOUBLE_2ADDR = opcode196;
        opcodeArr[203] = opcode196;
        Opcode<Ins12x> opcode197 = new Opcode<>(204, 2, "sub-double/2addr", format12x4);
        SUB_DOUBLE_2ADDR = opcode197;
        opcodeArr[204] = opcode197;
        Opcode<Ins12x> opcode198 = new Opcode<>(205, 2, "mul-double/2addr", format12x4);
        MUL_DOUBLE_2ADDR = opcode198;
        opcodeArr[205] = opcode198;
        Opcode<Ins12x> opcode199 = new Opcode<>(206, 2, "div-double/2addr", format12x4);
        DIV_DOUBLE_2ADDR = opcode199;
        opcodeArr[206] = opcode199;
        Opcode<Ins12x> opcode200 = new Opcode<>(207, 2, "rem-double/2addr", format12x4);
        REM_DOUBLE_2ADDR = opcode200;
        opcodeArr[207] = opcode200;
        Opcode<Ins22s> opcode201 = new Opcode<>(208, 4, "add-int/lit16", format22s);
        ADD_INT_LIT16 = opcode201;
        opcodeArr[208] = opcode201;
        Opcode<Ins22s> opcode202 = new Opcode<>(209, 4, "rsub-int", format22s);
        RSUB_INT = opcode202;
        opcodeArr[209] = opcode202;
        Opcode<Ins22s> opcode203 = new Opcode<>(210, 4, "mul-int/lit16", format22s);
        MUL_INT_LIT16 = opcode203;
        opcodeArr[210] = opcode203;
        Opcode<Ins22s> opcode204 = new Opcode<>(211, 4, "div-int/lit16", format22s);
        DIV_INT_LIT16 = opcode204;
        opcodeArr[211] = opcode204;
        Opcode<Ins22s> opcode205 = new Opcode<>(212, 4, "rem-int/lit16", format22s);
        REM_INT_LIT16 = opcode205;
        opcodeArr[212] = opcode205;
        Opcode<Ins22s> opcode206 = new Opcode<>(213, 4, "and-int/lit16", format22s);
        AND_INT_LIT16 = opcode206;
        opcodeArr[213] = opcode206;
        Opcode<Ins22s> opcode207 = new Opcode<>(214, 4, "or-int/lit16", format22s);
        OR_INT_LIT16 = opcode207;
        opcodeArr[214] = opcode207;
        Opcode<Ins22s> opcode208 = new Opcode<>(215, 4, "xor-int/lit16", format22s);
        XOR_INT_LIT16 = opcode208;
        opcodeArr[215] = opcode208;
        Opcode<Ins22b> opcode209 = new Opcode<>(216, 4, "add-int/lit8", format22b);
        ADD_INT_LIT8 = opcode209;
        opcodeArr[216] = opcode209;
        Opcode<Ins22b> opcode210 = new Opcode<>(217, 4, "rsub-int/lit8", format22b);
        RSUB_INT_LIT8 = opcode210;
        opcodeArr[217] = opcode210;
        Opcode<Ins22b> opcode211 = new Opcode<>(218, 4, "mul-int/lit8", format22b);
        MUL_INT_LIT8 = opcode211;
        opcodeArr[218] = opcode211;
        Opcode<Ins22b> opcode212 = new Opcode<>(219, 4, "div-int/lit8", format22b);
        DIV_INT_LIT8 = opcode212;
        opcodeArr[219] = opcode212;
        Opcode<Ins22b> opcode213 = new Opcode<>(220, 4, "rem-int/lit8", format22b);
        REM_INT_LIT8 = opcode213;
        opcodeArr[220] = opcode213;
        Opcode<Ins22b> opcode214 = new Opcode<>(221, 4, "and-int/lit8", format22b);
        AND_INT_LIT8 = opcode214;
        opcodeArr[221] = opcode214;
        Opcode<Ins22b> opcode215 = new Opcode<>(222, 4, "or-int/lit8", format22b);
        OR_INT_LIT8 = opcode215;
        opcodeArr[222] = opcode215;
        Opcode<Ins22b> opcode216 = new Opcode<>(223, 4, "xor-int/lit8", format22b);
        XOR_INT_LIT8 = opcode216;
        opcodeArr[223] = opcode216;
        Opcode<Ins22b> opcode217 = new Opcode<>(224, 4, "shl-int/lit8", format22b);
        SHL_INT_LIT8 = opcode217;
        opcodeArr[224] = opcode217;
        Opcode<Ins22b> opcode218 = new Opcode<>(225, 4, "shr-int/lit8", format22b);
        SHR_INT_LIT8 = opcode218;
        opcodeArr[225] = opcode218;
        Opcode<Ins22b> opcode219 = new Opcode<>(226, 4, "ushr-int/lit8", format22b);
        USHR_INT_LIT8 = opcode219;
        opcodeArr[226] = opcode219;
        Opcode<Ins22c> opcode220 = new Opcode<>(227, 4, "iget-volatile", format22c);
        IGET_VOLATILE = opcode220;
        opcodeArr[227] = opcode220;
        Opcode<Ins22c> opcode221 = new Opcode<>(228, 4, "iput-volatile", format22c2);
        IPUT_VOLATILE = opcode221;
        opcodeArr[228] = opcode221;
        Opcode<Ins21c> opcode222 = new Opcode<>(229, 4, "sget-volatile", format21c2);
        SGET_VOLATILE = opcode222;
        opcodeArr[229] = opcode222;
        Opcode<Ins21c> opcode223 = new Opcode<>(230, 4, "sput-volatile", format21c3);
        SPUT_VOLATILE = opcode223;
        opcodeArr[230] = opcode223;
        Opcode<Ins22c> opcode224 = new Opcode<>(231, 4, "iget-object-volatile", format22c);
        IGET_OBJECT_VOLATILE = opcode224;
        opcodeArr[231] = opcode224;
        Opcode<Ins22c> opcode225 = new Opcode<>(232, 4, "iget-wide-volatile", new OpcodeFormat.Format22c(RegisterFormat.WRITE4W_READ4, OperandType.FIELD));
        IGET_WIDE_VOLATILE = opcode225;
        opcodeArr[232] = opcode225;
        Opcode<Ins22c> opcode226 = new Opcode<>(233, 4, "iput-wide-volatile", new OpcodeFormat.Format22c(RegisterFormat.READ4W_READ4, OperandType.FIELD));
        IPUT_WIDE_VOLATILE = opcode226;
        opcodeArr[233] = opcode226;
        Opcode<Ins21c> opcode227 = new Opcode<>(234, 4, "sget-wide-volatile", new OpcodeFormat.Format21c(RegisterFormat.WRITE8W, OperandType.FIELD));
        SGET_WIDE_VOLATILE = opcode227;
        opcodeArr[234] = opcode227;
        Opcode<Ins21c> opcode228 = new Opcode<>(235, 4, "sput-wide-volatile", new OpcodeFormat.Format21c(RegisterFormat.READ8W, OperandType.FIELD));
        SPUT_WIDE_VOLATILE = opcode228;
        opcodeArr[235] = opcode228;
        Opcode<Ins22cs> opcode229 = new Opcode<>(236, 4, "iput-byte-quick", format22cs);
        IPUT_BYTE_QUICK = opcode229;
        opcodeArr[236] = opcode229;
        Opcode<Ins20bc> opcode230 = new Opcode<>(237, 4, "throw-verification-error", format20bc);
        THROW_VERIFICATION_ERROR = opcode230;
        opcodeArr[237] = opcode230;
        Opcode<Ins35mi> opcode231 = new Opcode<>(238, 6, "execute-inline", new OpcodeFormat.Format35mi(OperandType.METHOD));
        EXECUTE_INLINE = opcode231;
        opcodeArr[238] = opcode231;
        Opcode<Ins3rmi> opcode232 = new Opcode<>(239, 6, "execute-inline/range", new OpcodeFormat.Format3rmi(OperandType.METHOD));
        EXECUTE_INLINE_RANGE = opcode232;
        opcodeArr[239] = opcode232;
        Opcode<Ins35c> opcode233 = new Opcode<>(240, 6, "invoke-direct-empty", format35c);
        INVOKE_DIRECT_EMPTY = opcode233;
        opcodeArr[240] = opcode233;
        Opcode<Ins10x> opcode234 = new Opcode<>(241, 2, "return-void-barrier", format10x);
        RETURN_VOID_BARRIER = opcode234;
        opcodeArr[241] = opcode234;
        Opcode<Ins22cs> opcode235 = new Opcode<>(242, 4, "iget-quick", format22cs);
        IGET_QUICK = opcode235;
        opcodeArr[242] = opcode235;
        Opcode<Ins22cs> opcode236 = new Opcode<>(243, 4, "iget-wide-quick", new OpcodeFormat.Format22cs(RegisterFormat.READ4W_READ4, OperandType.FIELD));
        IGET_WIDE_QUICK = opcode236;
        opcodeArr[243] = opcode236;
        Opcode<Ins22cs> opcode237 = new Opcode<>(244, 4, "iget-object-quick", format22cs);
        IGET_OBJECT_QUICK = opcode237;
        opcodeArr[244] = opcode237;
        Opcode<Ins22cs> opcode238 = new Opcode<>(245, 4, "iput-quick", format22cs);
        IPUT_QUICK = opcode238;
        opcodeArr[245] = opcode238;
        Opcode<Ins22cs> opcode239 = new Opcode<>(246, 4, "iput-wide-quick", new OpcodeFormat.Format22cs(RegisterFormat.READ4W_READ4, OperandType.FIELD));
        IPUT_WIDE_QUICK = opcode239;
        opcodeArr[246] = opcode239;
        Opcode<Ins22cs> opcode240 = new Opcode<>(247, 4, "iput-object-quick", format22cs);
        IPUT_OBJECT_QUICK = opcode240;
        opcodeArr[247] = opcode240;
        Opcode<Ins35ms> opcode241 = new Opcode<>(248, 6, "invoke-virtual-quick", new OpcodeFormat.Format35ms(OperandType.METHOD));
        INVOKE_VIRTUAL_QUICK = opcode241;
        opcodeArr[248] = opcode241;
        Opcode<Ins3rms> opcode242 = new Opcode<>(249, 6, "invoke-virtual-quick/range", new OpcodeFormat.Format3rms(OperandType.METHOD));
        INVOKE_VIRTUAL_QUICK_RANGE = opcode242;
        opcodeArr[249] = opcode242;
        Opcode<Ins45cc> opcode243 = new Opcode<>(ProgressIndicatorKt.FirstLineTailDelay, 8, "invoke-polymorphic", new OpcodeFormat.Format45cc(OperandType.METHOD_AND_PROTO));
        INVOKE_POLYMORPHIC = opcode243;
        opcodeArr[250] = opcode243;
        Opcode<Ins4rcc> opcode244 = new Opcode<>(251, 8, "invoke-polymorphic/range", new OpcodeFormat.Format4rcc(OperandType.METHOD_AND_PROTO));
        INVOKE_POLYMORPHIC_RANGE = opcode244;
        opcodeArr[251] = opcode244;
        Opcode<Ins35c> opcode245 = new Opcode<>(252, 6, "invoke-custom", new OpcodeFormat.Format35c(OperandType.CALL_SITE));
        INVOKE_CUSTOM = opcode245;
        opcodeArr[252] = opcode245;
        Opcode<Ins3rc> opcode246 = new Opcode<>(253, 6, "invoke-custom/range", new OpcodeFormat.Format3rc(OperandType.CALL_SITE));
        INVOKE_CUSTOM_RANGE = opcode246;
        opcodeArr[253] = opcode246;
        Opcode<Ins21c> opcode247 = new Opcode<>(254, 4, "const-method-handle", new OpcodeFormat.Format21c(OperandType.METHOD_HANDLE));
        CONST_METHOD_HANDLE = opcode247;
        opcodeArr[254] = opcode247;
        Opcode<Ins21c> opcode248 = new Opcode<>(255, 4, "const-method-type", new OpcodeFormat.Format21c(OperandType.PROTO));
        CONST_METHOD_TYPE = opcode248;
        opcodeArr[255] = opcode248;
        Opcode<InsPackedSwitchData> opcode249 = new Opcode<>(256, -1, "packed-switch-payload", new OpcodeFormat.FormatPackedSwitchData());
        PACKED_SWITCH_PAYLOAD = opcode249;
        Opcode<InsSparseSwitchData> opcode250 = new Opcode<>(512, -1, "sparse-switch-payload", new OpcodeFormat.FormatSparseSwitchData());
        SPARSE_SWITCH_PAYLOAD = opcode250;
        Opcode<InsArrayData> opcode251 = new Opcode<>(768, -1, "array-data", new OpcodeFormat.FormatArrayData());
        ARRAY_PAYLOAD = opcode251;
        Opcode<Ins22cs> opcode252 = new Opcode<>(235, 4, "iput-boolean-quick", format22cs);
        IPUT_BOOLEAN_QUICK = opcode252;
        Opcode<Ins22cs> opcode253 = new Opcode<>(237, 4, "iput-char-quick", format22cs);
        IPUT_CHAR_QUICK = opcode253;
        Opcode<Ins22cs> opcode254 = new Opcode<>(238, 4, "iput-short-quick", format22cs);
        IPUT_SHORT_QUICK = opcode254;
        Opcode<Ins22cs> opcode255 = new Opcode<>(239, 4, "iget-boolean-quick", format22cs);
        IGET_BOOLEAN_QUICK = opcode255;
        Opcode<Ins3rc> opcode256 = new Opcode<>(240, 6, "invoke-object-init/range", format3rc);
        INVOKE_OBJECT_INIT_RANGE = opcode256;
        Opcode<Ins22cs> opcode257 = new Opcode<>(241, 4, "iget-char-quick", format22cs);
        IGET_CHAR_QUICK = opcode257;
        Opcode<Ins22cs> opcode258 = new Opcode<>(242, 4, "iget-short-quick", format22cs);
        IGET_SHORT_QUICK = opcode258;
        Opcode<Ins35ms> opcode259 = new Opcode<>(ProgressIndicatorKt.FirstLineTailDelay, 6, "invoke-super-quick", new OpcodeFormat.Format35ms(OperandType.METHOD));
        INVOKE_SUPER_QUICK = opcode259;
        Opcode<Ins3rms> opcode260 = new Opcode<>(251, 6, "invoke-super-quick/range", new OpcodeFormat.Format3rms(OperandType.METHOD));
        INVOKE_SUPER_QUICK_RANGE = opcode260;
        Opcode<Ins22c> opcode261 = new Opcode<>(252, 4, "iput-object-volatile", format22c);
        IPUT_OBJECT_VOLATILE = opcode261;
        Opcode<Ins21c> opcode262 = new Opcode<>(253, 4, "sget-object-volatile", format21c2);
        SGET_OBJECT_VOLATILE = opcode262;
        Opcode<Ins21c> opcode263 = new Opcode<>(254, 4, "sput-object-volatile", format21c3);
        SPUT_OBJECT_VOLATILE = opcode263;
        Opcode<Ins22cs> opcode264 = new Opcode<>(240, 4, "iget-byte-quick", format22cs);
        IGET_BYTE_QUICK = opcode264;
        int i = 0;
        while (i < 256) {
            Opcode opcode265 = opcodeArr[i];
            if (opcode265 == null) {
                hashMap = hashMap3;
            } else {
                hashMap = hashMap3;
                hashMap.put(opcode265.name, opcode265);
            }
            i++;
            hashMap3 = hashMap;
        }
        HashMap hashMap4 = hashMap3;
        for (Opcode<?> opcode266 : PAYLOADS) {
            hashMap4.put(((Opcode) opcode266).name, opcode266);
        }
        for (Opcode<?> opcode267 : VALUES_2) {
            hashMap4.put(((Opcode) opcode267).name, opcode267);
        }
        for (Opcode<?> opcode268 : VALUES_3) {
            hashMap4.put(((Opcode) opcode268).name, opcode268);
        }
        OPCODES = new Opcodes<Opcode<?>>() { // from class: com.reandroid.dex.ins.Opcode.1
            @Override // com.reandroid.dex.program.Opcodes
            public int count() {
                return 0;
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.reandroid.dex.program.Opcodes
            public Opcode<?> get(int i2) {
                return Opcode.valueOf(i2);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.reandroid.dex.program.Opcodes
            public Opcode<?> get(String str) {
                return Opcode.valueOf(str);
            }

            @Override // com.reandroid.dex.program.Opcodes, java.lang.Iterable
            public Iterator<Opcode<?>> iterator() {
                return Opcode.values();
            }

            @Override // com.reandroid.dex.program.ProgramTypeDescriptor
            public ProgramType programType() {
                return ProgramType.DEX;
            }
        };
    }

    private Opcode(int i, int i2, String str, OpcodeFormat<T> opcodeFormat) {
        this.value = i;
        this.size = i2;
        this.name = str;
        this.opcodeFormat = opcodeFormat;
    }

    public int size() {
        return this.size;
    }

    @Override // com.reandroid.dex.program.InstructionOpcode
    public int getValue() {
        return this.value;
    }

    @Override // com.reandroid.dex.program.InstructionOpcode
    public String getName() {
        return this.name;
    }

    @Override // com.reandroid.dex.program.ProgramTypeDescriptor
    public ProgramType programType() {
        return ProgramType.DEX;
    }

    public boolean hasOutRegisters() {
        return getRegisterFormat().isOut();
    }

    public boolean isConstString() {
        int i = this.value;
        return i == 26 || i == 27;
    }

    public boolean isArrayGet() {
        int i = this.value;
        return i >= 68 && i <= 74;
    }

    public boolean isArrayPut() {
        int i = this.value;
        return i >= 75 && i <= 81;
    }

    public boolean isArrayOp() {
        int i = this.value;
        return i >= 68 && i <= 81;
    }

    public boolean isFieldOp() {
        int i = this.value;
        return i >= 82 && i <= 109;
    }

    public boolean isFieldInstanceOp() {
        int i = this.value;
        return i >= 82 && i <= 95;
    }

    public boolean isFieldInstanceGet() {
        int i = this.value;
        return i >= 82 && i <= 88;
    }

    public boolean isFieldInstancePut() {
        int i = this.value;
        return i >= 89 && i <= 95;
    }

    public boolean isFieldStaticOp() {
        int i = this.value;
        return i >= 96 && i <= 109;
    }

    public boolean isFieldStaticGet() {
        int i = this.value;
        return i >= 96 && i <= 102;
    }

    public boolean isFieldStaticPut() {
        int i = this.value;
        return i >= 103 && i <= 109;
    }

    public boolean isFieldGet() {
        return isFieldInstanceGet() || isFieldStaticGet();
    }

    public boolean isFieldPut() {
        return isFieldInstancePut() || isFieldStaticPut();
    }

    public boolean isMethodInvokeVirtual() {
        int i = this.value;
        return i == 110 || i == 116;
    }

    public boolean isMethodInvokeSuper() {
        int i = this.value;
        return i == 111 || i == 117;
    }

    public boolean isMethodInvokeDirect() {
        int i = this.value;
        return i == 112 || i == 118;
    }

    public boolean isMethodInvokeStatic() {
        int i = this.value;
        return i == 113 || i == 119;
    }

    public boolean isMethodInvokeInterface() {
        int i = this.value;
        return i == 114 || i == 120;
    }

    public boolean isMethodInvoke() {
        int i = this.value;
        return i != 115 && i >= 110 && i <= 120;
    }

    public boolean isConstNumber() {
        int i = this.value;
        return i >= 18 && i <= 25;
    }

    public boolean isConstInteger() {
        int i = this.value;
        return i >= 18 && i <= 21;
    }

    public boolean isConstWide() {
        int i = this.value;
        return i >= 22 && i <= 25;
    }

    public boolean isReturn() {
        int i = this.value;
        return (i >= 14 && i <= 17) || i == 241 || i == 115;
    }

    public boolean isMoveResult() {
        int i = this.value;
        return i == 10 || i == 11 || i == 12;
    }

    public boolean isMove() {
        int i = this.value;
        return i >= 1 && i <= 9;
    }

    public boolean isIfTest() {
        int i = this.value;
        return i >= 50 && i <= 61;
    }

    public boolean isGoto() {
        int i = this.value;
        return i == 40 || i == 41 || i == 42;
    }

    public boolean isSwitch() {
        int i = this.value;
        return i == 43 || i == 44;
    }

    public boolean isPayload() {
        int i = this.value;
        return i == 256 || i == 512 || i == 768;
    }

    public boolean isInsBranching() {
        return isIfTest() || isGoto();
    }

    public boolean isBranching() {
        return isInsBranching() || isSwitch();
    }

    public boolean isMethodExit() {
        return isReturn() || this == THROW;
    }

    public boolean isRange() {
        return getRegisterFormat().isRange();
    }

    public SectionType<? extends IdItem> getSectionType() {
        return this.opcodeFormat.getSectionType();
    }

    public SectionType<? extends IdItem> getSectionType2() {
        return this.opcodeFormat.getSectionType2();
    }

    public RegisterFormat getRegisterFormat() {
        return this.opcodeFormat.getRegisterFormat();
    }

    public OperandType getOperandType() {
        return this.opcodeFormat.getOperandType();
    }

    @Override // com.reandroid.arsc.base.BlockCreator
    public T newInstance() {
        return this.opcodeFormat.newInstance(this);
    }

    @Override // com.reandroid.dex.smali.SmaliFormat
    public void append(SmaliWriter smaliWriter) throws IOException {
        smaliWriter.append((CharSequence) getName());
        smaliWriter.append(' ');
    }

    public String toString() {
        return getName();
    }

    public static Opcode<?> valueOf(int i) {
        if (i <= 255) {
            return VALUES[i];
        }
        for (Opcode<?> opcode : PAYLOADS) {
            if (i == ((Opcode) opcode).value) {
                return opcode;
            }
        }
        return null;
    }

    public static Opcode<?> valueOf(String str) {
        return NAME_MAP.get(str);
    }

    public static Iterator<Opcode<?>> values() {
        return CombiningIterator.four(new ArrayIterator(VALUES), new ArrayIterator(PAYLOADS), new ArrayIterator(VALUES_2), new ArrayIterator(VALUES_3));
    }

    public static Opcode<?> read(BlockReader blockReader) throws IOException {
        int read = blockReader.read();
        if (read == 0) {
            read = blockReader.read() << 8;
            blockReader.offset(-1);
        }
        blockReader.offset(-1);
        return valueOf(read);
    }

    public static Opcode<?> parseSmali(SmaliReader smaliReader, boolean z) {
        String string;
        smaliReader.skipWhitespaces();
        if (!isPrefix(smaliReader.get())) {
            return null;
        }
        int indexOfWhiteSpaceOrComment = smaliReader.indexOfWhiteSpaceOrComment() - smaliReader.position();
        if (z) {
            string = smaliReader.readString(indexOfWhiteSpaceOrComment);
        } else {
            string = smaliReader.getString(indexOfWhiteSpaceOrComment);
        }
        return valueOf(string);
    }

    public static Opcode<?> parse(String str) {
        return parse(0, str);
    }

    public static Opcode<?> parse(int i, String str) {
        int indexOf;
        int skipWhitespace = StringsUtil.skipWhitespace(i, str);
        if (skipWhitespace != str.length() && (indexOf = str.indexOf(32, skipWhitespace + 1)) >= skipWhitespace) {
            return valueOf(str.substring(skipWhitespace, indexOf));
        }
        return null;
    }

    public static Opcode<?> getConstIntegerFor(int i) {
        if (i >= -8 && i <= 7) {
            return CONST_4;
        }
        if (i >= -32768 && i <= 32767) {
            return CONST_16;
        }
        if ((i & 65535) == 0) {
            return CONST_HIGH16;
        }
        return CONST;
    }

    public static Opcode<?> getConstWideFor(long j) {
        if (j >= -32768 && j <= 32767) {
            return CONST_WIDE_16;
        }
        if ((281474976710655L & j) == 0) {
            return CONST_WIDE_HIGH16;
        }
        if (j >= SieveCacheKt.NodeMetaAndPreviousMask && j <= SieveCacheKt.NodeLinkMask) {
            return CONST_WIDE_32;
        }
        return CONST_WIDE;
    }

    public static Opcode<?> getReturnForType(TypeKey typeKey) {
        if (TypeKey.TYPE_V.equals(typeKey)) {
            return RETURN_VOID;
        }
        if (!typeKey.isPrimitive()) {
            return RETURN_OBJECT;
        }
        if (typeKey.isWide()) {
            return RETURN_WIDE;
        }
        return RETURN;
    }

    public static Opcode<?> getMoveResultForType(TypeKey typeKey) {
        if (TypeKey.TYPE_V.equals(typeKey)) {
            return null;
        }
        if (!typeKey.isPrimitive()) {
            return MOVE_RESULT_OBJECT;
        }
        if (typeKey.isWide()) {
            return MOVE_RESULT_WIDE;
        }
        return MOVE_RESULT;
    }

    public static Opcode<?> getMoveForType(TypeKey typeKey, int i, int i2) {
        if (i > 255) {
            return getMove16ForType(typeKey);
        }
        if (i > 15 || i2 > 15) {
            return getMoveFrom16ForType(typeKey);
        }
        return getMoveForType(typeKey);
    }

    public static Opcode<?> getMoveForType(TypeKey typeKey) {
        if (TypeKey.TYPE_V.equals(typeKey)) {
            return null;
        }
        if (!typeKey.isPrimitive()) {
            return MOVE_OBJECT;
        }
        if (typeKey.isWide()) {
            return MOVE_WIDE;
        }
        return MOVE;
    }

    public static Opcode<?> getMoveFrom16ForType(TypeKey typeKey) {
        if (TypeKey.TYPE_V.equals(typeKey)) {
            return null;
        }
        if (!typeKey.isPrimitive()) {
            return MOVE_OBJECT_FROM16;
        }
        if (typeKey.isWide()) {
            return MOVE_WIDE_FROM16;
        }
        return MOVE_FROM16;
    }

    public static Opcode<?> getMove16ForType(TypeKey typeKey) {
        if (TypeKey.TYPE_V.equals(typeKey)) {
            return null;
        }
        if (!typeKey.isPrimitive()) {
            return MOVE_OBJECT_16;
        }
        if (typeKey.isWide()) {
            return MOVE_WIDE_16;
        }
        return MOVE_16;
    }

    public static TypeKey typeOfArrayOperation(Opcode<?> opcode) {
        if (opcode == AGET_BYTE || opcode == APUT_BYTE) {
            return TypeKey.TYPE_B;
        }
        if (opcode == AGET_CHAR || opcode == APUT_CHAR) {
            return TypeKey.TYPE_C;
        }
        if (opcode == AGET_BOOLEAN || opcode == APUT_BOOLEAN) {
            return TypeKey.TYPE_Z;
        }
        if (opcode == AGET || opcode == APUT) {
            return TypeKey.TYPE_I;
        }
        if (opcode == AGET_WIDE || opcode == APUT_WIDE) {
            return TypeKey.TYPE_J;
        }
        return TypeKey.OBJECT;
    }
}
