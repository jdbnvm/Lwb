.class public Lorg/jf/dexlib2/dexbacked/DexBuffer;
.super Ljava/lang/Object;
.source "DexBuffer.java"


# instance fields
.field final baseOffset:I

.field final buf:[B


# direct methods
.method public constructor <init>([B)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    return-void
.end method

.method public constructor <init>([BI)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 48
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    return-void
.end method


# virtual methods
.method public getBaseOffset()I
    .locals 0

    .line 154
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    return p0
.end method

.method public getBuf()[B
    .locals 0

    .line 150
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    return-object p0
.end method

.method public readByte(I)I
    .locals 1

    .line 135
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p0, p1

    aget-byte p0, v0, p0

    return p0
.end method

.method public readByteRange(II)[B
    .locals 2

    .line 140
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int v1, p0, p1

    add-int/2addr p0, p1

    add-int/2addr p0, p2

    invoke-static {v0, v1, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public readInt(I)I
    .locals 2

    .line 119
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 120
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 121
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p1, v0, p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method public readLong(I)J
    .locals 7

    .line 89
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 90
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 91
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    int-to-long v1, p0

    add-int/lit8 p0, p1, 0x3

    aget-byte p0, v0, p0

    int-to-long v3, p0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 p0, 0x18

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x4

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x20

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x5

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x28

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x6

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x30

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p1, p1, 0x7

    aget-byte p0, v0, p1

    int-to-long p0, p0

    const/16 v0, 0x38

    shl-long/2addr p0, v0

    or-long/2addr v1, p0

    return-wide v1
.end method

.method public readLongAsSmallUint(I)I
    .locals 7

    .line 102
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 103
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 104
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    int-to-long v1, p0

    add-int/lit8 p0, p1, 0x3

    aget-byte p0, v0, p0

    int-to-long v3, p0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 p0, 0x18

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x4

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x20

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x5

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x28

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x6

    aget-byte p0, v0, p0

    int-to-long v3, p0

    and-long/2addr v3, v5

    const/16 p0, 0x30

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    add-int/lit8 p0, p1, 0x7

    aget-byte p0, v0, p0

    int-to-long v3, p0

    const/16 p0, 0x38

    shl-long/2addr v3, p0

    or-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_0

    const-wide/32 v3, 0x7fffffff

    cmp-long p0, v1, v3

    if-gtz p0, :cond_0

    long-to-int p0, v1

    return p0

    .line 113
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered out-of-range ulong at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public readOptionalUint(I)I
    .locals 2

    .line 65
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 66
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 67
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v0, v0, v1

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr p0, v0

    const/4 v0, -0x1

    if-lt p0, v0, :cond_0

    return p0

    .line 72
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered optional uint that is out of range at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public readShort(I)I
    .locals 1

    .line 128
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 129
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 130
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v0, p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    return p0
.end method

.method public readSmallUint(I)I
    .locals 2

    .line 52
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 53
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 54
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr p0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v0, v0, v1

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr p0, v0

    if-ltz p0, :cond_0

    return p0

    .line 59
    :cond_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Encountered small uint that is out of range at offset 0x%x"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public readUbyte(I)I
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public readUshort(I)I
    .locals 1

    .line 78
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 79
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    add-int/2addr p1, p0

    .line 80
    aget-byte p0, v0, p1

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    return p0
.end method

.method public readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBuffer;",
            ">;"
        }
    .end annotation

    .line 145
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexReader;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/dexbacked/DexReader;-><init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V

    return-object v0
.end method
