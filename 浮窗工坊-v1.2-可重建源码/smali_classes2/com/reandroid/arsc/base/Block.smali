.class public abstract Lcom/reandroid/arsc/base/Block;
.super Ljava/lang/Object;
.source "Block.java"


# instance fields
.field private mBlockLoad:Lcom/reandroid/arsc/io/BlockLoad;

.field private mIndex:I

.field private mNull:Z

.field private mParent:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lcom/reandroid/arsc/base/Block;->mIndex:I

    return-void
.end method

.method protected static addBytes([B[B)[B
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    .line 314
    array-length v2, p0

    if-eqz v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 315
    array-length v3, p1

    if-eqz v3, :cond_1

    move v0, v1

    :cond_1
    if-eqz v2, :cond_3

    if-eqz v0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    return-object p1

    :cond_3
    if-eqz v0, :cond_4

    return-object p0

    .line 325
    :cond_4
    array-length v0, p0

    array-length v2, p1

    add-int/2addr v0, v2

    .line 326
    new-array v0, v0, [B

    .line 327
    array-length v2, p0

    .line 328
    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 329
    array-length p0, p1

    invoke-static {p1, v1, v0, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public static areEqual(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    move-object p0, v0

    goto :goto_0

    .line 355
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    :goto_0
    if-eqz p1, :cond_2

    .line 356
    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v0

    .line 357
    :cond_2
    invoke-static {p0, v0}, Lcom/reandroid/arsc/base/Block;->areEqual([B[B)Z

    move-result p0

    return p0
.end method

.method public static areEqual([B[B)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p0, :cond_2

    .line 364
    array-length p0, p1

    if-nez p0, :cond_1

    return v0

    :cond_1
    return v1

    .line 366
    :cond_2
    array-length v2, p0

    .line 367
    array-length v3, p1

    if-eq v2, v3, :cond_3

    return v1

    :cond_3
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_5

    .line 371
    aget-byte v4, p0, v3

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_4

    return v1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method public static areEqual([Lcom/reandroid/arsc/base/Block;[Lcom/reandroid/arsc/base/Block;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p0, :cond_2

    .line 338
    array-length p0, p1

    if-nez p0, :cond_1

    return v0

    :cond_1
    return v1

    .line 340
    :cond_2
    array-length v2, p0

    .line 341
    array-length v3, p1

    if-eq v2, v3, :cond_3

    return v1

    :cond_3
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_5

    .line 345
    aget-object v4, p0, v3

    aget-object v5, p1, v3

    invoke-static {v4, v5}, Lcom/reandroid/arsc/base/Block;->areEqual(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z

    move-result v4

    if-nez v4, :cond_4

    return v1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method public static getBigEndianInteger([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x4

    .line 231
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 v0, p1, 0x3

    .line 234
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr v0, p0

    return v0
.end method

.method public static getBigEndianLong([BI)J
    .locals 6

    add-int/lit8 v0, p1, 0x8

    .line 249
    array-length v1, p0

    const-wide/16 v2, 0x0

    if-le v0, v1, :cond_0

    return-wide v2

    :cond_0
    :goto_0
    if-ge p1, v0, :cond_1

    const/16 v1, 0x8

    shl-long/2addr v2, v1

    .line 257
    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    int-to-long v4, v1

    or-long/2addr v2, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-wide v2
.end method

.method public static getBigEndianShort([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x2

    .line 221
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 224
    :cond_0
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr v0, p0

    return v0
.end method

.method public static getBit([BII)Z
    .locals 0

    .line 186
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shr-int/2addr p0, p2

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    return p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getBytes([BII)[B
    .locals 2

    .line 299
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 300
    new-array p0, v1, [B

    return-object p0

    .line 302
    :cond_0
    array-length v0, p0

    sub-int/2addr v0, p1

    if-gez v0, :cond_1

    move v0, v1

    :cond_1
    if-le p2, v0, :cond_2

    move p2, v0

    .line 309
    :cond_2
    new-array v0, p2, [B

    .line 310
    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public static getInteger([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x4

    .line 125
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 128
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

.method public static getLong([BI)J
    .locals 6

    add-int/lit8 v0, p1, 0x8

    .line 196
    array-length v1, p0

    const-wide/16 v2, 0x0

    if-le v0, v1, :cond_0

    return-wide v2

    :cond_0
    add-int/lit8 v0, p1, 0x7

    :goto_0
    if-lt v0, p1, :cond_1

    const/16 v1, 0x8

    shl-long/2addr v2, v1

    .line 203
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    int-to-long v4, v1

    or-long/2addr v2, v4

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-wide v2
.end method

.method public static getNibbleUnsigned([BI)I
    .locals 1

    .line 166
    div-int/lit8 v0, p1, 0x2

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    .line 167
    rem-int/lit8 p1, p1, 0x2

    shl-int/lit8 p1, p1, 0x2

    shr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method public static getShort([BI)S
    .locals 2

    add-int/lit8 v0, p1, 0x2

    .line 134
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 137
    :cond_0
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

.method public static getShortUnsigned([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x2

    .line 141
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 144
    :cond_0
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr v0, p0

    return v0
.end method

.method public static getUnsignedNumber([BII)J
    .locals 5

    add-int/2addr p2, p1

    .line 274
    array-length v0, p0

    const-wide/16 v1, 0x0

    if-le p2, v0, :cond_0

    return-wide v1

    :cond_0
    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-lt p2, p1, :cond_1

    const/16 v0, 0x8

    shl-long/2addr v1, v0

    .line 281
    aget-byte v0, p0, p2

    and-int/lit16 v0, v0, 0xff

    int-to-long v3, v0

    or-long/2addr v1, v3

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method public static hashCodeOf(Lcom/reandroid/arsc/base/Block;)I
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 397
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/base/Block;->hashCodeOf([B)I

    move-result p0

    return p0
.end method

.method public static hashCodeOf([B)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 403
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x1

    :goto_0
    if-ge v0, v1, :cond_2

    mul-int/lit8 v2, v2, 0x1f

    .line 409
    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static hashCodeOf([Lcom/reandroid/arsc/base/Block;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 381
    :cond_0
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/reandroid/arsc/base/Block;->hashCodeOf([Lcom/reandroid/arsc/base/Block;II)I

    move-result p0

    return p0
.end method

.method public static hashCodeOf([Lcom/reandroid/arsc/base/Block;II)I
    .locals 2

    if-eqz p0, :cond_1

    .line 384
    array-length v0, p0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_0

    mul-int/lit8 v0, v0, 0x1f

    .line 389
    aget-object v1, p0, p1

    invoke-static {v1}, Lcom/reandroid/arsc/base/Block;->hashCodeOf(Lcom/reandroid/arsc/base/Block;)I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static longHashCode([B)J
    .locals 6

    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 417
    :cond_0
    array-length v2, p0

    if-nez v2, :cond_1

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    const-wide/16 v4, 0x1f

    mul-long/2addr v0, v4

    .line 423
    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-wide v0
.end method

.method private notifyBlockLoad(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/reandroid/arsc/base/Block;->mBlockLoad:Lcom/reandroid/arsc/io/BlockLoad;

    if-eqz v0, :cond_0

    .line 57
    invoke-interface {v0, p1, p0}, Lcom/reandroid/arsc/io/BlockLoad;->onBlockLoaded(Lcom/reandroid/arsc/io/BlockReader;Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public static putBigEndianInteger([BII)V
    .locals 2

    add-int/lit8 v0, p1, 0x4

    .line 240
    array-length v1, p0

    if-le v0, v1, :cond_0

    return-void

    :cond_0
    ushr-int/lit8 v0, p2, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 243
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 244
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 245
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 246
    aput-byte p2, p0, p1

    return-void
.end method

.method public static putBigEndianLong([BIJ)V
    .locals 3

    add-int/lit8 v0, p1, 0x8

    .line 263
    array-length v1, p0

    if-gt v0, v1, :cond_0

    add-int/lit8 v0, p1, 0x7

    :goto_0
    if-lt v0, p1, :cond_0

    const-wide/16 v1, 0xff

    and-long/2addr v1, p2

    long-to-int v1, v1

    int-to-byte v1, v1

    .line 268
    aput-byte v1, p0, v0

    const/16 v1, 0x8

    ushr-long/2addr p2, v1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static putBigEndianShort([BII)V
    .locals 1

    ushr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 227
    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 228
    aput-byte p2, p0, p1

    return-void
.end method

.method public static putBit([BIIZ)V
    .locals 1

    const/4 v0, 0x1

    shl-int/2addr v0, p2

    if-eqz p3, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    not-int p3, v0

    and-int/lit16 p3, p3, 0xff

    .line 192
    aget-byte v0, p0, p1

    and-int/2addr v0, p3

    or-int/2addr v0, p2

    int-to-byte p2, v0

    .line 193
    aput-byte p2, p0, p1

    return-void
.end method

.method public static putInteger([BII)V
    .locals 2

    add-int/lit8 v0, p1, 0x4

    .line 148
    array-length v1, p0

    if-le v0, v1, :cond_0

    return-void

    :cond_0
    add-int/lit8 v0, p1, 0x3

    ushr-int/lit8 v1, p2, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 151
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 152
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 153
    aput-byte v1, p0, v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 154
    aput-byte p2, p0, p1

    return-void
.end method

.method public static putLong([BIJ)V
    .locals 3

    add-int/lit8 v0, p1, 0x8

    .line 209
    array-length v1, p0

    if-gt v0, v1, :cond_0

    :goto_0
    if-ge p1, v0, :cond_0

    const-wide/16 v1, 0xff

    and-long/2addr v1, p2

    long-to-int v1, v1

    int-to-byte v1, v1

    .line 215
    aput-byte v1, p0, p1

    const/16 v1, 0x8

    ushr-long/2addr p2, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static putNibbleUnsigned([BII)V
    .locals 3

    and-int/lit8 v0, p2, 0xf

    if-ne v0, p2, :cond_1

    .line 175
    div-int/lit8 v0, p1, 0x2

    .line 176
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    .line 177
    rem-int/lit8 p1, p1, 0x2

    shl-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_0

    const/16 v2, 0xf0

    goto :goto_0

    :cond_0
    const/16 v2, 0xf

    :goto_0
    shl-int/2addr p2, p1

    and-int/2addr v1, v2

    or-int/2addr p2, v1

    int-to-byte p1, p2

    .line 183
    aput-byte p1, p0, v0

    return-void

    .line 172
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Nibble value out of range "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 173
    invoke-static {p2, v0}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > 0xf"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static putNumber([BIIJ)V
    .locals 2

    add-int/2addr p2, p1

    .line 287
    array-length v0, p0

    if-gt p2, v0, :cond_0

    :goto_0
    if-ge p1, p2, :cond_0

    const-wide/16 v0, 0xff

    and-long/2addr v0, p3

    long-to-int v0, v0

    int-to-byte v0, v0

    .line 293
    aput-byte v0, p0, p1

    const/16 v0, 0x8

    ushr-long/2addr p3, v0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static putShort([BII)V
    .locals 2

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 161
    aput-byte v1, p0, v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 162
    aput-byte p2, p0, p1

    return-void
.end method

.method public static putShort([BIS)V
    .locals 2

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 157
    aput-byte v1, p0, v0

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 158
    aput-byte p2, p0, p1

    return-void
.end method


# virtual methods
.method public abstract countBytes()I
.end method

.method public final countUpTo(Lcom/reandroid/arsc/base/Block;)I
    .locals 1

    .line 34
    new-instance v0, Lcom/reandroid/arsc/base/BlockCounter;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/base/BlockCounter;-><init>(Lcom/reandroid/arsc/base/Block;)V

    .line 35
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    .line 36
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/BlockCounter;->getCountValue()I

    move-result p0

    return p0
.end method

.method public abstract getBytes()[B
.end method

.method public final getIndex()I
    .locals 0

    .line 76
    iget p0, p0, Lcom/reandroid/arsc/base/Block;->mIndex:I

    return p0
.end method

.method public final getParent()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/reandroid/arsc/base/Block;->mParent:Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method public final getParent(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 104
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    if-ne v0, p1, :cond_0

    return-object p0

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 109
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 115
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 118
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 120
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public isNull()Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/reandroid/arsc/base/Block;->mNull:Z

    return p0
.end method

.method public final locateBlock(I)Lcom/reandroid/arsc/base/BlockLocator$Result;
    .locals 1

    .line 39
    new-instance v0, Lcom/reandroid/arsc/base/BlockLocator;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/base/BlockLocator;-><init>(I)V

    .line 40
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    .line 41
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/BlockLocator;->getResult()Lcom/reandroid/arsc/base/BlockLocator$Result;

    move-result-object p0

    return-object p0
.end method

.method public notifyBlockLoad()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/base/Block;->notifyBlockLoad(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public abstract onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
.end method

.method public onIndexChanged(II)V
    .locals 0

    return-void
.end method

.method protected onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected abstract onWriteBytes(Ljava/io/OutputStream;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final readBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 46
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/base/Block;->notifyBlockLoad(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public final setBlockLoad(Lcom/reandroid/arsc/io/BlockLoad;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/reandroid/arsc/base/Block;->mBlockLoad:Lcom/reandroid/arsc/io/BlockLoad;

    return-void
.end method

.method public final setIndex(I)V
    .locals 2

    .line 79
    iget v0, p0, Lcom/reandroid/arsc/base/Block;->mIndex:I

    if-eq p1, v0, :cond_0

    .line 83
    iput p1, p0, Lcom/reandroid/arsc/base/Block;->mIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eq p1, v1, :cond_0

    .line 85
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/base/Block;->onIndexChanged(II)V

    :cond_0
    return-void
.end method

.method public setNull(Z)V
    .locals 0

    .line 73
    iput-boolean p1, p0, Lcom/reandroid/arsc/base/Block;->mNull:Z

    return-void
.end method

.method public final setParent(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    if-ne p1, p0, :cond_0

    return-void

    .line 95
    :cond_0
    iput-object p1, p0, Lcom/reandroid/arsc/base/Block;->mParent:Lcom/reandroid/arsc/base/Block;

    return-void
.end method

.method public final writeBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 66
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->onWriteBytes(Ljava/io/OutputStream;)I

    move-result p0

    return p0
.end method
