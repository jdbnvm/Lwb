.class Lcom/reandroid/dex/ins/OpcodeFormat$Format22b;
.super Lcom/reandroid/dex/ins/OpcodeFormat;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/OpcodeFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Format22b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/OpcodeFormat<",
        "Lcom/reandroid/dex/ins/Ins22b;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 164
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->WRITE8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method


# virtual methods
.method public newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins22b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/ins/Ins22b;"
        }
    .end annotation

    .line 169
    new-instance p0, Lcom/reandroid/dex/ins/Ins22b;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins22b;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-object p0
.end method

.method public bridge synthetic newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 162
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat$Format22b;->newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins22b;

    move-result-object p0

    return-object p0
.end method
