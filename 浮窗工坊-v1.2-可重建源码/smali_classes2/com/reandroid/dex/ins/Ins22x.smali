.class public Lcom/reandroid/dex/ins/Ins22x;
.super Lcom/reandroid/dex/ins/Ins22;
.source "Ins22x.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins22;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0

    return-void
.end method

.method public getRegister(I)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22x;->getByteUnsigned(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x2

    .line 31
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22x;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public setRegister(II)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 36
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins22x;->setByte(II)V

    return-void

    :cond_0
    const/4 p1, 0x2

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins22x;->setShort(II)V

    return-void
.end method
