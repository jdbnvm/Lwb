.class public Lcom/reandroid/dex/ins/Ins21ih;
.super Lcom/reandroid/dex/ins/Size4Ins;
.source "Ins21ih.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;


# instance fields
.field private mReplaced:Lcom/reandroid/dex/ins/InsConst;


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
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size4Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private replaceIns(I)V
    .locals 2

    .line 63
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins21ih;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/InsConst;

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21ih;->getRegister()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsConst;->setRegister(I)V

    .line 65
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsConst;->setData(I)V

    .line 66
    iput-object v0, p0, Lcom/reandroid/dex/ins/Ins21ih;->mReplaced:Lcom/reandroid/dex/ins/InsConst;

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins21ih;->mReplaced:Lcom/reandroid/dex/ins/InsConst;

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsConst;->getData()I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x2

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins21ih;->getShortUnsigned(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 34
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins21ih;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setData(I)V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins21ih;->mReplaced:Lcom/reandroid/dex/ins/InsConst;

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsConst;->setData(I)V

    return-void

    :cond_0
    const v0, 0xffff

    and-int/2addr v0, p1

    if-eqz v0, :cond_1

    .line 57
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins21ih;->replaceIns(I)V

    return-void

    :cond_1
    ushr-int/lit8 p1, p1, 0x10

    const/4 v0, 0x2

    .line 59
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins21ih;->setShort(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins21ih;->setByte(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
