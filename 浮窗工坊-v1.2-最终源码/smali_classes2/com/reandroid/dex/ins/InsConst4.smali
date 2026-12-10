.class public Lcom/reandroid/dex/ins/InsConst4;
.super Lcom/reandroid/dex/ins/Size2Ins;
.source "InsConst4.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;
.implements Lcom/reandroid/dex/ins/ConstNumber;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_4:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Size2Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConst4;->getData()I

    move-result p0

    return p0
.end method

.method public getData()I
    .locals 1

    const/4 v0, 0x3

    .line 26
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConst4;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConst4;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x2

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsConst4;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getSignedData()I
    .locals 1

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConst4;->getData()I

    move-result p0

    const/16 v0, 0xf

    invoke-static {p0, v0}, Lcom/reandroid/dex/ins/InsConst4;->toSigned(II)I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 60
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsConst4;->setData(I)V

    return-void
.end method

.method public setData(I)V
    .locals 1

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x3

    .line 36
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConst4;->setNibble(II)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConst4;->setRegister(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x2

    .line 51
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConst4;->setNibble(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
