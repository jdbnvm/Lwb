.class public Lcom/reandroid/dex/ins/Ins31i;
.super Lcom/reandroid/dex/ins/Size6Ins;
.source "Ins31i.java"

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
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins31i;->getInteger()I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins31i;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setData(I)V
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins31i;->setInteger(I)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 36
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins31i;->setByte(II)V

    return-void
.end method

.method public final setRegistersCount(I)V
    .locals 0

    return-void
.end method
