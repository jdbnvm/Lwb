package com.reandroid.dex.debug;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.BlockCreator;
import com.reandroid.arsc.p011io.BlockReader;
import com.reandroid.dex.debug.DebugElementBlock;
import com.reandroid.dex.smali.SmaliDirective;
import java.io.IOException;

/* loaded from: classes2.dex */
public class DebugElementType<T extends DebugElementBlock> {
    public static final DebugElementType<DebugAdvanceLine> ADVANCE_LINE;
    public static final DebugElementType<DebugAdvancePc> ADVANCE_PC;
    public static final DebugElementType<DebugEndLocalBlock> END_LOCAL;
    public static final DebugElementType<DebugEndSequence> END_SEQUENCE;
    public static final DebugElementType<DebugEpilogueBlock> EPILOGUE;
    public static final DebugElementType<DebugLineNumberBlock> LINE_NUMBER;
    public static final DebugElementType<DebugPrologueBlock> PROLOGUE;
    public static final DebugElementType<DebugRestartLocalBlock> RESTART_LOCAL;
    public static final DebugElementType<DebugSetSourceFileBlock> SET_SOURCE_FILE;
    public static final DebugElementType<DebugStartLocalBlock> START_LOCAL;
    public static final DebugElementType<DebugStartLocalExtended> START_LOCAL_EXTENDED;
    public static final DebugElementType<?>[] VALUES;
    private final BlockCreator<T> blockCreator;
    private final SmaliDirective directive;
    private final int flag;
    private final String name;

    /* renamed from: is */
    public boolean m124is(DebugElementType<?> debugElementType) {
        return debugElementType == this;
    }

    static {
        VALUES = new DebugElementType[]{r1, r1, r1, r1, r1, r1, r1, r1, r1, r1, r1};
        DebugElementType<DebugEndSequence> debugElementType = new DebugElementType<>("END_SEQUENCE", 0, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda0
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                DebugEndSequence debugEndSequence;
                debugEndSequence = DebugEndSequence.INSTANCE;
                return debugEndSequence;
            }
        });
        END_SEQUENCE = debugElementType;
        DebugElementType<DebugAdvancePc> debugElementType2 = new DebugElementType<>("ADVANCE_PC", 1, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda3
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugAdvancePc();
            }
        });
        ADVANCE_PC = debugElementType2;
        DebugElementType<DebugAdvanceLine> debugElementType3 = new DebugElementType<>("ADVANCE_LINE", 2, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda4
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugAdvanceLine();
            }
        });
        ADVANCE_LINE = debugElementType3;
        DebugElementType<DebugStartLocalBlock> debugElementType4 = new DebugElementType<>("START_LOCAL", SmaliDirective.LOCAL, 3, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda5
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugStartLocalBlock();
            }
        });
        START_LOCAL = debugElementType4;
        DebugElementType<DebugStartLocalExtended> debugElementType5 = new DebugElementType<>("START_LOCAL_EXTENDED", SmaliDirective.LOCAL, 4, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda6
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugStartLocalExtended();
            }
        });
        START_LOCAL_EXTENDED = debugElementType5;
        DebugElementType<DebugEndLocalBlock> debugElementType6 = new DebugElementType<>("END_LOCAL", SmaliDirective.END_LOCAL, 5, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda7
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugEndLocalBlock();
            }
        });
        END_LOCAL = debugElementType6;
        DebugElementType<DebugRestartLocalBlock> debugElementType7 = new DebugElementType<>("RESTART_LOCAL", SmaliDirective.RESTART_LOCAL, 6, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda8
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugRestartLocalBlock();
            }
        });
        RESTART_LOCAL = debugElementType7;
        DebugElementType<DebugPrologueBlock> debugElementType8 = new DebugElementType<>("PROLOGUE", SmaliDirective.PROLOGUE, 7, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda9
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugPrologueBlock();
            }
        });
        PROLOGUE = debugElementType8;
        DebugElementType<DebugEpilogueBlock> debugElementType9 = new DebugElementType<>("EPILOGUE", SmaliDirective.EPILOGUE, 8, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda10
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugEpilogueBlock();
            }
        });
        EPILOGUE = debugElementType9;
        DebugElementType<DebugSetSourceFileBlock> debugElementType10 = new DebugElementType<>("SET_SOURCE_FILE", SmaliDirective.SET_SOURCE_FILE, 9, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda1
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugSetSourceFileBlock();
            }
        });
        SET_SOURCE_FILE = debugElementType10;
        DebugElementType<DebugLineNumberBlock> debugElementType11 = new DebugElementType<>("LINE_NUMBER", SmaliDirective.LINE, 10, new BlockCreator() { // from class: com.reandroid.dex.debug.DebugElementType$$ExternalSyntheticLambda2
            @Override // com.reandroid.arsc.base.BlockCreator
            public final Block newInstance() {
                return new DebugLineNumberBlock();
            }
        });
        LINE_NUMBER = debugElementType11;
    }

    private DebugElementType(String str, SmaliDirective smaliDirective, int i, BlockCreator<T> blockCreator) {
        this.name = str;
        this.directive = smaliDirective;
        this.flag = i;
        this.blockCreator = blockCreator;
    }

    private DebugElementType(String str, int i, BlockCreator<T> blockCreator) {
        this(str, null, i, blockCreator);
    }

    public String getName() {
        return this.name;
    }

    public SmaliDirective getSmaliDirective() {
        return this.directive;
    }

    public int getFlag() {
        return this.flag;
    }

    public T newInstance() {
        return this.blockCreator.newInstance();
    }

    public T newDebugBlock() {
        return this.blockCreator.newInstance();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && this.flag == ((DebugElementType) obj).flag;
    }

    public int hashCode() {
        return this.flag;
    }

    public String toString() {
        SmaliDirective smaliDirective = this.directive;
        if (smaliDirective != null) {
            return smaliDirective.toString();
        }
        return this.name;
    }

    public static DebugElementType<?> readFlag(BlockReader blockReader) throws IOException {
        int read = blockReader.read();
        blockReader.offset(-1);
        return fromFlag(read);
    }

    public static DebugElementType<?> fromFlag(int i) {
        int i2 = i & 255;
        if (i2 > 10) {
            i2 = 10;
        }
        return VALUES[i2];
    }
}
