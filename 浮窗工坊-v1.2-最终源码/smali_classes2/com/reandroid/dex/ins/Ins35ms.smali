.class public Lcom/reandroid/dex/ins/Ins35ms;
.super Lcom/reandroid/dex/ins/Size6Ins;
.source "Ins35ms.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;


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
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size6Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 51
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins35ms;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x8

    .line 36
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins35ms;->getNibble(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p1, 0x2

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins35ms;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 1

    const/4 v0, 0x3

    .line 26
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins35ms;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 55
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins35ms;->setShort(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x8

    .line 43
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins35ms;->setNibble(II)V

    return-void

    :cond_0
    const/4 p1, 0x2

    .line 45
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins35ms;->setNibble(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 1

    const/4 v0, 0x3

    .line 30
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins35ms;->setNibble(II)V

    return-void
.end method
