.class public Lcom/reandroid/dex/ins/InsConstWide16;
.super Lcom/reandroid/dex/ins/Ins21s;
.source "InsConstWide16.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ConstNumberLong;


# instance fields
.field private mReplaced:Lcom/reandroid/dex/ins/InsConstWide;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins21s;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private replaceIns(J)V
    .locals 2

    .line 86
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstWide16;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/InsConstWide;

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide16;->getRegister()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsConstWide;->setRegister(I)V

    .line 88
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide;->setData(J)V

    .line 89
    iput-object v0, p0, Lcom/reandroid/dex/ins/InsConstWide16;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    return-void
.end method


# virtual methods
.method public getData()I
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsConstWide16;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsConstWide;->getData()I

    move-result p0

    return p0

    .line 70
    :cond_0
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins21s;->getData()I

    move-result p0

    return p0
.end method

.method public getDataAsLong()J
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide16;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLong()J
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsConstWide16;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsConstWide;->getLong()J

    move-result-wide v0

    return-wide v0

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstWide16;->getData()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstWide16;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public set(J)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsConstWide16;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 30
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide;->set(J)V

    return-void

    :cond_0
    const-wide/16 v0, 0x7fff

    cmp-long v0, p1, v0

    if-gtz v0, :cond_1

    const-wide/16 v0, -0x8000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1

    long-to-int p1, p1

    .line 32
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsConstWide16;->setData(I)V

    return-void

    .line 34
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide16;->replaceIns(J)V

    return-void
.end method

.method public setData(I)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsConstWide16;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/InsConstWide;->set(I)V

    return-void

    :cond_0
    const/16 v0, 0x7fff

    if-gt p1, v0, :cond_1

    const/16 v0, -0x8000

    if-lt p1, v0, :cond_1

    .line 79
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins21s;->setData(I)V

    return-void

    :cond_1
    int-to-long v0, p1

    .line 81
    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/ins/InsConstWide16;->replaceIns(J)V

    return-void
.end method

.method public setData(J)V
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide16;->set(J)V

    return-void
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 61
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConstWide16;->setRegister(II)V

    return-void
.end method
