.class public Lcom/reandroid/dex/ins/Ins51l;
.super Lcom/reandroid/dex/ins/Size10Ins;
.source "Ins51l.java"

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

    .line 22
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size10Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 2

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins51l;->getLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getDataAsLong()J
    .locals 2

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins51l;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong()J
    .locals 2

    .line 46
    invoke-super {p0}, Lcom/reandroid/dex/ins/Size10Ins;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 34
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins51l;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setData(I)V
    .locals 2

    int-to-long v0, p1

    .line 60
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/ins/Ins51l;->setLong(J)V

    return-void
.end method

.method public setData(J)V
    .locals 0

    .line 63
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins51l;->setLong(J)V

    return-void
.end method

.method public setLong(J)V
    .locals 0

    .line 50
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/ins/Size10Ins;->setLong(J)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins51l;->setByte(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
