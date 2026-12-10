.class public Lcom/reandroid/arsc/item/AlignItem;
.super Lcom/reandroid/arsc/item/BlockItem;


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

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/item/AlignItem;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/item/AlignItem;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    iput p1, p0, Lcom/reandroid/arsc/item/AlignItem;->alignment:I

    iput-boolean p2, p0, Lcom/reandroid/arsc/item/AlignItem;->readable:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/item/AlignItem;-><init>(IZ)V

    return-void
.end method

.method public static align(II)I
    .locals 1

    const/4 v0, 0x1

    if-gt p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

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

    rem-long/2addr p1, v0

    long-to-int p1, p1

    sub-int p1, p0, p1

    rem-int/2addr p1, p0

    return p1
.end method


# virtual methods
.method public align(I)I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    invoke-static {v0, p1}, Lcom/reandroid/arsc/item/AlignItem;->align(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    return p1
.end method

.method public align(J)I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    invoke-static {v0, p1, p2}, Lcom/reandroid/arsc/item/AlignItem;->align(IJ)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    return p1
.end method

.method public align(Lcom/reandroid/arsc/base/Block;)I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->clear()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 p0, 0x0

    return p0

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

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/AlignItem;->align(I)I

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    if-eqz v0, :cond_0

    if-lt v1, v0, :cond_0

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

    invoke-virtual {p0, v0, v0}, Lcom/reandroid/arsc/item/AlignItem;->setBytesLength(IZ)V

    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setSize(I)V

    :cond_0
    return-void
.end method

.method public getAlignment()I
    .locals 0

    iget p0, p0, Lcom/reandroid/arsc/item/AlignItem;->alignment:I

    return p0
.end method

.method public getFill()B
    .locals 0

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

    iget-boolean v0, p0, Lcom/reandroid/arsc/item/AlignItem;->readable:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->alignSafe(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public setAlignment(I)V
    .locals 0

    iput p1, p0, Lcom/reandroid/arsc/item/AlignItem;->alignment:I

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/reandroid/arsc/item/AlignItem;->setBytesLength(IZ)V

    :cond_0
    return-void
.end method

.method public setFill(B)V
    .locals 2

    iput-byte p1, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getBytesInternal()[B

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aput-byte p1, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/AlignItem;->setBytesLength(IZ)V

    iget-byte p1, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/AlignItem;->setFill(B)V

    return-void
.end method

.method public size()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->countBytes()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->getAlignment()I

    move-result v0

    if-gtz v0, :cond_0

    const-string p0, "OFF"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/AlignItem;->size()I

    move-result v1

    iget-byte p0, p0, Lcom/reandroid/arsc/item/AlignItem;->fill:B

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v4, ", "

    if-eq v0, v3, :cond_1

    const-string v3, "alignment="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz p0, :cond_2

    const-string v0, "fill="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string p0, "align="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
