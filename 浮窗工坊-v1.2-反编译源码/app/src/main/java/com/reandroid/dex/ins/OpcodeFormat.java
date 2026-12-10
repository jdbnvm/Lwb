package com.reandroid.dex.ins;

import com.reandroid.dex.common.OperandType;
import com.reandroid.dex.common.RegisterFormat;
import com.reandroid.dex.ins.Ins;
import com.reandroid.dex.p012id.IdItem;
import com.reandroid.dex.sections.SectionType;

/* loaded from: classes2.dex */
abstract class OpcodeFormat<T extends Ins> {
    private final OperandType operandType;
    private final RegisterFormat registerFormat;

    public abstract T newInstance(Opcode<?> opcode);

    OpcodeFormat(RegisterFormat registerFormat, OperandType operandType) {
        this.registerFormat = registerFormat;
        this.operandType = operandType;
    }

    public RegisterFormat getRegisterFormat() {
        return this.registerFormat;
    }

    public OperandType getOperandType() {
        return this.operandType;
    }

    public SectionType<? extends IdItem> getSectionType() {
        return this.operandType.getSectionType();
    }

    public SectionType<? extends IdItem> getSectionType2() {
        return this.operandType.getSectionType2();
    }

    static class Format10x extends OpcodeFormat<Ins10x> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins10x newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format10x() {
            super(RegisterFormat.NONE, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins10x newInstance(Opcode<?> opcode) {
            return new Ins10x(opcode);
        }
    }

    static class Format11x extends OpcodeFormat<Ins11x> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins11x newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format11x() {
            super(RegisterFormat.READ8, OperandType.NONE);
        }

        Format11x(RegisterFormat registerFormat) {
            super(registerFormat, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins11x newInstance(Opcode<?> opcode) {
            return new Ins11x(opcode);
        }
    }

    static class Format12x extends OpcodeFormat<Ins12x> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins12x newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format12x() {
            super(RegisterFormat.WRITE4_READ4, OperandType.NONE);
        }

        Format12x(RegisterFormat registerFormat) {
            super(registerFormat, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins12x newInstance(Opcode<?> opcode) {
            return new Ins12x(opcode);
        }
    }

    static class Format20bc extends OpcodeFormat<Ins20bc> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins20bc newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format20bc() {
            super(RegisterFormat.NONE, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins20bc newInstance(Opcode<?> opcode) {
            return new Ins20bc(opcode);
        }
    }

    static class Format21c extends OpcodeFormat<Ins21c> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins21c newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format21c(OperandType operandType) {
            super(RegisterFormat.WRITE8, operandType);
        }

        Format21c(RegisterFormat registerFormat, OperandType operandType) {
            super(registerFormat, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins21c newInstance(Opcode<?> opcode) {
            return new Ins21c(opcode);
        }
    }

    static class FormatConstWideHigh16 extends OpcodeFormat<InsConstWideHigh16> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConstWideHigh16 newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConstWideHigh16() {
            super(RegisterFormat.WRITE8W, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConstWideHigh16 newInstance2(Opcode<?> opcode) {
            return new InsConstWideHigh16();
        }
    }

    static class FormatConstWide16 extends OpcodeFormat<InsConstWide16> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConstWide16 newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConstWide16() {
            super(RegisterFormat.WRITE8W, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConstWide16 newInstance2(Opcode<?> opcode) {
            return new InsConstWide16();
        }
    }

    static class FormatConst16 extends OpcodeFormat<InsConst16> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConst16 newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConst16() {
            super(RegisterFormat.WRITE8, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConst16 newInstance2(Opcode<?> opcode) {
            return new InsConst16();
        }
    }

    static class Format21t extends OpcodeFormat<Ins21t> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins21t newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format21t() {
            super(RegisterFormat.READ8, OperandType.LABEL);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins21t newInstance(Opcode<?> opcode) {
            return new Ins21t(opcode);
        }
    }

    static class Format22b extends OpcodeFormat<Ins22b> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins22b newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format22b() {
            super(RegisterFormat.WRITE8_READ8, OperandType.HEX);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins22b newInstance(Opcode<?> opcode) {
            return new Ins22b(opcode);
        }
    }

    static class Format22c extends OpcodeFormat<Ins22c> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins22c newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format22c(OperandType operandType) {
            super(RegisterFormat.WRITE4_READ4, operandType);
        }

        Format22c(RegisterFormat registerFormat, OperandType operandType) {
            super(registerFormat, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins22c newInstance(Opcode<?> opcode) {
            return new Ins22c(opcode);
        }
    }

    static class Format22cs extends OpcodeFormat<Ins22cs> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins22cs newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format22cs(RegisterFormat registerFormat, OperandType operandType) {
            super(registerFormat, operandType);
        }

        Format22cs(OperandType operandType) {
            super(RegisterFormat.READ4_READ4, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins22cs newInstance(Opcode<?> opcode) {
            return new Ins22cs(opcode);
        }
    }

    static class Format22s extends OpcodeFormat<Ins22s> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins22s newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format22s() {
            super(RegisterFormat.WRITE4_READ4, OperandType.HEX);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins22s newInstance(Opcode<?> opcode) {
            return new Ins22s(opcode);
        }
    }

    static class Format22t extends OpcodeFormat<Ins22t> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins22t newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format22t() {
            super(RegisterFormat.READ4_READ4, OperandType.LABEL);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins22t newInstance(Opcode<?> opcode) {
            return new Ins22t(opcode);
        }
    }

    static class Format22x extends OpcodeFormat<Ins22x> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins22x newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format22x() {
            super(RegisterFormat.WRITE8_READ16, OperandType.NONE);
        }

        Format22x(RegisterFormat registerFormat) {
            super(registerFormat, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins22x newInstance(Opcode<?> opcode) {
            return new Ins22x(opcode);
        }
    }

    static class Format23x extends OpcodeFormat<Ins23x> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins23x newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format23x() {
            super(RegisterFormat.WRITE8_READ8_READ8, OperandType.NONE);
        }

        Format23x(RegisterFormat registerFormat) {
            super(registerFormat, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins23x newInstance(Opcode<?> opcode) {
            return new Ins23x(opcode);
        }
    }

    static class Format23xAput extends Format23x {
        Format23xAput() {
            super(RegisterFormat.READ8_READ8_READ8);
        }

        Format23xAput(RegisterFormat registerFormat) {
            super(registerFormat);
        }
    }

    static class FormatConstWide32 extends OpcodeFormat<InsConstWide32> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConstWide32 newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConstWide32() {
            super(RegisterFormat.WRITE8W, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConstWide32 newInstance2(Opcode<?> opcode) {
            return new InsConstWide32();
        }
    }

    static class Format32x extends OpcodeFormat<Ins32x> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins32x newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format32x() {
            super(RegisterFormat.WRITE16_READ16, OperandType.NONE);
        }

        Format32x(RegisterFormat registerFormat) {
            super(registerFormat, OperandType.NONE);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins32x newInstance(Opcode<?> opcode) {
            return new Ins32x(opcode);
        }
    }

    static class Format35c extends OpcodeFormat<Ins35c> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins35c newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format35c(OperandType operandType) {
            super(RegisterFormat.OUT, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins35c newInstance(Opcode<?> opcode) {
            return new Ins35c(opcode);
        }
    }

    static class Format35mi extends OpcodeFormat<Ins35mi> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins35mi newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format35mi(OperandType operandType) {
            super(RegisterFormat.WRITE4_READ4, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins35mi newInstance(Opcode<?> opcode) {
            return new Ins35mi(opcode);
        }
    }

    static class Format35ms extends OpcodeFormat<Ins35ms> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins35ms newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format35ms(OperandType operandType) {
            super(RegisterFormat.OUT, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins35ms newInstance(Opcode<?> opcode) {
            return new Ins35ms(opcode);
        }
    }

    static class Format3rc extends OpcodeFormat<Ins3rc> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins3rc newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format3rc(OperandType operandType) {
            super(RegisterFormat.OUT_RANGE, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins3rc newInstance(Opcode<?> opcode) {
            return new Ins3rc(opcode);
        }
    }

    static class Format3rmi extends OpcodeFormat<Ins3rmi> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins3rmi newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format3rmi(OperandType operandType) {
            super(RegisterFormat.OUT, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins3rmi newInstance(Opcode<?> opcode) {
            return new Ins3rmi(opcode);
        }
    }

    static class Format3rms extends OpcodeFormat<Ins3rms> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins3rms newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format3rms(OperandType operandType) {
            super(RegisterFormat.OUT_RANGE, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins3rms newInstance(Opcode<?> opcode) {
            return new Ins3rms(opcode);
        }
    }

    static class Format45cc extends OpcodeFormat<Ins45cc> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins45cc newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format45cc(OperandType operandType) {
            super(RegisterFormat.OUT, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins45cc newInstance(Opcode<?> opcode) {
            return new Ins45cc(opcode);
        }
    }

    static class Format4rcc extends OpcodeFormat<Ins4rcc> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ Ins4rcc newInstance(Opcode opcode) {
            return newInstance((Opcode<?>) opcode);
        }

        Format4rcc(OperandType operandType) {
            super(RegisterFormat.OUT_RANGE, operandType);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public Ins4rcc newInstance(Opcode<?> opcode) {
            return new Ins4rcc(opcode);
        }
    }

    static class FormatArrayData extends OpcodeFormat<InsArrayData> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsArrayData newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatArrayData() {
            super(RegisterFormat.NONE, OperandType.DECIMAL);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsArrayData newInstance2(Opcode<?> opcode) {
            return new InsArrayData();
        }
    }

    static class FormatConst16High extends OpcodeFormat<InsConst16High> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConst16High newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConst16High() {
            super(RegisterFormat.WRITE8, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConst16High newInstance2(Opcode<?> opcode) {
            return new InsConst16High();
        }
    }

    static class FormatConst4 extends OpcodeFormat<InsConst4> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConst4 newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConst4() {
            super(RegisterFormat.WRITE4, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConst4 newInstance2(Opcode<?> opcode) {
            return new InsConst4();
        }
    }

    static class FormatConst extends OpcodeFormat<InsConst> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConst newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConst() {
            super(RegisterFormat.WRITE8, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConst newInstance2(Opcode<?> opcode) {
            return new InsConst();
        }
    }

    static class FormatConstString extends OpcodeFormat<InsConstString> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConstString newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConstString() {
            super(RegisterFormat.WRITE8, OperandType.STRING);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConstString newInstance2(Opcode<?> opcode) {
            return new InsConstString();
        }
    }

    static class FormatConstStringJumbo extends OpcodeFormat<InsConstStringJumbo> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConstStringJumbo newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConstStringJumbo() {
            super(RegisterFormat.WRITE8, OperandType.STRING);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConstStringJumbo newInstance2(Opcode<?> opcode) {
            return new InsConstStringJumbo();
        }
    }

    static class FormatConstWide extends OpcodeFormat<InsConstWide> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsConstWide newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatConstWide() {
            super(RegisterFormat.WRITE8W, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsConstWide newInstance2(Opcode<?> opcode) {
            return new InsConstWide();
        }
    }

    static class FormatFillArrayData extends OpcodeFormat<InsFillArrayData> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsFillArrayData newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatFillArrayData() {
            super(RegisterFormat.READ8, OperandType.LABEL);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsFillArrayData newInstance2(Opcode<?> opcode) {
            return new InsFillArrayData();
        }
    }

    static class FormatGoto extends OpcodeFormat<InsGoto> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsGoto newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatGoto() {
            super(RegisterFormat.NONE, OperandType.LABEL);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsGoto newInstance2(Opcode<?> opcode) {
            return new InsGoto(opcode);
        }
    }

    static class FormatNop extends OpcodeFormat<InsNop> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsNop newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatNop() {
            super(RegisterFormat.NONE, OperandType.NONE);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsNop newInstance2(Opcode<?> opcode) {
            return new InsNop();
        }
    }

    static class FormatPackedSwitch extends OpcodeFormat<InsPackedSwitch> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsPackedSwitch newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatPackedSwitch() {
            super(RegisterFormat.READ8, OperandType.LABEL);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsPackedSwitch newInstance2(Opcode<?> opcode) {
            return new InsPackedSwitch();
        }
    }

    static class FormatPackedSwitchData extends OpcodeFormat<InsPackedSwitchData> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsPackedSwitchData newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatPackedSwitchData() {
            super(RegisterFormat.NONE, OperandType.HEX);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsPackedSwitchData newInstance2(Opcode<?> opcode) {
            return new InsPackedSwitchData();
        }
    }

    static class FormatSparseSwitch extends OpcodeFormat<InsSparseSwitch> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsSparseSwitch newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatSparseSwitch() {
            super(RegisterFormat.READ8, OperandType.LABEL);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsSparseSwitch newInstance2(Opcode<?> opcode) {
            return new InsSparseSwitch();
        }
    }

    static class FormatSparseSwitchData extends OpcodeFormat<InsSparseSwitchData> {
        @Override // com.reandroid.dex.ins.OpcodeFormat
        public /* bridge */ /* synthetic */ InsSparseSwitchData newInstance(Opcode opcode) {
            return newInstance2((Opcode<?>) opcode);
        }

        FormatSparseSwitchData() {
            super(RegisterFormat.NONE, OperandType.NONE);
        }

        @Override // com.reandroid.dex.ins.OpcodeFormat
        /* renamed from: newInstance, reason: avoid collision after fix types in other method */
        public InsSparseSwitchData newInstance2(Opcode<?> opcode) {
            return new InsSparseSwitchData();
        }
    }
}
