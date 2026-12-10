.class public Lcom/reandroid/dex/ins/Ins22cs;
.super Lcom/reandroid/dex/ins/Ins22;
.source "Ins22cs.java"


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

    .line 21
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins22;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins22cs;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x2

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22cs;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 39
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins22cs;->setShort(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    add-int/lit8 p1, p1, 0x2

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins22cs;->setNibble(II)V

    return-void
.end method
