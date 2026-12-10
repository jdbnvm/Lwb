.class public Lcom/reandroid/dex/ins/Ins22b;
.super Lcom/reandroid/dex/ins/Ins22;
.source "Ins22b.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;
.implements Lcom/reandroid/arsc/item/IntegerReference;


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
.method public get()I
    .locals 0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins22b;->getSignedData()I

    move-result p0

    return p0
.end method

.method public getData()I
    .locals 1

    const/4 v0, 0x3

    .line 37
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins22b;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22b;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getSignedData()I
    .locals 1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins22b;->getData()I

    move-result p0

    const/16 v0, 0xff

    invoke-static {p0, v0}, Lcom/reandroid/dex/ins/Ins22b;->toSigned(II)I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 56
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22b;->setData(I)V

    return-void
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x3

    .line 47
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins22b;->setByte(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins22b;->setByte(II)V

    return-void
.end method
