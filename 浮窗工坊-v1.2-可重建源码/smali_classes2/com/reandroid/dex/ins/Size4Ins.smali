.class public Lcom/reandroid/dex/ins/Size4Ins;
.super Lcom/reandroid/dex/ins/SizeXIns;
.source "Size4Ins.java"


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
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/SizeXIns;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/ins/Opcode;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;Z)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/ins/SizeXIns;-><init>(Lcom/reandroid/dex/ins/Opcode;Z)V

    return-void
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public getData()I
    .locals 1

    const/4 v0, 0x2

    .line 27
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Size4Ins;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 31
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Size4Ins;->setShort(II)V

    return-void
.end method
