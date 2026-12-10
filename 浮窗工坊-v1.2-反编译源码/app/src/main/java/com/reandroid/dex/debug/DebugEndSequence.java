package com.reandroid.dex.debug;

/* loaded from: classes2.dex */
public class DebugEndSequence extends DebugElementBlock {
    public static final DebugEndSequence INSTANCE = new DebugEndSequence();

    private DebugEndSequence() {
        super(0, DebugElementType.END_SEQUENCE);
    }

    @Override // com.reandroid.dex.debug.DebugElementBlock
    public DebugElementType<DebugEndSequence> getElementType() {
        return DebugElementType.END_SEQUENCE;
    }
}
