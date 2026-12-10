.class public Lcom/reandroid/dex/dexopt/BitItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "BitItem.java"


# instance fields
.field private bitsLength:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 27
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/BitItem;->bitsToBytes(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    .line 28
    iput p1, p0, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength:I

    return-void
.end method

.method public static bitIndex(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x7

    return p0
.end method

.method public static bitsToBytes(I)I
    .locals 0

    add-int/lit8 p0, p0, 0x7

    and-int/lit8 p0, p0, -0x8

    .line 105
    div-int/lit8 p0, p0, 0x8

    return p0
.end method

.method public static byteIndex(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x3

    return p0
.end method

.method public static wordIndex(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x6

    return p0
.end method


# virtual methods
.method public append(ILcom/reandroid/dex/dexopt/BitItem;)I
    .locals 3

    .line 44
    invoke-virtual {p2}, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    add-int/2addr p1, v1

    .line 47
    invoke-virtual {p2, v1}, Lcom/reandroid/dex/dexopt/BitItem;->get(I)Z

    move-result v2

    invoke-virtual {p0, p1, v2}, Lcom/reandroid/dex/dexopt/BitItem;->set(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return p1
.end method

.method public bitsLength()I
    .locals 0

    .line 82
    iget p0, p0, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength:I

    return p0
.end method

.method public bitsLength(I)V
    .locals 2

    .line 85
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/BitItem;->bitsToBytes(I)I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/BitItem;->setBytesLength(IZ)V

    .line 86
    iput p1, p0, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength:I

    return-void
.end method

.method public ensureBitsLength(I)V
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 78
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength(I)V

    :cond_0
    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 67
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/BitItem;->setSize(I)V

    :cond_0
    return-void
.end method

.method public get(I)Z
    .locals 1

    .line 32
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/BitItem;->byteIndex(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/BitItem;->readByte(I)I

    move-result p0

    .line 33
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/BitItem;->bitIndex(I)I

    move-result p1

    shr-int/2addr p0, p1

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    return p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getValueUnsigned()J
    .locals 7

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->getBytesInternal()[B

    move-result-object v0

    .line 53
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    .line 54
    invoke-static {v0, v2, v1}, Lcom/reandroid/arsc/base/Block;->getUnsignedNumber([BII)J

    move-result-wide v3

    .line 55
    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/BitItem;->bitIndex(I)I

    move-result p0

    invoke-static {v0, v2, p0}, Lcom/reandroid/utils/NumbersUtil;->getUInt(III)I

    move-result p0

    int-to-long v5, p0

    shl-int/lit8 v1, v1, 0x3

    shl-long/2addr v5, v1

    or-long/2addr v5, v3

    return-wide v5
.end method

.method public readByte(I)I
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->getBytesInternal()[B

    move-result-object p0

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public set(IZ)V
    .locals 3

    .line 37
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/BitItem;->byteIndex(I)I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 38
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/BitItem;->ensureSize(I)V

    .line 39
    invoke-static {p1}, Lcom/reandroid/dex/dexopt/BitItem;->bitIndex(I)I

    move-result p1

    .line 40
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/BitItem;->readByte(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v1, p2, p1, v2}, Lcom/reandroid/utils/NumbersUtil;->setUInt(IIII)I

    move-result p1

    .line 41
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dexopt/BitItem;->writeByte(II)V

    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/dexopt/BitItem;->setBytesLength(IZ)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->countBytes()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bits="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/reandroid/dex/dexopt/BitItem;->bitsLength:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeByte(II)V
    .locals 0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BitItem;->getBytesInternal()[B

    move-result-object p0

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method
