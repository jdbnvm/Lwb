.class Lcom/reandroid/dex/ins/OpcodeFormat$Format4rcc;
.super Lcom/reandroid/dex/ins/OpcodeFormat;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/OpcodeFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Format4rcc"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/ins/OpcodeFormat<",
        "Lcom/reandroid/dex/ins/Ins4rcc;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/reandroid/dex/common/OperandType;)V
    .locals 1

    .line 371
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->OUT_RANGE:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat;-><init>(Lcom/reandroid/dex/common/RegisterFormat;Lcom/reandroid/dex/common/OperandType;)V

    return-void
.end method


# virtual methods
.method public newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins4rcc;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)",
            "Lcom/reandroid/dex/ins/Ins4rcc;"
        }
    .end annotation

    .line 376
    new-instance p0, Lcom/reandroid/dex/ins/Ins4rcc;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins4rcc;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-object p0
.end method

.method public bridge synthetic newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;
    .locals 0

    .line 369
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat$Format4rcc;->newInstance(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins4rcc;

    move-result-object p0

    return-object p0
.end method
