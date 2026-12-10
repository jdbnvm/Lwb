.class public Lcom/reandroid/arsc/item/AlignItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "AlignItem.java"


# static fields
.field private static final ALIGNMENT:I = 0x4


# instance fields
.field private alignment:I

.field private fill:B

.field private final readable:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 42
    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/item/AlignItem;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/item/AlignItem;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 32
    iput p1, p0, Lcom/reandroid/arsc/item/AlignItem;->alignment:I

    .line 33
    iput-boolean p2, p0, Lcom/reandroid/arsc/item/AlignItem;->readable:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x4

    .line 39
    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/item/AlignItem;-><init>(IZ)V

    return-void
.end method

.method public static align(II)I
    .locals 1

    const/4 v0, 0x1

    if-gt p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 151
    :cond_0
    rem-int/2addr p1, p0

    sub-int p1, p0, p1

    rem-int/2addr p1, p0

    return p1
.end method

.method public static align(IJ)I
    .locals 2

    const/4 v0, 0x1

    if-gt p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    int-to-long v0, p0

    .line 145
    rem-long/2addr p1, v0

    long-to-int p1, p1

    sub-int p1, p0, p1

    rem-int/2addr p1, p0

    return p1
.end method


# virtual methods
.method public align(I)I
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    invoke-static {v0, p1}, Lcom/reandroid/arsc/item/AlignItem;->align(II)I

    move-result p1

    .line 59
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    return p1
.end method

.method public align(J)I
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    invoke-static {v0, p1, p2}, Lcom/reandroid/arsc/item/AlignItem;->align(IJ)I

    move-result p1

    .line 54
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    return p1
.end method

.method public align(Lcom/reandroid/arsc/base/Block;)I
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->clear()V

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 50
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    move-result p0

    return p0
.end method

.method public alignSafe(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v0

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    if-eqz v0, :cond_0

    if-lt v1, v0, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getBytesInternal()[B

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([BII)I

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-virtual {p0, v0, v0}, Lcom/reandroid/arsc/item/AlignItem;->setBytesLength(IZ)V

    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 78
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    :cond_0
    return-void
.end method

.method public getAlignment()I
    .locals 0

    .line 86
    iget p0, p0, Lcom/reandroid/arsc/item/AlignItem;->alignment:I

    return p0
.end method

.method public getFill()B
    .locals 0

    .line 96
    iget-byte p0, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    return p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-boolean v0, p0, Lcom/reandroid/arsc/item/AlignItem;->readable:Z

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->alignSafe(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void

    .line 112
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public setAlignment(I)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/reandroid/arsc/item/AlignItem;->alignment:I

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    .line 91
    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/item/AlignItem;->setBytesLength(IZ)V

    :cond_0
    return-void
.end method

.method public setFill(B)V
    .locals 2

    .line 99
    iput-byte p1, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getBytesInternal()[B

    move-result-object p0

    .line 101
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 103
    aput-byte p1, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/AlignItem;->setBytesLength(IZ)V

    .line 83
    iget-byte p1, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setFill(B)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->countBytes()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    if-gtz v0, :cond_0

    .line 120
    const-string p0, "OFF"

    return-object p0

    .line 122
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v1

    .line 123
    iget-byte p0, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    .line 124
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    .line 125
    const-string v4, ", "

    if-eq v0, v3, :cond_1

    .line 126
    const-string v3, "alignment="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz p0, :cond_2

    .line 131
    const-string v0, "fill="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    :cond_2
    const-string p0, "align="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
