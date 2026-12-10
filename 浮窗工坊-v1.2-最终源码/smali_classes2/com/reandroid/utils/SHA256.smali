.class public Lcom/reandroid/utils/SHA256;
.super Lcom/reandroid/utils/ByteDigest;
.source "SHA256.java"


# static fields
.field private static final PADDING:[B

.field private static final ROUND_CONSTS:[I


# instance fields
.field private final WORD:[I

.field private final blockSize:I

.field private final buffer:[B

.field private bufferOffset:I

.field private bytesProcessed:J

.field private final digestLength:I

.field private final state:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x40

    .line 227
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/utils/SHA256;->ROUND_CONSTS:[I

    const/16 v0, 0x88

    .line 237
    new-array v0, v0, [B

    .line 238
    sput-object v0, Lcom/reandroid/utils/SHA256;->PADDING:[B

    const/4 v1, 0x0

    const/16 v2, -0x80

    .line 239
    aput-byte v2, v0, v1

    return-void

    nop

    :array_0
    .array-data 4
        0x428a2f98
        0x71374491
        -0x4a3f0431
        -0x164a245b
        0x3956c25b
        0x59f111f1
        -0x6dc07d5c    # -6.043E-28f
        -0x54e3a12b
        -0x27f85568
        0x12835b01
        0x243185be
        0x550c7dc3
        0x72be5d74
        -0x7f214e02
        -0x6423f959
        -0x3e640e8c
        -0x1b64963f
        -0x1041b87a
        0xfc19dc6
        0x240ca1cc
        0x2de92c6f
        0x4a7484aa    # 4006186.5f
        0x5cb0a9dc
        0x76f988da
        -0x67c1aeae
        -0x57ce3993
        -0x4ffcd838
        -0x40a68039
        -0x391ff40d
        -0x2a586eb9
        0x6ca6351
        0x14292967
        0x27b70a85
        0x2e1b2138
        0x4d2c6dfc    # 1.8080557E8f
        0x53380d13
        0x650a7354
        0x766a0abb
        -0x7e3d36d2
        -0x6d8dd37b
        -0x5d40175f
        -0x57e599b5
        -0x3db47490
        -0x3893ae5d
        -0x2e6d17e7
        -0x2966f9dc
        -0xbf1ca7b
        0x106aa070
        0x19a4c116
        0x1e376c08
        0x2748774c
        0x34b0bcb5
        0x391c0cb3
        0x4ed8aa4a    # 1.8175194E9f
        0x5b9cca4f
        0x682e6ff3
        0x748f82ee
        0x78a5636f
        -0x7b3787ec
        -0x7338fdf8
        -0x6f410006
        -0x5baf9315
        -0x41065c09
        -0x398e870e
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Lcom/reandroid/utils/ByteDigest;-><init>()V

    const/16 v0, 0x20

    .line 31
    iput v0, p0, Lcom/reandroid/utils/SHA256;->digestLength:I

    const/16 v0, 0x40

    .line 32
    iput v0, p0, Lcom/reandroid/utils/SHA256;->blockSize:I

    const/16 v1, 0x8

    .line 34
    new-array v1, v1, [I

    iput-object v1, p0, Lcom/reandroid/utils/SHA256;->state:[I

    .line 35
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/reandroid/utils/SHA256;->WORD:[I

    .line 36
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/utils/SHA256;->reset()V

    return-void
.end method

.method private T2(III)I
    .locals 2

    ushr-int/lit8 p0, p1, 0x2

    shl-int/lit8 v0, p1, 0x1e

    or-int/2addr p0, v0

    ushr-int/lit8 v0, p1, 0xd

    shl-int/lit8 v1, p1, 0x13

    or-int/2addr v0, v1

    xor-int/2addr p0, v0

    ushr-int/lit8 v0, p1, 0x16

    shl-int/lit8 v1, p1, 0xa

    or-int/2addr v0, v1

    xor-int/2addr p0, v0

    and-int v0, p1, p2

    and-int/2addr p1, p3

    xor-int/2addr v0, p1

    and-int/2addr p2, p3

    xor-int/2addr v0, p2

    add-int/2addr p0, v0

    return p0
.end method

.method private static b2iBig64([BI[I)V
    .locals 4

    and-int/lit8 v0, p1, 0x3

    const/4 v1, 0x0

    if-nez v0, :cond_0

    :goto_0
    const/16 v0, 0x10

    if-ge v1, v0, :cond_1

    shl-int/lit8 v0, v1, 0x2

    add-int/2addr v0, p1

    .line 195
    invoke-static {p0, v0}, Lcom/reandroid/utils/SHA256;->getBigEndianInteger([BI)I

    move-result v0

    aput v0, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p1, 0x40

    :goto_1
    if-ge p1, v0, :cond_1

    add-int/lit8 v2, v1, 0x1

    .line 201
    invoke-static {p0, p1}, Lcom/reandroid/utils/SHA256;->getBigEndianInteger([BI)I

    move-result v3

    aput v3, p2, v1

    add-int/lit8 p1, p1, 0x4

    move v1, v2

    goto :goto_1

    :cond_1
    return-void
.end method

.method private compress([BI)V
    .locals 0

    .line 126
    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/SHA256;->compressCheck([BI)V

    .line 127
    invoke-direct {p0}, Lcom/reandroid/utils/SHA256;->compressWord()V

    return-void
.end method

.method private compressCheck([BI)V
    .locals 0

    .line 131
    iget-object p0, p0, Lcom/reandroid/utils/SHA256;->WORD:[I

    invoke-static {p1, p2, p0}, Lcom/reandroid/utils/SHA256;->b2iBig64([BI[I)V

    return-void
.end method

.method private compressMultiBlock([BII)I
    .locals 1

    :goto_0
    if-gt p2, p3, :cond_0

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/SHA256;->compress([BI)V

    .line 120
    iget v0, p0, Lcom/reandroid/utils/SHA256;->blockSize:I

    add-int/2addr p2, v0

    goto :goto_0

    :cond_0
    return p2
.end method

.method private compressWord()V
    .locals 23

    move-object/from16 v0, p0

    .line 135
    iget-object v1, v0, Lcom/reandroid/utils/SHA256;->WORD:[I

    .line 136
    iget-object v2, v0, Lcom/reandroid/utils/SHA256;->state:[I

    const/16 v3, 0x10

    :goto_0
    const/16 v4, 0x40

    const/4 v5, 0x3

    if-ge v3, v4, :cond_0

    add-int/lit8 v4, v3, -0x2

    .line 143
    aget v4, v1, v4

    add-int/lit8 v6, v3, -0xf

    .line 144
    aget v6, v1, v6

    ushr-int/lit8 v7, v6, 0x7

    shl-int/lit8 v8, v6, 0x19

    or-int/2addr v7, v8

    ushr-int/lit8 v8, v6, 0x12

    shl-int/lit8 v9, v6, 0xe

    or-int/2addr v8, v9

    xor-int/2addr v7, v8

    ushr-int/2addr v6, v5

    xor-int/2addr v7, v6

    ushr-int/lit8 v5, v4, 0x11

    shl-int/lit8 v6, v4, 0xf

    or-int/2addr v5, v6

    ushr-int/lit8 v6, v4, 0x13

    shl-int/lit8 v8, v4, 0xd

    or-int/2addr v6, v8

    xor-int/2addr v5, v6

    ushr-int/lit8 v4, v4, 0xa

    xor-int/2addr v5, v4

    add-int/2addr v7, v5

    add-int/lit8 v4, v3, -0x7

    .line 147
    aget v4, v1, v4

    add-int/2addr v7, v4

    add-int/lit8 v4, v3, -0x10

    aget v4, v1, v4

    add-int/2addr v7, v4

    aput v7, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 150
    aget v6, v2, v3

    const/4 v7, 0x1

    .line 151
    aget v8, v2, v7

    const/4 v9, 0x2

    .line 152
    aget v10, v2, v9

    .line 153
    aget v11, v2, v5

    const/4 v12, 0x4

    .line 154
    aget v13, v2, v12

    const/4 v14, 0x5

    .line 155
    aget v15, v2, v14

    const/16 v16, 0x6

    .line 156
    aget v17, v2, v16

    const/16 v18, 0x7

    .line 157
    aget v19, v2, v18

    move/from16 v20, v5

    move v5, v3

    move/from16 v3, v17

    move/from16 v17, v5

    :goto_1
    if-ge v5, v4, :cond_1

    .line 160
    invoke-direct {v0, v13, v15, v3}, Lcom/reandroid/utils/SHA256;->sigmaCh(III)I

    move-result v21

    add-int v19, v19, v21

    sget-object v21, Lcom/reandroid/utils/SHA256;->ROUND_CONSTS:[I

    aget v21, v21, v5

    add-int v19, v19, v21

    aget v21, v1, v5

    add-int v19, v19, v21

    .line 161
    invoke-direct {v0, v6, v8, v10}, Lcom/reandroid/utils/SHA256;->T2(III)I

    move-result v21

    add-int v11, v11, v19

    add-int v19, v19, v21

    add-int/lit8 v5, v5, 0x1

    move/from16 v22, v19

    move/from16 v19, v3

    move v3, v15

    move v15, v13

    move v13, v11

    move v11, v10

    move v10, v8

    move v8, v6

    move/from16 v6, v22

    goto :goto_1

    .line 171
    :cond_1
    aget v0, v2, v17

    add-int/2addr v0, v6

    aput v0, v2, v17

    .line 172
    aget v0, v2, v7

    add-int/2addr v0, v8

    aput v0, v2, v7

    .line 173
    aget v0, v2, v9

    add-int/2addr v0, v10

    aput v0, v2, v9

    .line 174
    aget v0, v2, v20

    add-int/2addr v0, v11

    aput v0, v2, v20

    .line 175
    aget v0, v2, v12

    add-int/2addr v0, v13

    aput v0, v2, v12

    .line 176
    aget v0, v2, v14

    add-int/2addr v0, v15

    aput v0, v2, v14

    .line 177
    aget v0, v2, v16

    add-int/2addr v0, v3

    aput v0, v2, v16

    .line 178
    aget v0, v2, v18

    add-int v0, v0, v19

    aput v0, v2, v18

    return-void
.end method

.method private static i2bBig([I[BII)V
    .locals 5

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x0

    add-int/2addr p3, p2

    if-nez v0, :cond_0

    :goto_0
    if-ge p2, p3, :cond_1

    add-int/lit8 v0, v1, 0x1

    .line 211
    aget v1, p0, v1

    invoke-static {p1, p2, v1}, Lcom/reandroid/utils/SHA256;->putBigEndianInteger([BII)V

    add-int/lit8 p2, p2, 0x4

    move v1, v0

    goto :goto_0

    :cond_0
    :goto_1
    if-ge p2, p3, :cond_1

    add-int/lit8 v0, v1, 0x1

    .line 215
    aget v1, p0, v1

    add-int/lit8 v2, p2, 0x1

    shr-int/lit8 v3, v1, 0x18

    int-to-byte v3, v3

    .line 216
    aput-byte v3, p1, p2

    add-int/lit8 v3, p2, 0x2

    shr-int/lit8 v4, v1, 0x10

    int-to-byte v4, v4

    .line 217
    aput-byte v4, p1, v2

    add-int/lit8 v2, p2, 0x3

    shr-int/lit8 v4, v1, 0x8

    int-to-byte v4, v4

    .line 218
    aput-byte v4, p1, v3

    add-int/lit8 p2, p2, 0x4

    int-to-byte v1, v1

    .line 214
    aput-byte v1, p1, v2

    move v1, v0

    goto :goto_1

    :cond_1
    return-void
.end method

.method private restart()V
    .locals 4

    .line 109
    iget-wide v0, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/utils/SHA256;->reset()V

    const/4 v0, 0x0

    .line 111
    iput v0, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    .line 112
    iput-wide v2, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    .line 113
    iget-object p0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    invoke-static {p0}, Lcom/reandroid/utils/SHA256;->fillZero([B)V

    :cond_0
    return-void
.end method

.method private sigmaCh(III)I
    .locals 2

    ushr-int/lit8 p0, p1, 0x6

    shl-int/lit8 v0, p1, 0x1a

    or-int/2addr p0, v0

    ushr-int/lit8 v0, p1, 0xb

    shl-int/lit8 v1, p1, 0x15

    or-int/2addr v0, v1

    xor-int/2addr p0, v0

    ushr-int/lit8 v0, p1, 0x19

    shl-int/lit8 v1, p1, 0x7

    or-int/2addr v0, v1

    xor-int/2addr p0, v0

    and-int/2addr p2, p1

    not-int p1, p1

    and-int/2addr p1, p3

    xor-int/2addr p2, p1

    add-int/2addr p0, p2

    return p0
.end method


# virtual methods
.method public digest([BI)V
    .locals 8

    .line 75
    iget-wide v0, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 76
    invoke-direct {p0}, Lcom/reandroid/utils/SHA256;->restart()V

    .line 79
    :cond_0
    iget-wide v0, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    const/4 v2, 0x3

    shl-long v2, v0, v2

    long-to-int v0, v0

    and-int/lit8 v0, v0, 0x3f

    const/16 v1, 0x38

    if-ge v0, v1, :cond_1

    rsub-int/lit8 v0, v0, 0x38

    goto :goto_0

    :cond_1
    rsub-int/lit8 v0, v0, 0x78

    .line 82
    :goto_0
    sget-object v4, Lcom/reandroid/utils/SHA256;->PADDING:[B

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5, v0}, Lcom/reandroid/utils/SHA256;->update([BII)V

    .line 83
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    const/16 v4, 0x20

    ushr-long v6, v2, v4

    long-to-int v4, v6

    invoke-static {v0, v1, v4}, Lcom/reandroid/utils/SHA256;->putBigEndianInteger([BII)V

    .line 84
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    const/16 v1, 0x3c

    long-to-int v2, v2

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/SHA256;->putBigEndianInteger([BII)V

    .line 85
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    invoke-direct {p0, v0, v5}, Lcom/reandroid/utils/SHA256;->compress([BI)V

    .line 86
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->state:[I

    invoke-virtual {p0}, Lcom/reandroid/utils/SHA256;->getDigestLength()I

    move-result v1

    invoke-static {v0, p1, p2, v1}, Lcom/reandroid/utils/SHA256;->i2bBig([I[BII)V

    const-wide/16 p1, -0x1

    .line 88
    iput-wide p1, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    return-void
.end method

.method public getDigestLength()I
    .locals 0

    .line 105
    iget p0, p0, Lcom/reandroid/utils/SHA256;->digestLength:I

    return p0
.end method

.method public reset()V
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->state:[I

    const/4 v1, 0x0

    const v2, 0x6a09e667

    .line 93
    aput v2, v0, v1

    const/4 v1, 0x1

    const v2, -0x4498517b

    .line 94
    aput v2, v0, v1

    const/4 v1, 0x2

    const v2, 0x3c6ef372

    .line 95
    aput v2, v0, v1

    const/4 v1, 0x3

    const v2, -0x5ab00ac6

    .line 96
    aput v2, v0, v1

    const/4 v1, 0x4

    const v2, 0x510e527f

    .line 97
    aput v2, v0, v1

    const/4 v1, 0x5

    const v2, -0x64fa9774

    .line 98
    aput v2, v0, v1

    const/4 v1, 0x6

    const v2, 0x1f83d9ab

    .line 99
    aput v2, v0, v1

    const/4 v1, 0x7

    const v2, 0x5be0cd19

    .line 100
    aput v2, v0, v1

    .line 101
    iget-object p0, p0, Lcom/reandroid/utils/SHA256;->WORD:[I

    invoke-static {p0}, Lcom/reandroid/utils/SHA256;->fillZero([I)V

    return-void
.end method

.method public update([BII)V
    .locals 4

    if-eqz p3, :cond_3

    .line 43
    iget-wide v0, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 44
    invoke-direct {p0}, Lcom/reandroid/utils/SHA256;->restart()V

    .line 47
    :cond_0
    iget-wide v0, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/reandroid/utils/SHA256;->bytesProcessed:J

    .line 49
    iget v0, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 50
    iget v2, p0, Lcom/reandroid/utils/SHA256;->blockSize:I

    sub-int/2addr v2, v0

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 51
    iget-object v2, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    iget v3, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 52
    iget v2, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 55
    iget v0, p0, Lcom/reandroid/utils/SHA256;->blockSize:I

    if-lt v2, v0, :cond_1

    .line 56
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    invoke-direct {p0, v0, v1}, Lcom/reandroid/utils/SHA256;->compress([BI)V

    .line 57
    iput v1, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    .line 61
    :cond_1
    iget v0, p0, Lcom/reandroid/utils/SHA256;->blockSize:I

    if-lt p3, v0, :cond_2

    add-int/2addr p3, p2

    sub-int v0, p3, v0

    .line 63
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/SHA256;->compressMultiBlock([BII)I

    move-result p2

    sub-int/2addr p3, p2

    :cond_2
    if-lez p3, :cond_3

    .line 68
    iget-object v0, p0, Lcom/reandroid/utils/SHA256;->buffer:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    iput p3, p0, Lcom/reandroid/utils/SHA256;->bufferOffset:I

    :cond_3
    return-void
.end method
