.class Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;
.super Lcom/reandroid/dex/ins/OpcodeFormat;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/OpcodeFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Format23x"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/OpcodeFormat<",
        "Lcom/reandroid/dex/ins/Ins23x;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 242
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;)V
    .locals 1

    .line 246
    sget-object v0, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method


# virtual methods
.method public newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins23x;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/ins/Ins23x;"
        }
    .end annotation

    .line 251
    new-instance p0, Lcom/reandroid/dex/ins/Ins23x;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins23x;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-object p0
.end method

.method public bridge synthetic newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 240
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;->newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins23x;

    move-result-object p0

    return-object p0
.end method
