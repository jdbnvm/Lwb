.class public Lcom/reandroid/dex/ins/Ins32x;
.super Lcom/reandroid/dex/ins/Size6Ins;
.source "Ins32x.java"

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

    .line 24
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size6Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method appendOperand(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0

    return-void
.end method

.method public getData()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    shl-int/lit8 p1, p1, 0x1

    add-int/lit8 p1, p1, 0x2

    .line 36
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins32x;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getRegistersCount()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public setData(I)V
    .locals 0

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    shl-int/lit8 p1, p1, 0x1

    add-int/lit8 p1, p1, 0x2

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins32x;->setShort(II)V

    return-void
.end method

.method public final setRegistersCount(I)V
    .locals 0

    return-void
.end method
