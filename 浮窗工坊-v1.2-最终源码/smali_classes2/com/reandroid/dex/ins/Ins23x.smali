.class public Lcom/reandroid/dex/ins/Ins23x;
.super Lcom/reandroid/dex/ins/Size4Ins;
.source "Ins23x.java"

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

    .line 23
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size4Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0

    return-void
.end method

.method public getRegister(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins23x;->getByteUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method

.method public setRegister(II)V
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 39
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins23x;->setByte(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
