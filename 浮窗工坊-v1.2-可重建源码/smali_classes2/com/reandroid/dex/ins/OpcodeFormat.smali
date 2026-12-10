.class abstract Lcom/reandroid/dex/ins/OpcodeFormat;
.super Ljava/lang/Object;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatSparseSwitchData;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatSparseSwitch;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatPackedSwitchData;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatPackedSwitch;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatNop;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatGoto;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatFillArrayData;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstStringJumbo;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstString;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst4;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst16High;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatArrayData;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format4rcc;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format45cc;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format3rms;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format3rmi;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format3rc;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format35ms;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format35mi;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format35c;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format32x;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide32;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format23xAput;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format22x;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format22t;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format22s;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format22cs;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format22c;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format22b;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format21t;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConst16;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWide16;,
        Lcom/reandroid/dex/ins/OpcodeFormat$FormatConstWideHigh16;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format21c;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format20bc;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format11x;,
        Lcom/reandroid/dex/ins/OpcodeFormat$Format10x;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/ins/Ins;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final operandType:Lcom/reandroid/dex/common/OperandType;

.field private final registerFormat:Lcom/reandroid/dex/common/RegisterFormat;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/dex/ins/OpcodeFormat;->registerFormat:Lcom/reandroid/dex/common/RegisterFormat;

    .line 30
    iput-object p2, p0, Lcom/reandroid/dex/ins/OpcodeFormat;->operandType:Lcom/reandroid/dex/common/OperandType;

    return-void
.end method


# virtual methods
.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/reandroid/dex/ins/OpcodeFormat;->operandType:Lcom/reandroid/dex/common/OperandType;

    return-object p0
.end method

.method public getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/dex/ins/OpcodeFormat;->registerFormat:Lcom/reandroid/dex/common/RegisterFormat;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object p0, p0, Lcom/reandroid/dex/ins/OpcodeFormat;->operandType:Lcom/reandroid/dex/common/OperandType;

    invoke-virtual {p0}, Lcom/reandroid/dex/common/OperandType;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public getSectionType2()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object p0, p0, Lcom/reandroid/dex/ins/OpcodeFormat;->operandType:Lcom/reandroid/dex/common/OperandType;

    invoke-virtual {p0}, Lcom/reandroid/dex/common/OperandType;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public abstract newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)TT;"
        }
    .end annotation
.end method
