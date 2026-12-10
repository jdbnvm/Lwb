.class public Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;
.super Ljava/nio/charset/CharsetDecoder;
.source "ThreeByteCharsetDecoder.java"


# static fields
.field public static final INSTANCE:Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->INSTANCE:Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 28
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, v1, v1}, Ljava/nio/charset/CharsetDecoder;-><init>(Ljava/nio/charset/Charset;FF)V

    return-void
.end method

.method private decodeArrayLoop(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;
    .locals 11

    .line 35
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    .line 36
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v0, v1

    .line 37
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    add-int v5, v1, v2

    .line 38
    invoke-virtual {p2}, Ljava/nio/CharBuffer;->array()[C

    move-result-object v1

    .line 39
    invoke-virtual {p2}, Ljava/nio/CharBuffer;->arrayOffset()I

    move-result v2

    invoke-virtual {p2}, Ljava/nio/CharBuffer;->position()I

    move-result v3

    add-int/2addr v2, v3

    .line 40
    invoke-virtual {p2}, Ljava/nio/CharBuffer;->arrayOffset()I

    move-result v3

    invoke-virtual {p2}, Ljava/nio/CharBuffer;->limit()I

    move-result v4

    add-int/2addr v3, v4

    sub-int v4, v5, v0

    sub-int v6, v3, v2

    if-ge v6, v4, :cond_0

    move v4, v6

    :cond_0
    add-int/2addr v4, v2

    :goto_0
    if-ge v2, v4, :cond_1

    .line 49
    aget-byte v6, p0, v0

    if-ltz v6, :cond_1

    add-int/lit8 v7, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    int-to-char v6, v6

    .line 50
    aput-char v6, v1, v2

    move v2, v7

    goto :goto_0

    :cond_1
    move v4, v0

    move v7, v2

    :goto_1
    if-ge v4, v5, :cond_b

    .line 54
    aget-byte v0, p0, v4

    if-gez v0, :cond_9

    shr-int/lit8 v2, v0, 0x5

    const/4 v6, -0x2

    if-ne v2, v6, :cond_4

    and-int/lit8 v2, v0, 0x1e

    if-eqz v2, :cond_4

    sub-int v2, v5, v4

    const/4 v6, 0x2

    if-lt v2, v6, :cond_3

    if-ge v7, v3, :cond_3

    add-int/lit8 v2, v4, 0x1

    .line 60
    aget-byte v2, p0, v2

    .line 61
    invoke-static {v2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isNotContinuation(I)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 62
    invoke-static {p1, v4, p2, v7}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformedForLength(Ljava/nio/ByteBuffer;ILjava/nio/CharBuffer;I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v6, v7, 0x1

    shl-int/lit8 v0, v0, 0x6

    xor-int/2addr v0, v2

    xor-int/lit16 v0, v0, 0xf80

    int-to-char v0, v0

    .line 64
    aput-char v0, v1, v7

    add-int/lit8 v4, v4, 0x2

    move v7, v3

    move-object v3, p1

    move p1, v7

    move v7, v6

    move-object v6, p2

    goto/16 :goto_2

    :cond_3
    const/4 v8, 0x2

    move-object v3, p1

    move-object v6, p2

    .line 58
    invoke-static/range {v3 .. v8}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;IILjava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_4
    move v10, v3

    move-object v3, p1

    move p1, v10

    move v10, v6

    move-object v6, p2

    move p2, v10

    shr-int/lit8 v2, v0, 0x4

    const/4 v8, 0x1

    if-eq v2, p2, :cond_5

    .line 68
    invoke-static {v3, v4, v6, v7, v8}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformed(Ljava/nio/ByteBuffer;ILjava/nio/CharBuffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_5
    sub-int p2, v5, v4

    const/4 v2, 0x3

    if-lt p2, v2, :cond_7

    if-ge v7, p1, :cond_7

    add-int/lit8 p2, v4, 0x1

    .line 80
    aget-byte p2, p0, p2

    add-int/lit8 v8, v4, 0x2

    .line 81
    aget-byte v8, p0, v8

    .line 82
    invoke-static {v0, p2, v8}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isMalformed3(III)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 83
    invoke-static {v3, v4, v6, v7, v2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformed(Ljava/nio/ByteBuffer;ILjava/nio/CharBuffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_6
    add-int/lit8 v2, v7, 0x1

    shl-int/lit8 v0, v0, 0xc

    shl-int/lit8 p2, p2, 0x6

    xor-int/2addr v0, p2

    xor-int/2addr v0, v8

    const p2, -0x1e080

    xor-int/2addr v0, p2

    int-to-char p2, v0

    .line 86
    aput-char p2, v1, v7

    add-int/lit8 v4, v4, 0x3

    move v7, v2

    goto :goto_2

    :cond_7
    if-le p2, v8, :cond_8

    add-int/lit8 p1, v4, 0x1

    .line 73
    aget-byte p0, p0, p1

    invoke-static {v0, p0}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isMalformed3_2(II)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 74
    invoke-static {v3, v4, v6, v7}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformedForLength(Ljava/nio/ByteBuffer;ILjava/nio/CharBuffer;I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_8
    const/4 v8, 0x3

    .line 77
    invoke-static/range {v3 .. v8}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;IILjava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_9
    move v6, v3

    move-object v3, p1

    move p1, v6

    move-object v6, p2

    if-lt v7, p1, :cond_a

    const/4 v8, 0x1

    .line 91
    invoke-static/range {v3 .. v8}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;IILjava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_a
    add-int/lit8 p2, v7, 0x1

    int-to-char v0, v0

    .line 94
    aput-char v0, v1, v7

    add-int/lit8 v4, v4, 0x1

    move v7, p2

    :goto_2
    move-object p2, v3

    move v3, p1

    move-object p1, p2

    move-object p2, v6

    goto/16 :goto_1

    :cond_b
    move-object v3, p1

    move-object v6, p2

    const/4 v8, 0x0

    .line 99
    invoke-static/range {v3 .. v8}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;IILjava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0
.end method

.method private decodeBufferLoop(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;
    .locals 6

    .line 102
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    .line 103
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    :goto_0
    if-ge p0, v0, :cond_9

    .line 106
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/4 v2, 0x1

    if-gez v1, :cond_7

    shr-int/lit8 v3, v1, 0x5

    const/4 v4, -0x2

    if-ne v3, v4, :cond_2

    and-int/lit8 v3, v1, 0x1e

    if-eqz v3, :cond_2

    sub-int v3, v0, p0

    const/4 v4, 0x2

    if-lt v3, v4, :cond_1

    .line 109
    invoke-virtual {p2}, Ljava/nio/CharBuffer;->remaining()I

    move-result v3

    if-lt v3, v2, :cond_1

    .line 112
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 113
    invoke-static {v2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isNotContinuation(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 114
    invoke-static {p1, p0}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformedForLength(Ljava/nio/ByteBuffer;I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_0
    shl-int/lit8 v1, v1, 0x6

    xor-int/2addr v1, v2

    xor-int/lit16 v1, v1, 0xf80

    int-to-char v1, v1

    .line 116
    invoke-virtual {p2, v1}, Ljava/nio/CharBuffer;->put(C)Ljava/nio/CharBuffer;

    add-int/lit8 p0, p0, 0x2

    goto :goto_0

    .line 110
    :cond_1
    invoke-static {p1, p0, v4}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_2
    shr-int/lit8 v3, v1, 0x4

    if-eq v3, v4, :cond_3

    .line 120
    invoke-static {p1, p0, v2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformed(Ljava/nio/ByteBuffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_3
    sub-int v3, v0, p0

    const/4 v4, 0x3

    if-lt v3, v4, :cond_5

    .line 124
    invoke-virtual {p2}, Ljava/nio/CharBuffer;->remaining()I

    move-result v5

    if-lt v5, v2, :cond_5

    .line 132
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 133
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    .line 134
    invoke-static {v1, v2, v3}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isMalformed3(III)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 135
    invoke-static {p1, p0, v4}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformed(Ljava/nio/ByteBuffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_4
    shl-int/lit8 v1, v1, 0xc

    shl-int/lit8 v2, v2, 0x6

    xor-int/2addr v1, v2

    xor-int/2addr v1, v3

    const v2, -0x1e080

    xor-int/2addr v1, v2

    int-to-char v1, v1

    .line 138
    invoke-virtual {p2, v1}, Ljava/nio/CharBuffer;->put(C)Ljava/nio/CharBuffer;

    add-int/lit8 p0, p0, 0x3

    goto :goto_0

    :cond_5
    if-le v3, v2, :cond_6

    .line 125
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    invoke-static {v1, p2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isMalformed3_2(II)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 126
    invoke-static {p1, p0}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformedForLength(Ljava/nio/ByteBuffer;I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    .line 129
    :cond_6
    invoke-static {p1, p0, v4}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    .line 142
    :cond_7
    invoke-virtual {p2}, Ljava/nio/CharBuffer;->remaining()I

    move-result v3

    if-ge v3, v2, :cond_8

    .line 143
    invoke-static {p1, p0, v2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_8
    int-to-char v1, v1

    .line 146
    invoke-virtual {p2, v1}, Ljava/nio/CharBuffer;->put(C)Ljava/nio/CharBuffer;

    add-int/lit8 p0, p0, 0x1

    goto/16 :goto_0

    :cond_9
    const/4 p2, 0x0

    .line 150
    invoke-static {p1, p0, p2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->xFlow(Ljava/nio/Buffer;II)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0
.end method

.method private static isMalformed3(III)Z
    .locals 2

    const/16 v0, -0x20

    const/16 v1, 0x80

    if-ne p0, v0, :cond_0

    and-int/lit16 p0, p1, 0xe0

    if-eq p0, v1, :cond_1

    :cond_0
    and-int/lit16 p1, p1, 0xc0

    if-ne p1, v1, :cond_1

    and-int/lit16 p2, p2, 0xc0

    if-ne p2, v1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static isMalformed3_2(II)Z
    .locals 2

    const/16 v0, -0x20

    const/16 v1, 0x80

    if-ne p0, v0, :cond_0

    and-int/lit16 p0, p1, 0xe0

    if-eq p0, v1, :cond_1

    :cond_0
    and-int/lit16 p1, p1, 0xc0

    if-eq p1, v1, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static isNotContinuation(I)Z
    .locals 1

    and-int/lit16 p0, p0, 0xc0

    const/16 v0, 0x80

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static malformed(Ljava/nio/ByteBuffer;II)Ljava/nio/charset/CoderResult;
    .locals 0

    .line 201
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 202
    invoke-static {p0, p2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformedN(Ljava/nio/ByteBuffer;I)Ljava/nio/charset/CoderResult;

    move-result-object p2

    .line 203
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object p2
.end method

.method private static malformed(Ljava/nio/ByteBuffer;ILjava/nio/CharBuffer;II)Ljava/nio/charset/CoderResult;
    .locals 1

    .line 195
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 196
    invoke-static {p0, p4}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->malformedN(Ljava/nio/ByteBuffer;I)Ljava/nio/charset/CoderResult;

    move-result-object p4

    .line 197
    invoke-static {p0, p1, p2, p3}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->updatePositions(Ljava/nio/Buffer;ILjava/nio/Buffer;I)V

    return-object p4
.end method

.method private static malformedForLength(Ljava/nio/ByteBuffer;I)Ljava/nio/charset/CoderResult;
    .locals 0

    .line 211
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p0, 0x1

    .line 212
    invoke-static {p0}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0
.end method

.method private static malformedForLength(Ljava/nio/ByteBuffer;ILjava/nio/CharBuffer;I)Ljava/nio/charset/CoderResult;
    .locals 0

    .line 207
    invoke-static {p0, p1, p2, p3}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->updatePositions(Ljava/nio/Buffer;ILjava/nio/Buffer;I)V

    const/4 p0, 0x1

    .line 208
    invoke-static {p0}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0
.end method

.method private static malformedN(Ljava/nio/ByteBuffer;I)Ljava/nio/charset/CoderResult;
    .locals 9

    const/4 v0, 0x1

    if-eq p1, v0, :cond_8

    const/4 v1, 0x2

    if-eq p1, v1, :cond_8

    const/16 v2, 0x80

    const/4 v3, 0x3

    if-eq p1, v3, :cond_5

    const/4 v4, 0x4

    if-eq p1, v4, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 178
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    .line 179
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v5, v4, 0xff

    const/16 v6, 0xf4

    if-gt p1, v6, :cond_4

    const/16 v7, 0xf0

    if-ne p1, v7, :cond_1

    const/16 v8, 0x90

    if-lt v5, v8, :cond_4

    const/16 v8, 0xbf

    if-gt v5, v8, :cond_4

    :cond_1
    if-ne p1, v6, :cond_2

    and-int/2addr v4, v7

    if-ne v4, v2, :cond_4

    .line 183
    :cond_2
    invoke-static {v5}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isNotContinuation(I)Z

    move-result p1

    if-nez p1, :cond_4

    .line 184
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isNotContinuation(I)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 185
    invoke-static {v1}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    .line 187
    :cond_3
    invoke-static {v3}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    .line 189
    :cond_4
    invoke-static {v0}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    .line 174
    :cond_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    .line 175
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    const/16 v3, -0x20

    if-ne p1, v3, :cond_6

    and-int/lit16 p1, p0, 0xe0

    if-eq p1, v2, :cond_7

    .line 176
    :cond_6
    invoke-static {p0}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->isNotContinuation(I)Z

    move-result p0

    if-nez p0, :cond_7

    move v0, v1

    :cond_7
    invoke-static {v0}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    .line 172
    :cond_8
    invoke-static {v0}, Ljava/nio/charset/CoderResult;->malformedForLength(I)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0
.end method

.method private static updatePositions(Ljava/nio/Buffer;ILjava/nio/Buffer;I)V
    .locals 1

    .line 154
    invoke-virtual {p0}, Ljava/nio/Buffer;->arrayOffset()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 155
    invoke-virtual {p2}, Ljava/nio/Buffer;->arrayOffset()I

    move-result p0

    sub-int/2addr p3, p0

    invoke-virtual {p2, p3}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method private static xFlow(Ljava/nio/Buffer;II)Ljava/nio/charset/CoderResult;
    .locals 0

    .line 219
    invoke-virtual {p0, p1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    if-eqz p2, :cond_0

    .line 220
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p0

    if-lt p0, p2, :cond_0

    sget-object p0, Ljava/nio/charset/CoderResult;->OVERFLOW:Ljava/nio/charset/CoderResult;

    return-object p0

    :cond_0
    sget-object p0, Ljava/nio/charset/CoderResult;->UNDERFLOW:Ljava/nio/charset/CoderResult;

    return-object p0
.end method

.method private static xFlow(Ljava/nio/Buffer;IILjava/nio/Buffer;II)Ljava/nio/charset/CoderResult;
    .locals 0

    .line 215
    invoke-static {p0, p1, p3, p4}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->updatePositions(Ljava/nio/Buffer;ILjava/nio/Buffer;I)V

    if-eqz p5, :cond_0

    sub-int/2addr p2, p1

    if-lt p2, p5, :cond_0

    .line 216
    sget-object p0, Ljava/nio/charset/CoderResult;->OVERFLOW:Ljava/nio/charset/CoderResult;

    return-object p0

    :cond_0
    sget-object p0, Ljava/nio/charset/CoderResult;->UNDERFLOW:Ljava/nio/charset/CoderResult;

    return-object p0
.end method


# virtual methods
.method protected decodeLoop(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;
    .locals 1

    .line 32
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/nio/CharBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->decodeArrayLoop(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->decodeBufferLoop(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object p0

    return-object p0
.end method
