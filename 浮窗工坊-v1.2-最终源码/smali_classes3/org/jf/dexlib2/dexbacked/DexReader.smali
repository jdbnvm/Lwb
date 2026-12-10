.class public Lorg/jf/dexlib2/dexbacked/DexReader;
.super Ljava/lang/Object;
.source "DexReader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/jf/dexlib2/dexbacked/DexBuffer;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private offset:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    .line 46
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method private peekUleb128Size(Z)I
    .locals 5

    .line 169
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 172
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 174
    aget-byte v3, v1, v0

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x7f

    if-le v3, v4, :cond_2

    add-int/lit8 v3, v0, 0x2

    .line 176
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    if-le v2, v4, :cond_1

    add-int/lit8 v2, v0, 0x3

    .line 178
    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    if-le v3, v4, :cond_2

    add-int/lit8 v3, v0, 0x4

    .line 180
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    if-le v2, v4, :cond_1

    add-int/lit8 v2, v0, 0x5

    .line 182
    aget-byte v0, v1, v3

    if-ltz v0, :cond_0

    and-int/lit8 v0, v0, 0xf

    const/4 v1, 0x7

    if-le v0, v1, :cond_2

    if-nez p1, :cond_2

    .line 192
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 193
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Encountered valid uleb128 that is out of range at offset 0x%x"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 186
    :cond_0
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 187
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_1
    move v2, v3

    .line 201
    :cond_2
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr p1, p0

    sub-int/2addr v2, p1

    return v2
.end method

.method private readUleb128(Z)I
    .locals 9

    .line 128
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 131
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 133
    aget-byte v3, v1, v0

    and-int/lit16 v4, v3, 0xff

    const/16 v5, 0x7f

    if-le v4, v5, :cond_4

    add-int/lit8 v4, v0, 0x2

    .line 135
    aget-byte v2, v1, v2

    and-int/lit16 v6, v2, 0xff

    and-int/2addr v3, v5

    and-int/2addr v2, v5

    const/4 v7, 0x7

    shl-int/2addr v2, v7

    or-int/2addr v2, v3

    if-le v6, v5, :cond_3

    add-int/lit8 v3, v0, 0x3

    .line 138
    aget-byte v4, v1, v4

    and-int/lit16 v6, v4, 0xff

    and-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0xe

    or-int/2addr v4, v2

    if-le v6, v5, :cond_2

    add-int/lit8 v2, v0, 0x4

    .line 141
    aget-byte v3, v1, v3

    and-int/lit16 v6, v3, 0xff

    and-int/2addr v3, v5

    shl-int/lit8 v3, v3, 0x15

    or-int/2addr v4, v3

    if-le v6, v5, :cond_4

    add-int/lit8 v0, v0, 0x5

    .line 144
    aget-byte v1, v1, v2

    if-ltz v1, :cond_1

    and-int/lit8 v2, v1, 0xf

    if-le v2, v7, :cond_0

    if-nez p1, :cond_0

    .line 154
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 155
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Encountered valid uleb128 that is out of range at offset 0x%x"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_0
    shl-int/lit8 v1, v1, 0x1c

    or-int/2addr v4, v1

    move v2, v0

    goto :goto_0

    .line 148
    :cond_1
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 149
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_2
    move v2, v3

    goto :goto_0

    :cond_3
    move v8, v4

    move v4, v2

    move v2, v8

    .line 164
    :cond_4
    :goto_0
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v2, p1

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v4
.end method


# virtual methods
.method public getOffset()I
    .locals 0

    .line 49
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return p0
.end method

.method public moveRelative(I)V
    .locals 1

    .line 375
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method public peekBigUleb128Size()I
    .locals 5

    .line 256
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 259
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 261
    aget-byte v3, v1, v0

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x7f

    if-le v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x2

    .line 263
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    if-le v2, v4, :cond_0

    add-int/lit8 v2, v0, 0x3

    .line 265
    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    if-le v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x4

    .line 267
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    if-le v2, v4, :cond_0

    add-int/lit8 v2, v0, 0x5

    .line 269
    aget-byte v0, v1, v3

    if-gez v0, :cond_1

    .line 273
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 274
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_0
    move v2, v3

    .line 281
    :cond_1
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, p0

    sub-int/2addr v2, v0

    return v2
.end method

.method public peekSleb128Size()I
    .locals 5

    .line 93
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 96
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 98
    aget-byte v3, v1, v0

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x7f

    if-le v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x2

    .line 100
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    if-le v2, v4, :cond_0

    add-int/lit8 v2, v0, 0x3

    .line 102
    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    if-le v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x4

    .line 104
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    if-le v2, v4, :cond_0

    add-int/lit8 v2, v0, 0x5

    .line 106
    aget-byte v0, v1, v3

    and-int/lit16 v0, v0, 0xff

    if-le v0, v4, :cond_1

    .line 108
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 109
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid sleb128 integer encountered at offset 0x%x"

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_0
    move v2, v3

    .line 116
    :cond_1
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, p0

    sub-int/2addr v2, v0

    return v2
.end method

.method public peekSmallUleb128Size()I
    .locals 1

    const/4 v0, 0x0

    .line 124
    invoke-direct {p0, v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->peekUleb128Size(Z)I

    move-result p0

    return p0
.end method

.method public peekStringLength(I)I
    .locals 3

    const/4 v0, 0x1

    .line 619
    new-array v0, v0, [I

    .line 620
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v2, v2, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v2, p0

    invoke-static {v1, v2, p1, v0}, Lorg/jf/util/Utf8Utils;->utf8BytesWithUtf16LengthToString([BII[I)Ljava/lang/String;

    const/4 p0, 0x0

    .line 622
    aget p0, v0, p0

    return p0
.end method

.method public peekUbyte()I
    .locals 1

    .line 336
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    return p0
.end method

.method public peekUshort()I
    .locals 1

    .line 325
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    return p0
.end method

.method public readBigUleb128()I
    .locals 8

    .line 222
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 225
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 227
    aget-byte v3, v1, v0

    and-int/lit16 v4, v3, 0xff

    const/16 v5, 0x7f

    if-le v4, v5, :cond_3

    add-int/lit8 v4, v0, 0x2

    .line 229
    aget-byte v2, v1, v2

    and-int/lit16 v6, v2, 0xff

    and-int/2addr v3, v5

    and-int/2addr v2, v5

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v2, v3

    if-le v6, v5, :cond_2

    add-int/lit8 v3, v0, 0x3

    .line 232
    aget-byte v4, v1, v4

    and-int/lit16 v6, v4, 0xff

    and-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0xe

    or-int/2addr v4, v2

    if-le v6, v5, :cond_1

    add-int/lit8 v2, v0, 0x4

    .line 235
    aget-byte v3, v1, v3

    and-int/lit16 v6, v3, 0xff

    and-int/2addr v3, v5

    shl-int/lit8 v3, v3, 0x15

    or-int/2addr v4, v3

    if-le v6, v5, :cond_3

    add-int/lit8 v0, v0, 0x5

    .line 238
    aget-byte v1, v1, v2

    if-ltz v1, :cond_0

    shl-int/lit8 v1, v1, 0x1c

    or-int/2addr v4, v1

    move v2, v0

    goto :goto_0

    .line 242
    :cond_0
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 243
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_1
    move v2, v3

    goto :goto_0

    :cond_2
    move v7, v4

    move v4, v2

    move v2, v7

    .line 251
    :cond_3
    :goto_0
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v4
.end method

.method public readByte()I
    .locals 2

    .line 368
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 369
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 370
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readByte(I)I
    .locals 0

    .line 383
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result p0

    return p0
.end method

.method public readInt()I
    .locals 2

    .line 354
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 355
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x4

    .line 356
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readInt(I)I
    .locals 0

    .line 381
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p0

    return p0
.end method

.method public readLargeUleb128()I
    .locals 1

    const/4 v0, 0x1

    .line 212
    invoke-direct {p0, v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUleb128(Z)I

    move-result p0

    return p0
.end method

.method public readLong()J
    .locals 3

    .line 347
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 348
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readLong(I)J

    move-result-wide v1

    add-int/lit8 v0, v0, 0x8

    .line 349
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-wide v1
.end method

.method public readLong(I)J
    .locals 0

    .line 380
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readLong(I)J

    move-result-wide p0

    return-wide p0
.end method

.method public readOptionalUint()I
    .locals 2

    .line 318
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 319
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readOptionalUint(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x4

    .line 320
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readShort()I
    .locals 2

    .line 361
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 362
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readShort(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x2

    .line 363
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readShort(I)I
    .locals 0

    .line 382
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readShort(I)I

    move-result p0

    return p0
.end method

.method public readSizedInt(I)I
    .locals 4

    .line 386
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 387
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const/4 v2, 0x4

    if-ne p1, v2, :cond_0

    .line 392
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x3

    aget-byte v1, v1, v3

    shl-int/lit8 v1, v1, 0x18

    goto :goto_0

    .line 410
    :cond_0
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized int at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 398
    :cond_1
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v1, v1, v3

    shl-int/lit8 v1, v1, 0x10

    goto :goto_0

    .line 403
    :cond_2
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v1, v1, v3

    shl-int/lit8 v1, v1, 0x8

    :goto_0
    or-int/2addr v2, v1

    goto :goto_1

    .line 407
    :cond_3
    aget-byte v2, v1, v0

    :goto_1
    add-int/2addr v0, p1

    .line 412
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v2
.end method

.method public readSizedLong(I)J
    .locals 12

    .line 545
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 546
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/16 v2, 0x30

    const/16 v3, 0x28

    const/16 v4, 0x20

    const/16 v5, 0x18

    const-wide/16 v6, 0xff

    packed-switch p1, :pswitch_data_0

    .line 603
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized long at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 551
    :pswitch_0
    aget-byte v8, v1, v0

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v0, 0x1

    aget-byte v9, v1, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    add-int/lit8 v9, v0, 0x2

    aget-byte v9, v1, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x10

    or-int/2addr v8, v9

    int-to-long v8, v8

    add-int/lit8 v10, v0, 0x3

    aget-byte v10, v1, v10

    int-to-long v10, v10

    and-long/2addr v10, v6

    shl-long/2addr v10, v5

    or-long/2addr v8, v10

    add-int/lit8 v5, v0, 0x4

    aget-byte v5, v1, v5

    int-to-long v10, v5

    and-long/2addr v10, v6

    shl-long/2addr v10, v4

    or-long/2addr v8, v10

    add-int/lit8 v4, v0, 0x5

    aget-byte v4, v1, v4

    int-to-long v4, v4

    and-long/2addr v4, v6

    shl-long/2addr v4, v3

    or-long/2addr v8, v4

    add-int/lit8 v3, v0, 0x6

    aget-byte v3, v1, v3

    int-to-long v3, v3

    and-long/2addr v3, v6

    shl-long/2addr v3, v2

    or-long/2addr v8, v3

    add-int/lit8 v2, v0, 0x7

    aget-byte v1, v1, v2

    int-to-long v1, v1

    const/16 v3, 0x38

    goto :goto_0

    .line 561
    :pswitch_1
    aget-byte v8, v1, v0

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v0, 0x1

    aget-byte v9, v1, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    add-int/lit8 v9, v0, 0x2

    aget-byte v9, v1, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x10

    or-int/2addr v8, v9

    int-to-long v8, v8

    add-int/lit8 v10, v0, 0x3

    aget-byte v10, v1, v10

    int-to-long v10, v10

    and-long/2addr v10, v6

    shl-long/2addr v10, v5

    or-long/2addr v8, v10

    add-int/lit8 v5, v0, 0x4

    aget-byte v5, v1, v5

    int-to-long v10, v5

    and-long/2addr v10, v6

    shl-long/2addr v10, v4

    or-long/2addr v8, v10

    add-int/lit8 v4, v0, 0x5

    aget-byte v4, v1, v4

    int-to-long v4, v4

    and-long/2addr v4, v6

    shl-long/2addr v4, v3

    or-long/2addr v8, v4

    add-int/lit8 v3, v0, 0x6

    aget-byte v1, v1, v3

    int-to-long v3, v1

    shl-long/2addr v3, v2

    or-long/2addr v8, v3

    goto/16 :goto_2

    .line 570
    :pswitch_2
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v8, v0, 0x1

    aget-byte v8, v1, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v2, v8

    add-int/lit8 v8, v0, 0x2

    aget-byte v8, v1, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x10

    or-int/2addr v2, v8

    int-to-long v8, v2

    add-int/lit8 v2, v0, 0x3

    aget-byte v2, v1, v2

    int-to-long v10, v2

    and-long/2addr v10, v6

    shl-long/2addr v10, v5

    or-long/2addr v8, v10

    add-int/lit8 v2, v0, 0x4

    aget-byte v2, v1, v2

    int-to-long v10, v2

    and-long/2addr v10, v6

    shl-long/2addr v10, v4

    or-long/2addr v8, v10

    add-int/lit8 v2, v0, 0x5

    aget-byte v1, v1, v2

    int-to-long v1, v1

    :goto_0
    shl-long/2addr v1, v3

    or-long/2addr v8, v1

    goto :goto_2

    .line 578
    :pswitch_3
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    int-to-long v2, v2

    add-int/lit8 v8, v0, 0x3

    aget-byte v8, v1, v8

    int-to-long v8, v8

    and-long/2addr v8, v6

    shl-long/2addr v8, v5

    or-long/2addr v2, v8

    add-int/lit8 v5, v0, 0x4

    aget-byte v1, v1, v5

    int-to-long v5, v1

    shl-long/2addr v5, v4

    or-long v8, v2, v5

    goto :goto_2

    .line 585
    :pswitch_4
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    int-to-long v2, v2

    add-int/lit8 v4, v0, 0x3

    aget-byte v1, v1, v4

    int-to-long v6, v1

    shl-long/2addr v6, v5

    or-long v8, v2, v6

    goto :goto_2

    .line 591
    :pswitch_5
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v1, v1, v3

    shl-int/lit8 v1, v1, 0x10

    goto :goto_1

    .line 596
    :pswitch_6
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v1, v1, v3

    shl-int/lit8 v1, v1, 0x8

    :goto_1
    or-int/2addr v2, v1

    int-to-long v8, v2

    goto :goto_2

    .line 600
    :pswitch_7
    aget-byte v1, v1, v0

    int-to-long v8, v1

    :goto_2
    add-int/2addr v0, p1

    .line 606
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-wide v8

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public readSizedRightExtendedInt(I)I
    .locals 4

    .line 447
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 448
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const/4 v2, 0x4

    if-ne p1, v2, :cond_0

    .line 453
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x3

    aget-byte v1, v1, v3

    goto :goto_0

    .line 471
    :cond_0
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    .line 472
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized, right extended int at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 459
    :cond_1
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v1, v1, v3

    goto :goto_0

    .line 464
    :cond_2
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    add-int/lit8 v3, v0, 0x1

    aget-byte v1, v1, v3

    :goto_0
    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v2, v1

    goto :goto_1

    .line 468
    :cond_3
    aget-byte v1, v1, v0

    shl-int/lit8 v2, v1, 0x18

    :goto_1
    add-int/2addr v0, p1

    .line 474
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v2
.end method

.method public readSizedRightExtendedLong(I)J
    .locals 13

    .line 479
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 480
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/16 v2, 0x18

    const/16 v3, 0x20

    const/16 v4, 0x28

    const/16 v5, 0x30

    const/16 v6, 0x38

    const-wide/16 v7, 0xff

    packed-switch p1, :pswitch_data_0

    .line 537
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    .line 538
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized, right extended long at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 485
    :pswitch_0
    aget-byte v9, v1, v0

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v10, v0, 0x1

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v9, v10

    add-int/lit8 v10, v0, 0x2

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v9, v10

    int-to-long v9, v9

    add-int/lit8 v11, v0, 0x3

    aget-byte v11, v1, v11

    int-to-long v11, v11

    and-long/2addr v11, v7

    shl-long/2addr v11, v2

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x4

    aget-byte v2, v1, v2

    int-to-long v11, v2

    and-long/2addr v11, v7

    shl-long/2addr v11, v3

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x5

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v4

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x6

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v5

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x7

    aget-byte v1, v1, v2

    goto/16 :goto_0

    .line 495
    :pswitch_1
    aget-byte v9, v1, v0

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    add-int/lit8 v10, v0, 0x1

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v9, v10

    int-to-long v9, v9

    add-int/lit8 v11, v0, 0x2

    aget-byte v11, v1, v11

    int-to-long v11, v11

    and-long/2addr v11, v7

    shl-long/2addr v11, v2

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x3

    aget-byte v2, v1, v2

    int-to-long v11, v2

    and-long/2addr v11, v7

    shl-long/2addr v11, v3

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x4

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v4

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x5

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v5

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x6

    aget-byte v1, v1, v2

    goto :goto_0

    .line 504
    :pswitch_2
    aget-byte v9, v1, v0

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x10

    int-to-long v9, v9

    add-int/lit8 v11, v0, 0x1

    aget-byte v11, v1, v11

    int-to-long v11, v11

    and-long/2addr v11, v7

    shl-long/2addr v11, v2

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, v1, v2

    int-to-long v11, v2

    and-long/2addr v11, v7

    shl-long/2addr v11, v3

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x3

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v4

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x4

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v5

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x5

    aget-byte v1, v1, v2

    goto :goto_0

    .line 512
    :pswitch_3
    aget-byte v9, v1, v0

    int-to-long v9, v9

    and-long/2addr v9, v7

    shl-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, v1, v2

    int-to-long v11, v2

    and-long/2addr v11, v7

    shl-long/2addr v11, v3

    or-long/2addr v9, v11

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v4

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x3

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v5

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x4

    aget-byte v1, v1, v2

    goto :goto_0

    .line 519
    :pswitch_4
    aget-byte v2, v1, v0

    int-to-long v9, v2

    and-long/2addr v9, v7

    shl-long/2addr v9, v3

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v4

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x2

    aget-byte v2, v1, v2

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v5

    or-long/2addr v9, v2

    add-int/lit8 v2, v0, 0x3

    aget-byte v1, v1, v2

    :goto_0
    int-to-long v1, v1

    shl-long/2addr v1, v6

    or-long/2addr v9, v1

    goto :goto_2

    .line 525
    :pswitch_5
    aget-byte v2, v1, v0

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v4

    add-int/lit8 v4, v0, 0x1

    aget-byte v4, v1, v4

    int-to-long v9, v4

    and-long/2addr v9, v7

    shl-long/2addr v9, v5

    or-long/2addr v2, v9

    add-int/lit8 v4, v0, 0x2

    aget-byte v1, v1, v4

    goto :goto_1

    .line 530
    :pswitch_6
    aget-byte v2, v1, v0

    int-to-long v2, v2

    and-long/2addr v2, v7

    shl-long/2addr v2, v5

    add-int/lit8 v4, v0, 0x1

    aget-byte v1, v1, v4

    :goto_1
    int-to-long v4, v1

    shl-long/2addr v4, v6

    or-long v9, v2, v4

    goto :goto_2

    .line 534
    :pswitch_7
    aget-byte v1, v1, v0

    int-to-long v1, v1

    shl-long v9, v1, v6

    :goto_2
    add-int/2addr v0, p1

    .line 540
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-wide v9

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public readSizedSmallUint(I)I
    .locals 4

    .line 417
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 418
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq p1, v2, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-ne p1, v2, :cond_1

    add-int/lit8 v2, v0, 0x3

    .line 423
    aget-byte v2, v1, v2

    if-ltz v2, :cond_0

    shl-int/lit8 v3, v2, 0x18

    goto :goto_0

    .line 425
    :cond_0
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 426
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Encountered valid sized uint that is out of range at offset 0x%x"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 440
    :cond_1
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid size %d for sized uint at offset 0x%x"

    invoke-direct {v0, p1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_2
    :goto_0
    add-int/lit8 v2, v0, 0x2

    .line 431
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v3, v2

    :cond_3
    add-int/lit8 v2, v0, 0x1

    .line 434
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v3, v2

    .line 437
    :cond_4
    aget-byte v1, v1, v0

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v3, v1

    add-int/2addr v0, p1

    .line 442
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget p1, p1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v3
.end method

.method public readSleb128()I
    .locals 7

    .line 53
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 56
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 58
    aget-byte v3, v1, v0

    and-int/lit16 v4, v3, 0xff

    const/16 v5, 0x7f

    if-gt v4, v5, :cond_0

    shl-int/lit8 v4, v4, 0x19

    shr-int/lit8 v4, v4, 0x19

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v0, 0x2

    .line 62
    aget-byte v2, v1, v2

    and-int/lit16 v6, v2, 0xff

    and-int/2addr v3, v5

    and-int/2addr v2, v5

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v3, v2

    if-gt v6, v5, :cond_1

    shl-int/lit8 v3, v3, 0x12

    shr-int/lit8 v0, v3, 0x12

    :goto_0
    move v2, v4

    move v4, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v0, 0x3

    .line 67
    aget-byte v4, v1, v4

    and-int/lit16 v6, v4, 0xff

    and-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0xe

    or-int/2addr v3, v4

    if-gt v6, v5, :cond_2

    shl-int/lit8 v3, v3, 0xb

    shr-int/lit8 v4, v3, 0xb

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v0, 0x4

    .line 72
    aget-byte v2, v1, v2

    and-int/lit16 v6, v2, 0xff

    and-int/2addr v2, v5

    shl-int/lit8 v2, v2, 0x15

    or-int/2addr v3, v2

    if-gt v6, v5, :cond_3

    shl-int/lit8 v3, v3, 0x4

    shr-int/lit8 v0, v3, 0x4

    goto :goto_0

    :cond_3
    add-int/lit8 v2, v0, 0x5

    .line 77
    aget-byte v0, v1, v4

    and-int/lit16 v0, v0, 0xff

    if-gt v0, v5, :cond_4

    shl-int/lit8 v0, v0, 0x1c

    or-int v4, v3, v0

    .line 88
    :goto_1
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v4

    .line 79
    :cond_4
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 80
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid sleb128 integer encountered at offset 0x%x"

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public readSmallUint()I
    .locals 2

    .line 311
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 312
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x4

    .line 313
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readSmallUint(I)I
    .locals 0

    .line 377
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public readSmallUleb128()I
    .locals 1

    const/4 v0, 0x0

    .line 120
    invoke-direct {p0, v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUleb128(Z)I

    move-result p0

    return p0
.end method

.method public readString(I)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    .line 611
    new-array v0, v0, [I

    .line 612
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v2, v2, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v3, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v2, v3

    invoke-static {v1, v2, p1, v0}, Lorg/jf/util/Utf8Utils;->utf8BytesWithUtf16LengthToString([BII[I)Ljava/lang/String;

    move-result-object p1

    .line 614
    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    const/4 v2, 0x0

    aget v0, v0, v2

    add-int/2addr v1, v0

    iput v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-object p1
.end method

.method public readUbyte()I
    .locals 2

    .line 340
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 341
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 342
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readUbyte(I)I
    .locals 0

    .line 379
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    return p0
.end method

.method public readUshort()I
    .locals 2

    .line 329
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 330
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x2

    .line 331
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return v1
.end method

.method public readUshort(I)I
    .locals 0

    .line 378
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    return p0
.end method

.method public setOffset(I)V
    .locals 0

    .line 50
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method public skipByte()V
    .locals 1

    .line 374
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method

.method public skipUleb128()V
    .locals 4

    .line 285
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    add-int/2addr v0, v1

    .line 287
    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget-object v1, v1, Lorg/jf/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 v2, v0, 0x1

    .line 289
    aget-byte v3, v1, v0

    if-gez v3, :cond_1

    add-int/lit8 v3, v0, 0x2

    .line 291
    aget-byte v2, v1, v2

    if-gez v2, :cond_0

    add-int/lit8 v2, v0, 0x3

    .line 293
    aget-byte v3, v1, v3

    if-gez v3, :cond_1

    add-int/lit8 v3, v0, 0x4

    .line 295
    aget-byte v2, v1, v2

    if-gez v2, :cond_0

    add-int/lit8 v2, v0, 0x5

    .line 297
    aget-byte v0, v1, v3

    if-gez v0, :cond_1

    .line 299
    new-instance v0, Lorg/jf/util/ExceptionWithContext;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    .line 300
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Invalid uleb128 integer encountered at offset 0x%x"

    invoke-direct {v0, v1, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_0
    move v2, v3

    .line 307
    :cond_1
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->dexBuf:Lorg/jf/dexlib2/dexbacked/DexBuffer;

    iget v0, v0, Lorg/jf/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/jf/dexlib2/dexbacked/DexReader;->offset:I

    return-void
.end method
