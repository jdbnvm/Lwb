.class public Lcom/reandroid/dex/ins/InsConstWide32;
.super Lcom/reandroid/dex/ins/Ins31i;
.source "InsConstWide32.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ConstNumberLong;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins31i;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method public getDataAsLong()J
    .locals 2

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide32;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong()J
    .locals 2

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide32;->getInteger()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstWide32;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public set(J)V
    .locals 0

    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide32;->setData(J)V

    return-void
.end method

.method public setData(J)V
    .locals 0

    long-to-int p1, p1

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsConstWide32;->setInteger(I)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConstWide32;->setRegister(II)V

    return-void
.end method
