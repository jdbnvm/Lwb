.class Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;
.super Lcom/reandroid/dex/ins/OpcodeFormat;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/OpcodeFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Format12x"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/OpcodeFormat<",
        "Lcom/reandroid/dex/ins/Ins12x;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 79
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE4_READ4:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;)V
    .locals 1

    .line 83
    sget-object v0, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method


# virtual methods
.method public newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins12x;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/ins/Ins12x;"
        }
    .end annotation

    .line 88
    new-instance p0, Lcom/reandroid/dex/ins/Ins12x;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins12x;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-object p0
.end method

.method public bridge synthetic newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat$Format12x;->newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins12x;

    move-result-object p0

    return-object p0
.end method
