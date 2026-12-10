.class public Lcom/reandroid/arsc/item/ByteArray;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ByteArray.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method

.method public static equals([B[B)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_5

    .line 206
    array-length v2, p0

    if-eqz v2, :cond_5

    if-eqz p1, :cond_4

    .line 209
    array-length v2, p1

    if-eqz v2, :cond_4

    .line 212
    array-length v2, p0

    array-length v3, p1

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    move v2, v1

    .line 215
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 216
    aget-byte v3, p0, v2

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    return v1

    :cond_5
    if-eqz p1, :cond_6

    .line 207
    array-length p0, p1

    if-eqz p0, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public static equalsIgnoreTrailZero([B[B)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 226
    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/item/ByteArray;->trimTrailZeros([B)[B

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/arsc/item/ByteArray;->trimTrailZeros([B)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->equals([B[B)Z

    move-result p0

    return p0
.end method

.method public static trimTrailZeros([B)[B
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 188
    new-array p0, v0, [B

    return-object p0

    :cond_0
    move v1, v0

    move v2, v1

    .line 191
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_2

    .line 192
    aget-byte v3, p0, v1

    if-eqz v3, :cond_1

    add-int/lit8 v2, v1, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 196
    :cond_2
    new-array v1, v2, [B

    if-lez v2, :cond_3

    .line 198
    invoke-static {p0, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_3
    return-object v1
.end method


# virtual methods
.method public final add([B)V
    .locals 4

    if-eqz p1, :cond_0

    .line 32
    array-length v0, p1

    if-eqz v0, :cond_0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result v0

    .line 36
    array-length v1, p1

    add-int v2, v0, v1

    const/4 v3, 0x0

    .line 37
    invoke-virtual {p0, v2, v3}, Lcom/reandroid/arsc/item/ByteArray;->setBytesLength(IZ)V

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    .line 39
    invoke-static {p1, v3, p0, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-void
.end method

.method public final clear()V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void
.end method

.method public final ensureArraySize(I)V
    .locals 1

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result v0

    if-lt v0, p1, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void
.end method

.method public final fill(B)V
    .locals 2

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    .line 49
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 51
    aput-byte p1, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)B
    .locals 0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    aget-byte p0, p0, p1

    return p0
.end method

.method public getBit(II)Z
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/reandroid/arsc/item/ByteArray;->getBit([BII)Z

    move-result p0

    return p0
.end method

.method public final getByteArray(II)[B
    .locals 2

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    .line 138
    new-array v0, p2, [B

    if-ltz p2, :cond_0

    const/4 v1, 0x0

    .line 140
    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-object v0
.end method

.method public getByteUnsigned(I)I
    .locals 0

    .line 74
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public final getInteger(I)I
    .locals 2

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    add-int/lit8 v0, p1, 0x4

    .line 116
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 119
    :cond_0
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr v0, p0

    return v0
.end method

.method public final getShort(I)S
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    .line 102
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr v0, p0

    int-to-short p0, v0

    return p0
.end method

.method public final getShortUnsigned(I)I
    .locals 1

    const v0, 0xffff

    .line 98
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->getShort(I)S

    move-result p0

    and-int/2addr p0, v0

    return p0
.end method

.method public final put(IB)V
    .locals 0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    .line 81
    aput-byte p2, p0, p1

    return-void
.end method

.method public putBit(IIZ)V
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/reandroid/arsc/item/ByteArray;->putBit([BIIZ)V

    return-void
.end method

.method public final putByte(II)V
    .locals 0

    int-to-byte p2, p2

    .line 77
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/item/ByteArray;->put(IB)V

    return-void
.end method

.method public final putByteArray(I[B)V
    .locals 2

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    .line 126
    array-length v0, p0

    sub-int/2addr v0, p1

    if-gtz v0, :cond_0

    return-void

    .line 130
    :cond_0
    array-length v1, p2

    if-gt v1, v0, :cond_1

    move v0, v1

    :cond_1
    const/4 v1, 0x0

    .line 134
    invoke-static {p2, v1, p0, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final putInteger(II)V
    .locals 2

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    add-int/lit8 v0, p1, 0x4

    .line 106
    array-length v1, p0

    if-le v0, v1, :cond_0

    return-void

    :cond_0
    add-int/lit8 v0, p1, 0x3

    ushr-int/lit8 v1, p2, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 109
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 110
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 111
    aput-byte v1, p0, v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 112
    aput-byte p2, p0, p1

    return-void
.end method

.method public final putShort(II)V
    .locals 0

    int-to-short p2, p2

    .line 90
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/item/ByteArray;->putShort(IS)V

    return-void
.end method

.method public final putShort(IS)V
    .locals 2

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesInternal()[B

    move-result-object p0

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 94
    aput-byte v1, p0, v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 95
    aput-byte p2, p0, p1

    return-void
.end method

.method public final set([B)V
    .locals 0

    .line 42
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;->setBytesInternal([B)V

    return-void
.end method

.method public final setSize(I)V
    .locals 0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 65
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->setBytesLength(I)V

    return-void
.end method

.method public final size()I
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytesLength()I

    move-result p0

    return p0
.end method

.method public final toArray()[B
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public final toByteList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 146
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray$1;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/ByteArray$1;-><init>(Lcom/reandroid/arsc/item/ByteArray;)V

    return-object v0
.end method

.method public final toIntegerList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray$3;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/ByteArray$3;-><init>(Lcom/reandroid/arsc/item/ByteArray;)V

    return-object v0
.end method

.method public final toShortList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation

    .line 158
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray$2;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/item/ByteArray$2;-><init>(Lcom/reandroid/arsc/item/ByteArray;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
