.class public Lcom/reandroid/dex/ins/Ins22s;
.super Lcom/reandroid/dex/ins/Ins22;
.source "Ins22s.java"

# interfaces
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

    .line 22
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Ins22;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins22s;->getData()I

    move-result p0

    return p0
.end method

.method public getData()I
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins22s;->getShortSigned()I

    move-result p0

    return p0
.end method

.method public getRegister(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x2

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22s;->getNibble(I)I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 49
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins22s;->setData(I)V

    return-void
.end method

.method public setData(I)V
    .locals 1

    const/4 v0, 0x2

    .line 40
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins22s;->setShort(II)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    add-int/lit8 p1, p1, 0x2

    .line 31
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins22s;->setNibble(II)V

    return-void
.end method
