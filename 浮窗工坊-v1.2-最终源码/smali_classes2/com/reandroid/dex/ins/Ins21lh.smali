.class public Lcom/reandroid/dex/ins/Ins21lh;
.super Lcom/reandroid/dex/ins/Size4Ins;
.source "Ins21lh.java"

# interfaces
.implements Lcom/reandroid/dex/ins/RegistersSet;


# instance fields
.field private mReplaced:Lcom/reandroid/dex/ins/InsConstWide;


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

    .line 25
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/Size4Ins;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private replaceIns(J)V
    .locals 2

    .line 86
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins21lh;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/InsConstWide;

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21lh;->getRegister()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/InsConstWide;->setRegister(I)V

    .line 88
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide;->setData(J)V

    .line 89
    iput-object v0, p0, Lcom/reandroid/dex/ins/Ins21lh;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    return-void
.end method


# virtual methods
.method appendHexData(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21lh;->getDataAsLong()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(J)V

    return-void
.end method

.method public getData()I
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins21lh;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsConstWide;->getData()I

    move-result p0

    return p0

    :cond_0
    const/4 v0, 0x2

    .line 50
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/Ins21lh;->getShortUnsigned(I)I

    move-result p0

    return p0
.end method

.method public getDataAsLong()J
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins21lh;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/InsConstWide;->getLong()J

    move-result-wide v0

    return-wide v0

    .line 66
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins21lh;->getData()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x30

    shl-long/2addr v0, p0

    return-wide v0
.end method

.method public getRegister(I)I
    .locals 0

    const/4 p1, 0x1

    .line 37
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins21lh;->getByteUnsigned(I)I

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

    const/high16 v0, -0x10000

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    int-to-long v0, p1

    .line 55
    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/ins/Ins21lh;->replaceIns(J)V

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 57
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/Ins21lh;->setShort(II)V

    return-void
.end method

.method public setData(J)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins21lh;->setLong(J)V

    return-void
.end method

.method public setLong(J)V
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins21lh;->mReplaced:Lcom/reandroid/dex/ins/InsConstWide;

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/ins/InsConstWide;->setData(J)V

    :cond_0
    const-wide v0, 0xffff00000000L

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 79
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins21lh;->replaceIns(J)V

    return-void

    :cond_1
    const/16 v0, 0x30

    ushr-long/2addr p1, v0

    long-to-int p1, p1

    .line 81
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins21lh;->setData(I)V

    return-void
.end method

.method public setRegister(II)V
    .locals 0

    const/4 p1, 0x1

    .line 41
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/Ins21lh;->setByte(II)V

    return-void
.end method

.method public setRegistersCount(I)V
    .locals 0

    return-void
.end method
