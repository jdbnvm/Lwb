.class public Lcom/reandroid/arsc/item/StringItem;
.super Lcom/reandroid/arsc/item/StringBlock;
.source "StringItem.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/StringBlock;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/item/StringItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final DECODER_3B:Ljava/nio/charset/CharsetDecoder;

.field public static final NAME_string:Ljava/lang/String;

.field public static final NAME_style:Ljava/lang/String;

.field private static final NON_STYLE_INDEX:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final UTF16LE_DECODER:Ljava/nio/charset/CharsetDecoder;


# instance fields
.field private mReferencedSet:Ljava/lang/Object;

.field private mStyleItem:Lcom/reandroid/arsc/item/StyleItem;

.field private mUtf8:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 597
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StringItem;->UTF16LE_DECODER:Ljava/nio/charset/CharsetDecoder;

    .line 598
    sget-object v0, Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;->INSTANCE:Lcom/reandroid/arsc/coder/ThreeByteCharsetDecoder;

    sput-object v0, Lcom/reandroid/arsc/item/StringItem;->DECODER_3B:Ljava/nio/charset/CharsetDecoder;

    .line 600
    const-string v0, "string"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StringItem;->NAME_string:Ljava/lang/String;

    .line 601
    const-string v0, "style"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/item/StringItem;->NAME_style:Ljava/lang/String;

    .line 603
    new-instance v0, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/StringItem;->NON_STYLE_INDEX:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/reandroid/arsc/item/StringBlock;-><init>()V

    .line 50
    iput-boolean p1, p0, Lcom/reandroid/arsc/item/StringItem;->mUtf8:Z

    return-void
.end method

.method private static addBytes([B[B[B)[B
    .locals 3

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 573
    array-length v1, p0

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-eqz p1, :cond_2

    .line 576
    array-length v2, p1

    add-int/2addr v1, v2

    :cond_2
    if-eqz p2, :cond_3

    .line 579
    array-length v2, p2

    add-int/2addr v1, v2

    .line 581
    :cond_3
    new-array v1, v1, [B

    if-eqz p0, :cond_4

    .line 584
    array-length v2, p0

    .line 585
    invoke-static {p0, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_4
    move v2, v0

    :goto_1
    if-eqz p1, :cond_5

    .line 588
    array-length p0, p1

    invoke-static {p1, v0, v1, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 589
    array-length p0, p1

    add-int/2addr v2, p0

    :cond_5
    if-eqz p2, :cond_6

    .line 592
    array-length p0, p2

    invoke-static {p2, v0, v1, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_6
    return-object v1
.end method

.method private clearStyle()V
    .locals 0

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 352
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->clearStyle()V

    :cond_0
    return-void
.end method

.method private decodeString([BZ)Ljava/lang/String;
    .locals 6

    .line 270
    invoke-static {p1}, Lcom/reandroid/arsc/item/StringItem;->isNullBytes([B)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 271
    array-length p0, p1

    if-eqz p0, :cond_0

    .line 274
    const-string p0, ""

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    :cond_1
    if-eqz p2, :cond_2

    .line 278
    invoke-static {p1}, Lcom/reandroid/arsc/item/StringItem;->decodeUtf8StringByteLength([B)[I

    move-result-object v0

    .line 284
    sget-object v1, Lcom/reandroid/arsc/item/StringItem;->UTF8_DECODER:Ljava/nio/charset/CharsetDecoder;

    goto :goto_0

    .line 280
    :cond_2
    invoke-static {p1}, Lcom/reandroid/arsc/item/StringItem;->decodeUtf16StringByteLength([B)[I

    move-result-object v0

    .line 286
    sget-object v1, Lcom/reandroid/arsc/item/StringItem;->UTF16LE_DECODER:Ljava/nio/charset/CharsetDecoder;

    :goto_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 289
    :try_start_0
    aget v4, v0, v3

    aget v5, v0, v2

    invoke-static {p1, v4, v5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 290
    invoke-virtual {v1, v4}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    if-eqz p2, :cond_3

    .line 293
    aget p2, v0, v3

    aget v0, v0, v2

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/arsc/item/StringItem;->tryThreeByteDecoder([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 295
    :cond_3
    new-instance p0, Ljava/lang/String;

    aget p2, v0, v3

    aget v0, v0, v2

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, p2, v0, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p0
.end method

.method private static decodeUtf16StringByteLength([B)[I
    .locals 4

    const/4 v0, 0x1

    .line 485
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    const/4 v2, 0x0

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v1, v2

    const v2, 0x8000

    and-int/2addr v2, v1

    const/4 v3, 0x2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    .line 487
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    .line 488
    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 v1, v1, 0x7fff

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v2, p0

    add-int/2addr v1, v2

    const/4 p0, 0x4

    shl-int/2addr v1, v0

    .line 490
    filled-new-array {p0, v1}, [I

    move-result-object p0

    return-object p0

    :cond_0
    shl-int/2addr v1, v0

    .line 493
    filled-new-array {v3, v1}, [I

    move-result-object p0

    return-object p0
.end method

.method private static decodeUtf8StringByteLength([B)[I
    .locals 5

    const/4 v0, 0x0

    .line 464
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0x80

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 471
    :goto_0
    aget-byte v2, p0, v0

    add-int/lit8 v3, v0, 0x1

    and-int/lit16 v4, v2, 0x80

    if-eqz v4, :cond_1

    .line 474
    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    and-int/lit8 v2, v2, 0x7f

    shl-int/lit8 v2, v2, 0x8

    add-int/2addr v2, p0

    add-int/lit8 v3, v0, 0x2

    .line 482
    :cond_1
    filled-new-array {v3, v2}, [I

    move-result-object p0

    return-object p0
.end method

.method private static encodeUtf16ToBytes(Ljava/lang/String;)[B
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 544
    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/item/StringItem;->getUtf16Bytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 545
    array-length v0, p0

    const/4 v1, 0x2

    .line 546
    div-int/2addr v0, v1

    and-int/lit16 v2, v0, -0x8000

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    .line 548
    new-array v2, v2, [B

    and-int/lit16 v3, v0, 0xff

    sub-int/2addr v0, v3

    const v4, 0xff00

    and-int v5, v0, v4

    sub-int/2addr v0, v5

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    const/4 v6, 0x3

    .line 552
    aput-byte v5, v2, v6

    int-to-byte v3, v3

    .line 553
    aput-byte v3, v2, v1

    and-int/lit16 v3, v0, 0xff

    and-int/2addr v0, v4

    shr-int/lit8 v0, v0, 0x8

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    const/4 v4, 0x1

    .line 556
    aput-byte v0, v2, v4

    const/4 v0, 0x0

    int-to-byte v3, v3

    .line 557
    aput-byte v3, v2, v0

    goto :goto_0

    .line 559
    :cond_1
    new-instance v2, Lcom/reandroid/arsc/item/ShortItem;

    int-to-short v0, v0

    invoke-direct {v2, v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    invoke-virtual {v2}, Lcom/reandroid/arsc/item/ShortItem;->getBytesInternal()[B

    move-result-object v2

    .line 561
    :goto_0
    new-array v0, v1, [B

    invoke-static {v2, p0, v0}, Lcom/reandroid/arsc/item/StringItem;->addBytes([B[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static encodeUtf8ToBytes(Ljava/lang/String;)[B
    .locals 8

    const/4 v0, 0x2

    .line 514
    new-array v1, v0, [B

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_1

    .line 516
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 517
    array-length v4, v1

    const v5, 0xff80

    and-int/2addr v5, v4

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    .line 519
    new-array v5, v5, [B

    and-int/lit16 v6, v4, 0xff

    sub-int/2addr v4, v6

    shr-int/lit8 v4, v4, 0x8

    const/4 v7, 0x3

    int-to-byte v6, v6

    .line 522
    aput-byte v6, v5, v7

    or-int/lit16 v4, v4, 0x80

    int-to-byte v4, v4

    .line 523
    aput-byte v4, v5, v0

    .line 524
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    and-int/lit16 v0, p0, 0xff

    sub-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x8

    int-to-byte v0, v0

    .line 527
    aput-byte v0, v5, v2

    or-int/lit16 p0, p0, 0x80

    int-to-byte p0, p0

    .line 528
    aput-byte p0, v5, v3

    move-object v0, v5

    goto :goto_0

    .line 530
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    int-to-short v4, v4

    invoke-direct {v0, v4}, Lcom/reandroid/arsc/item/ShortItem;-><init>(S)V

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/ShortItem;->getBytesInternal()[B

    move-result-object v0

    .line 531
    aget-byte v4, v0, v3

    aput-byte v4, v0, v2

    .line 532
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    int-to-byte p0, p0

    aput-byte p0, v0, v3

    :goto_0
    move-object p0, v1

    move-object v1, v0

    goto :goto_1

    .line 535
    :cond_1
    new-array p0, v3, [B

    .line 537
    :goto_1
    new-array v0, v2, [B

    invoke-static {v1, p0, v0}, Lcom/reandroid/arsc/item/StringItem;->addBytes([B[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method static getUtf16Bytes(Ljava/lang/String;)[B
    .locals 1

    .line 564
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method static isNullBytes([B)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 499
    :cond_0
    array-length v1, p0

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    return v0

    :cond_1
    :goto_0
    if-ge v2, v1, :cond_3

    .line 504
    aget-byte v3, p0, v2

    if-eqz v3, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private isTransferable(Lcom/reandroid/arsc/item/ReferenceItem;)Z
    .locals 0

    .line 372
    instance-of p0, p1, Lcom/reandroid/arsc/item/WeakStringReference;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$getUsers$0(Ljava/lang/Class;Ljava/util/function/Predicate;Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 66
    invoke-interface {p2, p0}, Lcom/reandroid/arsc/item/ReferenceItem;->getReferredParent(Ljava/lang/Class;)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 67
    invoke-interface {p1, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$static$1(Ljava/lang/Object;)Z
    .locals 0

    .line 604
    instance-of p0, p0, Lcom/reandroid/arsc/item/StyleItem$StyleIndexReference;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private reUpdateReferences(I)V
    .locals 1

    .line 108
    iget-object p0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->clonedIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 109
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ReferenceItem;

    .line 111
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/ReferenceItem;->set(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private tryThreeByteDecoder([BII)Ljava/lang/String;
    .locals 1

    .line 300
    :try_start_0
    invoke-static {p1, p2, p3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 301
    sget-object v0, Lcom/reandroid/arsc/item/StringItem;->DECODER_3B:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v0, p0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    .line 302
    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 304
    :catch_0
    new-instance p0, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, p2, p3, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p0
.end method


# virtual methods
.method public addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 100
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/reandroid/utils/HashSetStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    .line 102
    invoke-interface {p1}, Lcom/reandroid/arsc/item/ReferenceItem;->get()I

    move-result v0

    if-eq v0, p0, :cond_0

    .line 103
    invoke-interface {p1, p0}, Lcom/reandroid/arsc/item/ReferenceItem;->set(I)V

    :cond_0
    return-void
.end method

.method calculateReadLength(Lcom/reandroid/arsc/io/BlockReader;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 243
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result p0

    return p0

    .line 245
    :cond_0
    new-array v0, v1, [B

    .line 246
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    const/4 v1, -0x4

    .line 247
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->isUtf8()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 250
    invoke-static {v0}, Lcom/reandroid/arsc/item/StringItem;->decodeUtf8StringByteLength([B)[I

    move-result-object p1

    goto :goto_0

    .line 252
    :cond_1
    invoke-static {v0}, Lcom/reandroid/arsc/item/StringItem;->decodeUtf16StringByteLength([B)[I

    move-result-object p1

    .line 254
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->isUtf8()Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    move p0, v0

    goto :goto_1

    :cond_2
    const/4 p0, 0x2

    :goto_1
    const/4 v1, 0x0

    .line 255
    aget v1, p1, v1

    aget p1, p1, v0

    add-int/2addr v1, p1

    add-int/2addr v1, p0

    return v1
.end method

.method canMerge(Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 391
    const-class v1, Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/StringItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/base/Block;

    .line 392
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/item/StringItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/base/Block;

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public clearReferences()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {v0}, Lcom/reandroid/utils/HashSetStore;->clear(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    return-void
.end method

.method public compareReferences(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 0

    .line 434
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getReferencesSize()I

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getReferencesSize()I

    move-result p0

    invoke-static {p1, p0}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public compareStringValue(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 2

    .line 427
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->hasStyle()Z

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->hasStyle()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    if-eqz v0, :cond_0

    return v0

    .line 431
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lcom/reandroid/arsc/item/StringItem;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 420
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->compareStringValue(Lcom/reandroid/arsc/item/StringItem;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 424
    :cond_2
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->compareReferences(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 42
    check-cast p1, Lcom/reandroid/arsc/item/StringItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->compareTo(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p0

    return p0
.end method

.method protected decodeString([B)Ljava/lang/String;
    .locals 1

    .line 259
    iget-boolean v0, p0, Lcom/reandroid/arsc/item/StringItem;->mUtf8:Z

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/item/StringItem;->decodeString([BZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected encodeString(Ljava/lang/String;)[B
    .locals 0

    .line 263
    iget-boolean p0, p0, Lcom/reandroid/arsc/item/StringItem;->mUtf8:Z

    if-eqz p0, :cond_0

    .line 264
    invoke-static {p1}, Lcom/reandroid/arsc/item/StringItem;->encodeUtf8ToBytes(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0

    .line 266
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/item/StringItem;->encodeUtf16ToBytes(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method ensureStringLinkUnlocked()V
    .locals 1

    .line 93
    const-class v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/pool/StringPool;

    if-eqz p0, :cond_0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    :cond_0
    return-void
.end method

.method public equalsValue(Lcom/reandroid/xml/StyleDocument;)Z
    .locals 1

    if-nez p1, :cond_0

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->isNull()Z

    move-result p0

    return p0

    .line 399
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->hasStyle()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 400
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/StyleDocument;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 401
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->hasElements()Z

    move-result v0

    if-nez v0, :cond_2

    .line 402
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public equalsValue(Ljava/lang/String;)Z
    .locals 0

    if-nez p1, :cond_0

    .line 408
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->isNull()Z

    move-result p0

    return p0

    .line 410
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 42
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 0

    .line 447
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->set(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public getHtml()Ljava/lang/String;
    .locals 2

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 159
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x0

    .line 163
    invoke-virtual {p0, v0, v1, v1}, Lcom/reandroid/arsc/item/StyleItem;->applyStyle(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;
    .locals 1

    .line 318
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 320
    const-class v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/StringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StyleItemList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/StyleItem;

    .line 321
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->linkStyleItemInternal(Lcom/reandroid/arsc/item/StyleItem;)V

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getReferences()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/ReferenceItem;",
            ">;"
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->ensureStringLinkUnlocked()V

    .line 90
    iget-object p0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->iterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getReferencesSize()I
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->size(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getStyle()Lcom/reandroid/arsc/item/StyleItem;
    .locals 0

    .line 315
    iget-object p0, p0, Lcom/reandroid/arsc/item/StringItem;->mStyleItem:Lcom/reandroid/arsc/item/StyleItem;

    return-object p0
.end method

.method public getStyleDocument()Lcom/reandroid/xml/StyleDocument;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->hasStyle()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/StyleItem;->build(Ljava/lang/String;)Lcom/reandroid/xml/StyleDocument;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getUsers(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 61
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/StringItem;->getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getUsers(Ljava/lang/Class;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getReferences()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Class;Ljava/util/function/Predicate;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getXml()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 166
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->getXml(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getXml(Z)Ljava/lang/String;
    .locals 2

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 173
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x1

    .line 177
    invoke-virtual {p0, v0, v1, p1}, Lcom/reandroid/arsc/item/StyleItem;->applyStyle(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasReference()Z
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->ensureStringLinkUnlocked()V

    .line 83
    iget-object p0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    sget-object v0, Lcom/reandroid/arsc/item/StringItem;->NON_STYLE_INDEX:Ljava/util/function/Predicate;

    invoke-static {p0, v0}, Lcom/reandroid/utils/HashSetStore;->containsIf(Ljava/lang/Object;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public hasStyle()Z
    .locals 0

    .line 308
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 310
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->hasSpans()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isUtf8()Z
    .locals 0

    .line 222
    iget-boolean p0, p0, Lcom/reandroid/arsc/item/StringItem;->mUtf8:Z

    return p0
.end method

.method public linkStyleItemInternal(Lcom/reandroid/arsc/item/StyleItem;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 330
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mStyleItem:Lcom/reandroid/arsc/item/StyleItem;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 336
    iput-object p1, p0, Lcom/reandroid/arsc/item/StringItem;->mStyleItem:Lcom/reandroid/arsc/item/StyleItem;

    .line 337
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/StyleItem;->setStringItemInternal(Lcom/reandroid/arsc/item/StringItem;)V

    return-void

    .line 334
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Style item is already linked"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 328
    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Can not link null style item"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public merge(Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 2

    .line 375
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->canMerge(Lcom/reandroid/arsc/item/StringItem;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 378
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/item/StringItem;->clearStyle()V

    .line 379
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/StringItem;->set(Ljava/lang/String;Z)V

    .line 380
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 381
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StyleItem;->hasSpans()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 382
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StyleItem;->merge(Lcom/reandroid/arsc/item/StyleItem;)V

    :cond_1
    const/4 p1, 0x0

    .line 384
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/StringItem;->onStringChanged(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onIndexChanged(II)V
    .locals 0

    .line 120
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/item/StringItem;->reUpdateReferences(I)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    return-void

    .line 237
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->calculateReadLength(Lcom/reandroid/arsc/io/BlockReader;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/StringItem;->setBytesLength(IZ)V

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getBytesInternal()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->readFully([B)I

    .line 239
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->onBytesChanged()V

    return-void
.end method

.method public onRemoved()V
    .locals 1

    .line 115
    invoke-direct {p0}, Lcom/reandroid/arsc/item/StringItem;->clearStyle()V

    const/4 v0, 0x0

    .line 116
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method protected onStringChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 125
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/item/StringBlock;->onStringChanged(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    const-class p2, Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/item/StringItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/list/StringItemList;

    if-eqz p2, :cond_0

    .line 128
    invoke-virtual {p2, p1, p0}, Lcom/reandroid/arsc/list/StringItemList;->onStringChanged(Ljava/lang/String;Lcom/reandroid/arsc/item/StringItem;)V

    :cond_0
    return-void
.end method

.method public removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/reandroid/utils/HashSetStore;->remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    return-void
.end method

.method public serializeAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 150
    const-string p0, ""

    .line 152
    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p2, p3, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public serializeText(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/item/StringItem;->serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V

    return-void
.end method

.method public serializeText(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 141
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeDecodedValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 143
    :cond_1
    invoke-static {p0}, Lcom/reandroid/arsc/coder/XmlSanitizer;->escapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 145
    :goto_0
    invoke-interface {p1, p0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public set(Lcom/reandroid/json/JSONObject;)V
    .locals 3

    .line 206
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->countBytes()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 210
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/item/StringItem;->clearStyle()V

    .line 211
    sget-object v1, Lcom/reandroid/arsc/item/StringItem;->NAME_string:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/arsc/item/StringItem;->set(Ljava/lang/String;Z)V

    .line 212
    sget-object v1, Lcom/reandroid/arsc/item/StringItem;->NAME_style:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object v1

    .line 215
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/StyleItem;->fromJson(Lcom/reandroid/json/JSONObject;)V

    .line 217
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p1

    .line 218
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/StringItem;->onStringChanged(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public set(Lcom/reandroid/xml/StyleDocument;)V
    .locals 3

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->countBytes()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 196
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/item/StringItem;->clearStyle()V

    .line 197
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getStyledString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/arsc/item/StringItem;->set(Ljava/lang/String;Z)V

    .line 198
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->hasElements()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getOrCreateStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object v1

    .line 200
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/item/StyleItem;->parse(Lcom/reandroid/xml/StyleDocument;)V

    .line 202
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object p1

    .line 203
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/StringItem;->onStringChanged(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public set(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 182
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/StringItem;->setNull(Z)V

    if-eqz v0, :cond_1

    .line 184
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 186
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StyleItem;->clearStyle()V

    .line 189
    :cond_1
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/StringBlock;->set(Ljava/lang/String;)V

    return-void
.end method

.method public setUtf8(Z)V
    .locals 1

    .line 225
    iget-boolean v0, p0, Lcom/reandroid/arsc/item/StringItem;->mUtf8:Z

    if-eq p1, v0, :cond_0

    .line 226
    iput-boolean p1, p0, Lcom/reandroid/arsc/item/StringItem;->mUtf8:Z

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->countBytes()I

    move-result p1

    if-eqz p1, :cond_0

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->writeStringBytes(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 438
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 439
    sget-object v1, Lcom/reandroid/arsc/item/StringItem;->NAME_string:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->get()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 440
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->hasStyle()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 441
    sget-object v1, Lcom/reandroid/arsc/item/StringItem;->NAME_style:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getStyle()Lcom/reandroid/arsc/item/StyleItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StyleItem;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 451
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 453
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": NULL"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 455
    :cond_0
    const-class v1, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/StringItem;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/pool/StringPool;

    if-eqz v1, :cond_1

    .line 456
    invoke-virtual {v1}, Lcom/reandroid/arsc/pool/StringPool;->isStringLinkLocked()Z

    move-result v1

    if-nez v1, :cond_1

    .line 457
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": USED BY="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getReferencesSize()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "{"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 459
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transferReferences(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 3

    if-eq p1, p0, :cond_1

    if-eqz p1, :cond_1

    .line 356
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v0

    if-ltz v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v0

    if-ltz v0, :cond_1

    .line 362
    iget-object v0, p1, Lcom/reandroid/arsc/item/StringItem;->mReferencedSet:Ljava/lang/Object;

    invoke-static {v0}, Lcom/reandroid/utils/HashSetStore;->clonedIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 363
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 364
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/ReferenceItem;

    .line 365
    invoke-direct {p0, v1}, Lcom/reandroid/arsc/item/StringItem;->isTransferable(Lcom/reandroid/arsc/item/ReferenceItem;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 366
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    .line 367
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/StringItem;->addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public unlinkStyleItemInternal(Lcom/reandroid/arsc/item/StyleItem;)V
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mStyleItem:Lcom/reandroid/arsc/item/StyleItem;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-ne p1, v0, :cond_1

    const/4 v0, 0x0

    .line 346
    iput-object v0, p0, Lcom/reandroid/arsc/item/StringItem;->mStyleItem:Lcom/reandroid/arsc/item/StyleItem;

    .line 347
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/StyleItem;->setStringItemInternal(Lcom/reandroid/arsc/item/StringItem;)V

    return-void

    .line 344
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Wrong style item"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
