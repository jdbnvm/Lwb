.class Lcom/reandroid/dex/ins/OpcodeFormat$FormatGoto;
.super Lcom/reandroid/dex/ins/OpcodeFormat;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/OpcodeFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FormatGoto"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/OpcodeFormat<",
        "Lcom/reandroid/dex/ins/InsGoto;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 470
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->NONE:Lcom/reandroid/dex/common/RegisterFormat;

    sget-object v1, Lcom/reandroid/dex/common/OperandType;->LABEL:Lcom/reandroid/dex/common/OperandType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 468
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat$FormatGoto;->newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/InsGoto;

    move-result-object p0

    return-object p0
.end method

.method public newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/InsGoto;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/ins/InsGoto;"
        }
    .end annotation

    .line 474
    new-instance p0, Lcom/reandroid/dex/ins/InsGoto;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/InsGoto;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-object p0
.end method
