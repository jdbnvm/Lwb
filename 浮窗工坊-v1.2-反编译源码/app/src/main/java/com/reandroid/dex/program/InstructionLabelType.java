package com.reandroid.dex.program;

import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HexUtil;
import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.StringsUtil;

/* loaded from: classes2.dex */
public class InstructionLabelType implements Comparable<InstructionLabelType> {
    private final int order;
    private final String prefix;
    public static final InstructionLabelType LINE = new InstructionLabelType(0, ".line ");
    public static final InstructionLabelType DEBUG = new InstructionLabelType(1, "");
    public static final InstructionLabelType TRY_END = new InstructionLabelType(8, ":try_end_");
    public static final InstructionLabelType CATCH_HANDLER = new InstructionLabelType(9, ".catch ");
    public static final InstructionLabelType CATCH_ALL_HANDLER = new InstructionLabelType(10, ".catchall ");
    public static final InstructionLabelType CATCH = new InstructionLabelType(16, ":catch_");
    public static final InstructionLabelType CATCH_ALL = new InstructionLabelType(17, ":catchall_");
    public static final InstructionLabelType COND = new InstructionLabelType(24, ":cond_");
    public static final InstructionLabelType GOTO = new InstructionLabelType(25, ":goto_");
    public static final InstructionLabelType ARRAY = new InstructionLabelType(32, ":array_");
    public static final InstructionLabelType ARRAY_DATA = new InstructionLabelType(33, ":array_data_");
    public static final InstructionLabelType P_SWITCH_DATA = new InstructionLabelType(34, ":pswitch_data_");
    public static final InstructionLabelType S_SWITCH_DATA = new InstructionLabelType(35, ":sswitch_data_");
    public static final InstructionLabelType P_SWITCH = new InstructionLabelType(40, ":pswitch_");
    public static final InstructionLabelType S_SWITCH = new InstructionLabelType(41, ":sswitch_");
    public static final InstructionLabelType INSTRUCTION = new InstructionLabelType(48, ":label_");
    public static final InstructionLabelType INSTRUCTION_OTHER = new InstructionLabelType(49, "");
    public static final InstructionLabelType TRY_START = new InstructionLabelType(56, ":try_start_");
    public static final InstructionLabelType OTHER = new InstructionLabelType(72, "");

    private InstructionLabelType(int i, String str) {
        this.order = i;
        this.prefix = str;
    }

    public int getOrder() {
        return this.order;
    }

    public String prefix() {
        return this.prefix;
    }

    public boolean isHandler() {
        return CATCH_HANDLER == this || CATCH_ALL_HANDLER == this;
    }

    public String buildLabelName(int i) {
        return buildLabelName(i, true);
    }

    public String buildLabelName(int i, boolean z) {
        String prefix = prefix();
        if (StringsUtil.isEmpty(prefix)) {
            return "";
        }
        if (z) {
            return HexUtil.toHex(prefix, i, 1);
        }
        return prefix + i;
    }

    @Override // java.lang.Comparable
    public int compareTo(InstructionLabelType instructionLabelType) {
        if (instructionLabelType == this || instructionLabelType == null) {
            return 0;
        }
        return CompareUtil.compare(this.order, instructionLabelType.order);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            InstructionLabelType instructionLabelType = (InstructionLabelType) obj;
            if (this.order == instructionLabelType.order && ObjectsUtil.equals(this.prefix, instructionLabelType.prefix)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return this.order + 31 + ObjectsUtil.hash(this.prefix);
    }

    public String toString() {
        return this.prefix;
    }
}
