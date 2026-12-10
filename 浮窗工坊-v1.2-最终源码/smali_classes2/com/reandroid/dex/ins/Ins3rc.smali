.class public Lcom/reandroid/dex/ins/Ins3rc;
.super Lcom/reandroid/dex/ins/Size6Ins;
.source "Ins3rc.java"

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

    .line 20
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size6Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 25
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins3rc;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 1

    const/4 v0, 0x4

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins3rc;->getShortUnsigned(I)I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public getRegistersCount()I
    .locals 1

    const/4 v0, 0x1

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins3rc;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 28
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins3rc;->setShort(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    add-int/2addr p2, p1

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins3rc;->getRegister()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins3rc;->setByte(II)V

    return-void

    :cond_0
    const/4 p1, 0x4

    .line 50
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins3rc;->setShort(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 1

    const/4 v0, 0x1

    .line 37
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins3rc;->setByte(II)V

    return-void
.end method
