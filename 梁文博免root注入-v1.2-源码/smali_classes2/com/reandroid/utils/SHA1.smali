.class public Lcom/reandroid/utils/SHA1;
.super Lcom/reandroid/utils/ByteDigest;


# static fields
.field private static final round1_kt:I = 0x5a827999

.field private static final round2_kt:I = 0x6ed9eba1

.field private static final round3_kt:I = -0x70e44324

.field private static final round4_kt:I = -0x359d3e2a


# instance fields
.field private final WORD:[I

.field private final buffer:[B

.field private bufferOffset:I

.field private bytesProcessed:J

.field private final padding:[B

.field private final state:[I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/reandroid/utils/ByteDigest;-><init>()V

    const/16 v0, 0x88

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/reandroid/utils/SHA1;->padding:[B

    const/16 v1, 0x40

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    const/16 v1, 0x50

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/reandroid/utils/SHA1;->WORD:[I

    const/4 v1, 0x5

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/reandroid/utils/SHA1;->state:[I

    const/4 v1, 0x0

    const/16 v2, -0x80

    aput-byte v2, v0, v1

    invoke-direct {p0}, Lcom/reandroid/utils/SHA1;->resetState()V

    return-void
.end method

.method private compressBytes([BI)V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->WORD:[I

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    shl-int/lit8 v2, v1, 0x2

    add-int/2addr v2, p2

    invoke-static {p1, v2}, Lcom/reandroid/utils/SHA1;->getBigEndianInteger([BI)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/utils/SHA1;->compressWord([I)V

    return-void
.end method

.method private compressMultiBlock([BII)I
    .locals 0

    :goto_0
    if-gt p2, p3, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/SHA1;->compressBytes([BI)V

    add-int/lit8 p2, p2, 0x40

    goto :goto_0

    :cond_0
    return p2
.end method

.method private compressWord([I)V
    .locals 16

    const/16 v0, 0x10

    :goto_0
    const/16 v1, 0x4f

    if-gt v0, v1, :cond_0

    add-int/lit8 v1, v0, -0x3

    aget v1, p1, v1

    add-int/lit8 v2, v0, -0x8

    aget v2, p1, v2

    xor-int/2addr v1, v2

    add-int/lit8 v2, v0, -0xe

    aget v2, p1, v2

    xor-int/2addr v1, v2

    add-int/lit8 v2, v0, -0x10

    aget v2, p1, v2

    xor-int/2addr v1, v2

    shl-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v1, v1, 0x1f

    or-int/2addr v2, v1

    aput v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/reandroid/utils/SHA1;->state:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    const/4 v5, 0x2

    aget v6, v0, v5

    const/4 v7, 0x3

    aget v8, v0, v7

    const/4 v9, 0x4

    aget v10, v0, v9

    move v11, v1

    :goto_1
    const/16 v12, 0x14

    if-ge v11, v12, :cond_1

    shl-int/lit8 v12, v2, 0x5

    ushr-int/lit8 v13, v2, 0x1b

    or-int/2addr v12, v13

    and-int v13, v4, v6

    not-int v14, v4

    and-int/2addr v14, v8

    or-int/2addr v13, v14

    add-int/2addr v12, v13

    add-int/2addr v12, v10

    aget v10, p1, v11

    add-int/2addr v12, v10

    const v10, 0x5a827999

    add-int/2addr v10, v12

    shl-int/lit8 v12, v4, 0x1e

    ushr-int/lit8 v4, v4, 0x2

    or-int/2addr v4, v12

    add-int/lit8 v11, v11, 0x1

    move v15, v4

    move v4, v2

    move v2, v10

    move v10, v8

    move v8, v6

    move v6, v15

    goto :goto_1

    :cond_1
    :goto_2
    const/16 v11, 0x28

    if-ge v12, v11, :cond_2

    shl-int/lit8 v11, v2, 0x5

    ushr-int/lit8 v13, v2, 0x1b

    or-int/2addr v11, v13

    xor-int v13, v4, v6

    xor-int/2addr v13, v8

    add-int/2addr v11, v13

    add-int/2addr v11, v10

    aget v10, p1, v12

    add-int/2addr v11, v10

    const v10, 0x6ed9eba1

    add-int/2addr v10, v11

    shl-int/lit8 v11, v4, 0x1e

    ushr-int/lit8 v4, v4, 0x2

    or-int/2addr v4, v11

    add-int/lit8 v12, v12, 0x1

    move v15, v4

    move v4, v2

    move v2, v10

    move v10, v8

    move v8, v6

    move v6, v15

    goto :goto_2

    :cond_2
    :goto_3
    const/16 v12, 0x3c

    if-ge v11, v12, :cond_3

    shl-int/lit8 v12, v2, 0x5

    ushr-int/lit8 v13, v2, 0x1b

    or-int/2addr v12, v13

    or-int v13, v6, v8

    and-int/2addr v13, v4

    and-int v14, v6, v8

    or-int/2addr v13, v14

    add-int/2addr v12, v13

    add-int/2addr v12, v10

    aget v10, p1, v11

    add-int/2addr v12, v10

    const v10, -0x70e44324

    add-int/2addr v10, v12

    shl-int/lit8 v12, v4, 0x1e

    ushr-int/lit8 v4, v4, 0x2

    or-int/2addr v4, v12

    add-int/lit8 v11, v11, 0x1

    move v15, v4

    move v4, v2

    move v2, v10

    move v10, v8

    move v8, v6

    move v6, v15

    goto :goto_3

    :cond_3
    :goto_4
    const/16 v11, 0x50

    if-ge v12, v11, :cond_4

    shl-int/lit8 v11, v2, 0x5

    ushr-int/lit8 v13, v2, 0x1b

    or-int/2addr v11, v13

    xor-int v13, v4, v6

    xor-int/2addr v13, v8

    add-int/2addr v11, v13

    add-int/2addr v11, v10

    aget v10, p1, v12

    add-int/2addr v11, v10

    const v10, -0x359d3e2a    # -3715189.5f

    add-int/2addr v10, v11

    shl-int/lit8 v11, v4, 0x1e

    ushr-int/lit8 v4, v4, 0x2

    or-int/2addr v4, v11

    add-int/lit8 v12, v12, 0x1

    move v15, v4

    move v4, v2

    move v2, v10

    move v10, v8

    move v8, v6

    move v6, v15

    goto :goto_4

    :cond_4
    aget v11, v0, v1

    add-int/2addr v11, v2

    aput v11, v0, v1

    aget v1, v0, v3

    add-int/2addr v1, v4

    aput v1, v0, v3

    aget v1, v0, v5

    add-int/2addr v1, v6

    aput v1, v0, v5

    aget v1, v0, v7

    add-int/2addr v1, v8

    aput v1, v0, v7

    aget v1, v0, v9

    add-int/2addr v1, v10

    aput v1, v0, v9

    return-void
.end method

.method private digestBytes([BI)V
    .locals 8

    iget-wide v0, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    const/4 v2, 0x3

    shl-long v2, v0, v2

    long-to-int v0, v0

    and-int/lit8 v0, v0, 0x3f

    const/16 v1, 0x38

    if-ge v0, v1, :cond_0

    rsub-int/lit8 v0, v0, 0x38

    goto :goto_0

    :cond_0
    rsub-int/lit8 v0, v0, 0x78

    :goto_0
    iget-object v4, p0, Lcom/reandroid/utils/SHA1;->padding:[B

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5, v0}, Lcom/reandroid/utils/SHA1;->update([BII)V

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    const/16 v4, 0x20

    ushr-long v6, v2, v4

    long-to-int v4, v6

    invoke-static {v0, v1, v4}, Lcom/reandroid/utils/SHA1;->putBigEndianInteger([BII)V

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    const/16 v1, 0x3c

    long-to-int v2, v2

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/SHA1;->putBigEndianInteger([BII)V

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    invoke-direct {p0, v0, v5}, Lcom/reandroid/utils/SHA1;->compressBytes([BI)V

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->state:[I

    invoke-direct {p0, v0, p1, p2}, Lcom/reandroid/utils/SHA1;->writeBigInt([I[BI)V

    return-void
.end method

.method private resetState()V
    .locals 2

    iget-object p0, p0, Lcom/reandroid/utils/SHA1;->state:[I

    const/4 v0, 0x0

    const v1, 0x67452301

    aput v1, p0, v0

    const/4 v0, 0x1

    const v1, -0x10325477

    aput v1, p0, v0

    const/4 v0, 0x2

    const v1, -0x67452302

    aput v1, p0, v0

    const/4 v0, 0x3

    const v1, 0x10325476

    aput v1, p0, v0

    const/4 v0, 0x4

    const v1, -0x3c2d1e10

    aput v1, p0, v0

    return-void
.end method

.method private writeBigInt([I[BI)V
    .locals 2

    add-int/lit8 p0, p3, 0x14

    const/4 v0, 0x0

    :goto_0
    if-ge p3, p0, :cond_0

    aget v1, p1, v0

    invoke-static {p2, p3, v1}, Lcom/reandroid/utils/SHA1;->putBigEndianInteger([BII)V

    add-int/lit8 p3, p3, 0x4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public digest([BI)V
    .locals 4

    iget-wide v0, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/SHA1;->reset()V

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/SHA1;->digestBytes([BI)V

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    return-void
.end method

.method public getDigestLength()I
    .locals 0

    const/16 p0, 0x14

    return p0
.end method

.method public reset()V
    .locals 4

    iget-wide v0, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/utils/SHA1;->resetState()V

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->WORD:[I

    invoke-static {v0}, Lcom/reandroid/utils/SHA1;->fillZero([I)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    iput-wide v2, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    iget-object p0, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    invoke-static {p0}, Lcom/reandroid/utils/SHA1;->fillZero([B)V

    :cond_0
    return-void
.end method

.method public update([BII)V
    .locals 5

    iget-wide v0, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/SHA1;->reset()V

    :cond_0
    iget-wide v0, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/utils/SHA1;->bytesProcessed:J

    iget v0, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    const/4 v1, 0x0

    const/16 v2, 0x40

    if-eqz v0, :cond_1

    rsub-int/lit8 v0, v0, 0x40

    invoke-static {p3, v0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v0

    iget-object v3, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    iget v4, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    invoke-static {p1, p2, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    if-lt v3, v2, :cond_1

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    invoke-direct {p0, v0, v1}, Lcom/reandroid/utils/SHA1;->compressBytes([BI)V

    iput v1, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    :cond_1
    if-lt p3, v2, :cond_2

    add-int/2addr p3, p2

    add-int/lit8 v0, p3, -0x40

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/SHA1;->compressMultiBlock([BII)I

    move-result p2

    sub-int/2addr p3, p2

    :cond_2
    if-lez p3, :cond_3

    iget-object v0, p0, Lcom/reandroid/utils/SHA1;->buffer:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lcom/reandroid/utils/SHA1;->bufferOffset:I

    :cond_3
    return-void
.end method
