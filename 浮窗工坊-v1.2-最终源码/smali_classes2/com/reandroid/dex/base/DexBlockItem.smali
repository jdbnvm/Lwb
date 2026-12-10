.class public abstract Lcom/reandroid/dex/base/DexBlockItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "DexBlockItem.java"

# interfaces
.implements Lcom/reandroid/dex/common/SectionTool;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method

.method protected static getSignedNumber([BII)J
    .locals 6

    add-int v0, p1, p2

    .line 108
    array-length v1, p0

    const-wide/16 v2, 0x0

    if-le v0, v1, :cond_0

    return-wide v2

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 113
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    :goto_0
    if-lt v0, p1, :cond_1

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    .line 116
    aget-byte v4, p0, v0

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    or-long/2addr v2, v4

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x7f

    if-le v1, p0, :cond_2

    shl-int/lit8 p2, p2, 0x3

    rsub-int/lit8 p0, p2, 0x40

    const-wide/16 p1, -0x1

    ushr-long/2addr p1, p0

    sub-long/2addr v2, p1

    const-wide/16 p0, 0x1

    sub-long/2addr v2, p0

    :cond_2
    return-wide v2
.end method

.method public static readSleb128(Lcom/reandroid/dex/io/ByteReader;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x80

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    const/16 v4, 0x7f

    if-le v0, v4, :cond_0

    if-ge v1, v3, :cond_0

    .line 75
    invoke-interface {p0}, Lcom/reandroid/dex/io/ByteReader;->read()I

    move-result v0

    and-int/lit8 v3, v0, 0x7f

    mul-int/lit8 v4, v1, 0x7

    shl-int/2addr v3, v4

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-ne v1, v3, :cond_1

    if-le v0, v4, :cond_1

    .line 80
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid sleb128 integer"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    mul-int/lit8 v1, v1, 0x7

    rsub-int/lit8 p0, v1, 0x20

    shl-int/2addr v2, p0

    shr-int/2addr v2, p0

    return v2
.end method

.method public static readUleb128(Lcom/reandroid/dex/io/ByteReader;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 48
    invoke-static {p0, v0}, Lcom/reandroid/dex/base/DexBlockItem;->readUleb128(Lcom/reandroid/dex/io/ByteReader;I)I

    move-result p0

    return p0
.end method

.method public static readUleb128(Lcom/reandroid/dex/io/ByteReader;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/16 v1, 0x80

    move v2, v1

    move v1, v0

    :goto_0
    const/16 v3, 0x7f

    if-le v2, v3, :cond_0

    if-ge v0, p1, :cond_0

    .line 58
    invoke-interface {p0}, Lcom/reandroid/dex/io/ByteReader;->read()I

    move-result v2

    and-int/lit8 v3, v2, 0x7f

    mul-int/lit8 v4, v0, 0x7

    shl-int/2addr v3, v4

    or-int/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-gt v2, v3, :cond_2

    if-le v0, p1, :cond_1

    and-int/lit8 v2, v2, 0xf

    const/4 p0, 0x7

    if-le v2, p0, :cond_1

    .line 65
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encountered valid uleb128 that is out of range, size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return v1

    .line 63
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid uleb128 integer, size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static readUleb128(Ljava/io/InputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-static {p0}, Lcom/reandroid/dex/io/StreamUtil;->createByteReader(Ljava/io/InputStream;)Lcom/reandroid/dex/io/ByteReader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/base/DexBlockItem;->readUleb128(Lcom/reandroid/dex/io/ByteReader;)I

    move-result p0

    return p0
.end method

.method public static readUleb128([BI)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-static {p0, p1}, Lcom/reandroid/dex/io/StreamUtil;->createByteReader([BI)Lcom/reandroid/dex/io/ByteReader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/base/DexBlockItem;->readUleb128(Lcom/reandroid/dex/io/ByteReader;)I

    move-result p0

    return p0
.end method

.method public static readUleb128Large(Lcom/reandroid/dex/io/ByteReader;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    .line 51
    invoke-static {p0, v0}, Lcom/reandroid/dex/base/DexBlockItem;->readUleb128(Lcom/reandroid/dex/io/ByteReader;I)I

    move-result p0

    return p0
.end method

.method public static writeSleb128([BII)I
    .locals 3

    const/4 v0, 0x0

    if-ltz p2, :cond_1

    :goto_0
    const/16 v1, 0x3f

    if-le p2, v1, :cond_0

    add-int v1, p1, v0

    and-int/lit8 v2, p2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    .line 90
    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    ushr-int/lit8 p2, p2, 0x7

    goto :goto_0

    :cond_0
    add-int/2addr p1, v0

    and-int/lit8 p2, p2, 0x7f

    int-to-byte p2, p2

    .line 94
    aput-byte p2, p0, p1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    return v0

    :cond_1
    :goto_2
    const/16 v1, -0x40

    if-ge p2, v1, :cond_2

    add-int v1, p1, v0

    and-int/lit8 v2, p2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    .line 98
    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    shr-int/lit8 p2, p2, 0x7

    goto :goto_2

    :cond_2
    add-int/2addr p1, v0

    and-int/lit8 p2, p2, 0x7f

    int-to-byte p2, p2

    .line 102
    aput-byte p2, p0, p1

    goto :goto_1
.end method

.method public static writeUleb128([BII)I
    .locals 5

    const/4 v0, 0x0

    :goto_0
    int-to-long v1, p2

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    const-wide/16 v3, 0x7f

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    add-int v1, p1, v0

    and-int/lit8 v2, p2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    .line 34
    aput-byte v2, p0, v1

    ushr-int/lit8 p2, p2, 0x7

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr p1, v0

    int-to-byte p2, p2

    .line 38
    aput-byte p2, p0, p1

    add-int/lit8 v0, v0, 0x1

    return v0
.end method
