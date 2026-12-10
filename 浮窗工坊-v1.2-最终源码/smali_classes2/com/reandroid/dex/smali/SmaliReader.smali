.class public Lcom/reandroid/dex/smali/SmaliReader;
.super Ljava/lang/Object;
.source "SmaliReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;
    }
.end annotation


# instance fields
.field private final byteSource:Lcom/reandroid/common/ByteSource;

.field private internedItems:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation
.end field

.field private origin:Lcom/reandroid/common/Origin;

.field private position:I

.field private readerSetting:Lcom/reandroid/dex/smali/SmaliReaderSetting;


# direct methods
.method public constructor <init>(Lcom/reandroid/common/ByteSource;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliReader;->byteSource:Lcom/reandroid/common/ByteSource;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 47
    invoke-static {p1}, Lcom/reandroid/common/ByteSource;->of([B)Lcom/reandroid/common/ByteSource;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;-><init>(Lcom/reandroid/common/ByteSource;)V

    return-void
.end method

.method private static base10Digit(B)I
    .locals 2

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v1, 0x39

    if-gt p0, v1, :cond_0

    sub-int/2addr p0, v0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public static decodeEscapedString(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 611
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_3

    .line 613
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    const/16 v4, 0x75

    if-ne v5, v4, :cond_0

    add-int/lit8 v4, v3, 0x1

    .line 617
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/lit8 v5, v3, 0x2

    .line 618
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int/lit8 v7, v3, 0x3

    .line 619
    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    add-int/lit8 v3, v3, 0x4

    .line 620
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 616
    invoke-static {v4, v5, v7, v8}, Lcom/reandroid/dex/smali/SmaliReader;->decodeHex(CCCC)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 623
    :cond_0
    invoke-static {v5}, Lcom/reandroid/dex/smali/SmaliReader;->decodeSkippedChar(C)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    move v4, v2

    goto :goto_2

    :cond_1
    const/16 v7, 0x5c

    if-ne v5, v7, :cond_2

    move v4, v6

    goto :goto_2

    .line 632
    :cond_2
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/2addr v3, v6

    goto :goto_0

    .line 634
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static decodeFourHex(Lcom/reandroid/dex/smali/SmaliReader;)C
    .locals 2

    .line 599
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(B)I

    move-result v0

    shl-int/lit8 v0, v0, 0x4

    .line 601
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(B)I

    move-result v1

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x4

    .line 603
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(B)I

    move-result v1

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x4

    .line 605
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(B)I

    move-result p0

    or-int/2addr v0, p0

    int-to-char p0, v0

    return p0
.end method

.method private static decodeHex(CCCC)C
    .locals 0

    .line 637
    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result p0

    shl-int/lit8 p0, p0, 0x4

    .line 639
    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result p1

    or-int/2addr p0, p1

    shl-int/lit8 p0, p0, 0x4

    .line 641
    invoke-static {p2}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result p1

    or-int/2addr p0, p1

    shl-int/lit8 p0, p0, 0x4

    .line 643
    invoke-static {p3}, Lcom/reandroid/utils/HexUtil;->decodeHexChar(C)I

    move-result p1

    or-int/2addr p0, p1

    int-to-char p0, p0

    return p0
.end method

.method private static decodeSkipped(Lcom/reandroid/dex/smali/SmaliReader;C)C
    .locals 1

    const/16 v0, 0x75

    if-ne p1, v0, :cond_0

    .line 578
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->decodeFourHex(Lcom/reandroid/dex/smali/SmaliReader;)C

    move-result p0

    return p0

    .line 580
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliReader;->decodeSkippedChar(C)C

    move-result p0

    return p0
.end method

.method private static decodeSkippedChar(C)C
    .locals 1

    const/16 v0, 0x62

    if-eq p0, v0, :cond_4

    const/16 v0, 0x66

    if-eq p0, v0, :cond_3

    const/16 v0, 0x6e

    if-eq p0, v0, :cond_2

    const/16 v0, 0x72

    if-eq p0, v0, :cond_1

    const/16 v0, 0x74

    if-eq p0, v0, :cond_0

    return p0

    :cond_0
    const/16 p0, 0x9

    return p0

    :cond_1
    const/16 p0, 0xd

    return p0

    :cond_2
    const/16 p0, 0xa

    return p0

    :cond_3
    const/16 p0, 0xc

    return p0

    :cond_4
    const/16 p0, 0x8

    return p0
.end method

.method private equalsAt(I[B)Z
    .locals 5

    .line 389
    array-length v0, p2

    .line 390
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    sub-int/2addr v1, p1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return v2

    :cond_0
    move v1, v2

    :goto_0
    if-ge v1, v0, :cond_2

    .line 394
    aget-byte v3, p2, v1

    add-int v4, v1, p1

    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v4

    if-eq v3, v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static isLineEnd(B)Z
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x23

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isNumber(B)Z
    .locals 2

    const/16 v0, 0x30

    const/4 v1, 0x1

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_1

    return v1

    :cond_1
    const/16 v0, 0x41

    if-lt p0, v0, :cond_2

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_2

    return v1

    :cond_2
    const/16 v0, 0x2b

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_3

    const/4 p0, 0x0

    return p0

    :cond_3
    return v1
.end method

.method private isSimpleNameEnd(C)Z
    .locals 2

    const/16 p0, 0x24

    const/4 v0, 0x0

    if-eq p1, p0, :cond_1

    const/16 p0, 0x2b

    if-eq p1, p0, :cond_1

    const/16 p0, 0x2d

    if-eq p1, p0, :cond_1

    const/16 p0, 0x2f

    const/4 v1, 0x1

    if-le p1, p0, :cond_0

    const/16 p0, 0x3d

    if-eq p1, p0, :cond_0

    const/16 p0, 0x3a

    if-eq p1, p0, :cond_0

    const/16 p0, 0x3b

    if-eq p1, p0, :cond_0

    const/16 p0, 0x5b

    if-eq p1, p0, :cond_0

    const/16 p0, 0x5c

    if-eq p1, p0, :cond_0

    const/16 p0, 0x5d

    if-eq p1, p0, :cond_0

    const/16 p0, 0x5e

    if-eq p1, p0, :cond_0

    const/16 p0, 0x7b

    if-eq p1, p0, :cond_0

    const/16 p0, 0x7c

    if-eq p1, p0, :cond_0

    const/16 p0, 0x7d

    if-eq p1, p0, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    return v0
.end method

.method public static isSpace(B)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isWhiteSpace(B)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isWhiteSpaceOrComment(B)Z
    .locals 1

    .line 518
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->isWhiteSpace(B)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x23

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static of(Ljava/io/File;)Lcom/reandroid/dex/smali/SmaliReader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 652
    new-instance v0, Lcom/reandroid/dex/smali/SmaliReader;

    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->readFully(Ljava/io/File;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/smali/SmaliReader;-><init>([B)V

    .line 653
    invoke-static {p0}, Lcom/reandroid/common/Origin;->createNew(Ljava/lang/Object;)Lcom/reandroid/common/Origin;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/SmaliReader;->setOrigin(Lcom/reandroid/common/Origin;)V

    return-object v0
.end method

.method public static of(Ljava/io/InputStream;)Lcom/reandroid/dex/smali/SmaliReader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 657
    new-instance v0, Lcom/reandroid/dex/smali/SmaliReader;

    invoke-static {p0}, Lcom/reandroid/utils/io/IOUtil;->readFully(Ljava/io/InputStream;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/smali/SmaliReader;-><init>([B)V

    .line 658
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "<"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ">"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/common/Origin;->createNew(Ljava/lang/Object;)Lcom/reandroid/common/Origin;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/SmaliReader;->setOrigin(Lcom/reandroid/common/Origin;)V

    return-object v0
.end method

.method public static of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;
    .locals 2

    .line 647
    new-instance v0, Lcom/reandroid/dex/smali/SmaliReader;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/SmaliReader;-><init>([B)V

    .line 648
    const-string p0, "<text-source>"

    invoke-static {p0}, Lcom/reandroid/common/Origin;->createNew(Ljava/lang/Object;)Lcom/reandroid/common/Origin;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/SmaliReader;->setOrigin(Lcom/reandroid/common/Origin;)V

    return-object v0
.end method


# virtual methods
.method public available()I
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->byteSource:Lcom/reandroid/common/ByteSource;

    invoke-interface {v0}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v0

    iget p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->position:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public checkInterned(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 504
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->internedItems:Ljava/util/Set;

    if-nez v0, :cond_1

    .line 506
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 507
    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->internedItems:Ljava/util/Set;

    .line 509
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public finished()Z
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public get()B
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    return p0
.end method

.method public get(I)B
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->byteSource:Lcom/reandroid/common/ByteSource;

    invoke-interface {p0, p1}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result p0

    return p0
.end method

.method public getASCII(I)C
    .locals 0

    .line 93
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    return p0
.end method

.method public getBytes(I)[B
    .locals 4

    .line 265
    new-array v0, p1, [B

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    add-int v3, v1, v2

    .line 268
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getCurrentOrigin()Lcom/reandroid/common/Origin;
    .locals 1

    .line 476
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentOrigin(Z)Lcom/reandroid/common/Origin;
    .locals 1

    .line 479
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(IZ)Lcom/reandroid/common/Origin;

    move-result-object p0

    return-object p0
.end method

.method public getOrigin()Lcom/reandroid/common/Origin;
    .locals 1

    .line 490
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->origin:Lcom/reandroid/common/Origin;

    if-nez v0, :cond_0

    .line 492
    invoke-static {}, Lcom/reandroid/common/Origin;->newRoot()Lcom/reandroid/common/Origin;

    move-result-object v0

    .line 493
    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->origin:Lcom/reandroid/common/Origin;

    :cond_0
    return-object v0
.end method

.method public getOrigin(I)Lcom/reandroid/common/Origin;
    .locals 1

    const/4 v0, 0x1

    .line 482
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(IZ)Lcom/reandroid/common/Origin;

    move-result-object p0

    return-object p0
.end method

.method public getOrigin(IZ)Lcom/reandroid/common/Origin;
    .locals 2

    .line 485
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object v0

    .line 486
    new-instance v1, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->byteSource:Lcom/reandroid/common/ByteSource;

    invoke-direct {v1, p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;-><init>(Lcom/reandroid/common/ByteSource;IZ)V

    invoke-virtual {v0, v1}, Lcom/reandroid/common/Origin;->createChild(Ljava/lang/Object;)Lcom/reandroid/common/Origin;

    move-result-object p0

    return-object p0
.end method

.method public getReaderSetting()Lcom/reandroid/dex/smali/SmaliReaderSetting;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->readerSetting:Lcom/reandroid/dex/smali/SmaliReaderSetting;

    if-nez v0, :cond_0

    .line 53
    new-instance v0, Lcom/reandroid/dex/smali/SmaliReaderSetting;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/SmaliReaderSetting;-><init>()V

    .line 54
    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->readerSetting:Lcom/reandroid/dex/smali/SmaliReaderSetting;

    :cond_0
    return-object v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1

    .line 109
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->getBytes(I)[B

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public indexOf(B)I
    .locals 1

    .line 355
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOf(IB)I

    move-result p0

    return p0
.end method

.method public indexOf(C)I
    .locals 0

    int-to-byte p1, p1

    .line 322
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOf(B)I

    move-result p0

    return p0
.end method

.method public indexOf(IB)I
    .locals 0

    .line 358
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->byteSource:Lcom/reandroid/common/ByteSource;

    invoke-interface {p0, p1, p2}, Lcom/reandroid/common/ByteSource;->indexOf(IB)I

    move-result p0

    return p0
.end method

.method public indexOf([B)I
    .locals 4

    .line 375
    array-length v0, p1

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 379
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v3

    add-int/2addr v3, v2

    sub-int/2addr v3, v0

    :goto_0
    if-gt v2, v3, :cond_2

    .line 382
    invoke-direct {p0, v2, p1}, Lcom/reandroid/dex/smali/SmaliReader;->equalsAt(I[B)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public indexOfBeforeLineEnd(C)I
    .locals 4

    .line 361
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 362
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    :goto_0
    const/4 v2, -0x1

    if-ge v0, v1, :cond_2

    .line 364
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v3

    if-ne p1, v3, :cond_0

    return v0

    .line 368
    :cond_0
    invoke-static {v3}, Lcom/reandroid/dex/smali/SmaliReader;->isLineEnd(B)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public indexOfLineEnd()I
    .locals 3

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 346
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    :goto_0
    if-ge v0, v1, :cond_1

    .line 348
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v2

    invoke-static {v2}, Lcom/reandroid/dex/smali/SmaliReader;->isLineEnd(B)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public indexOfWhiteSpace()I
    .locals 3

    .line 325
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 326
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    :goto_0
    if-ge v0, v1, :cond_1

    .line 328
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v2

    invoke-static {v2}, Lcom/reandroid/dex/smali/SmaliReader;->isWhiteSpace(B)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public indexOfWhiteSpaceOrComment()I
    .locals 3

    .line 335
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 336
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    :goto_0
    if-ge v0, v1, :cond_1

    .line 338
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v2

    invoke-static {v2}, Lcom/reandroid/dex/smali/SmaliReader;->isWhiteSpaceOrComment(B)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public isFixGoto()Z
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->readerSetting:Lcom/reandroid/dex/smali/SmaliReaderSetting;

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReaderSetting;->isFixGoto()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isValidateRegisters()Z
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->readerSetting:Lcom/reandroid/dex/smali/SmaliReaderSetting;

    if-eqz p0, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReaderSetting;->isValidateRegisters()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public nextLine()V
    .locals 2

    const/16 v0, 0xa

    .line 461
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOf(C)I

    move-result v0

    if-gez v0, :cond_0

    .line 463
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v0, v1

    .line 465
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void
.end method

.method public offset(I)V
    .locals 1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void
.end method

.method public position()I
    .locals 0

    .line 75
    iget p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->position:I

    return p0
.end method

.method public position(I)V
    .locals 0

    .line 78
    iput p1, p0, Lcom/reandroid/dex/smali/SmaliReader;->position:I

    return-void
.end method

.method public read()B
    .locals 2

    .line 104
    iget v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->position:I

    add-int/lit8 v1, v0, 0x1

    .line 105
    iput v1, p0, Lcom/reandroid/dex/smali/SmaliReader;->position:I

    .line 106
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliReader;->byteSource:Lcom/reandroid/common/ByteSource;

    invoke-interface {p0, v0}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result p0

    return p0
.end method

.method public readASCII()C
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    return p0
.end method

.method public readBytes(I)[B
    .locals 1

    .line 259
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->getBytes(I)[B

    move-result-object v0

    .line 260
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->offset(I)V

    return-object v0
.end method

.method public readEscapedString(C)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 120
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v5

    const/4 v6, -0x1

    if-nez v5, :cond_5

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v5

    const/16 v7, 0x7f

    const/4 v8, 0x1

    if-le v5, v7, :cond_0

    move v4, v8

    :cond_0
    if-eqz v3, :cond_1

    .line 129
    invoke-static {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader;->decodeSkipped(Lcom/reandroid/dex/smali/SmaliReader;C)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v2

    goto :goto_0

    :cond_1
    const/16 v7, 0x5c

    if-ne v5, v7, :cond_2

    move v3, v8

    goto :goto_0

    :cond_2
    if-ne v5, p1, :cond_4

    .line 138
    invoke-virtual {p0, v6}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    if-eqz v4, :cond_3

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result p1

    sub-int/2addr p1, v0

    .line 145
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 146
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->decodeEscapedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 148
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 141
    :cond_4
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 121
    :cond_5
    invoke-virtual {p0, v6}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 122
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing character \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public readInteger()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x2d

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-nez v1, :cond_1

    const/16 v4, 0x2b

    if-ne v0, v4, :cond_2

    .line 233
    :cond_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 236
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 237
    :goto_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v2

    const/4 v4, -0x1

    if-nez v2, :cond_4

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->read()B

    move-result v2

    invoke-static {v2}, Lcom/reandroid/dex/smali/SmaliReader;->base10Digit(B)I

    move-result v2

    if-eq v2, v4, :cond_3

    if-ltz v3, :cond_3

    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v3, v2

    goto :goto_1

    .line 240
    :cond_3
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 246
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    if-eq v0, v2, :cond_7

    if-ltz v3, :cond_6

    if-eqz v1, :cond_5

    neg-int p0, v3

    return p0

    :cond_5
    return v3

    .line 250
    :cond_6
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 251
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Integer overflow"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    .line 247
    :cond_7
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Invalid integer format"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public readSimpleName()Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 162
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v5

    if-nez v5, :cond_3

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v5

    const/16 v6, 0x7f

    const/4 v7, 0x1

    if-le v5, v6, :cond_0

    move v4, v7

    :cond_0
    if-eqz v3, :cond_1

    .line 170
    invoke-static {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader;->decodeSkipped(Lcom/reandroid/dex/smali/SmaliReader;C)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v2

    goto :goto_0

    :cond_1
    const/16 v6, 0x5c

    if-ne v5, v6, :cond_2

    move v3, v7

    goto :goto_0

    .line 178
    :cond_2
    invoke-direct {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader;->isSimpleNameEnd(C)Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v2, -0x1

    .line 179
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 184
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    sub-int/2addr v2, v0

    if-eqz v2, :cond_5

    if-eqz v4, :cond_4

    .line 189
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 190
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->decodeEscapedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 192
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 186
    :cond_5
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Expecting simple name"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    .line 182
    :cond_6
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public readSimpleNameIgnoreWhitespaces()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    return-object v0
.end method

.method public readString(I)Ljava/lang/String;
    .locals 1

    .line 112
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->readBytes(I)[B

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public readStringForNumber()Ljava/lang/String;
    .locals 6

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfLineEnd()I

    move-result v1

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 217
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v4

    .line 218
    invoke-static {v4}, Lcom/reandroid/dex/smali/SmaliReader;->isNumber(B)Z

    move-result v5

    if-eqz v5, :cond_0

    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    .line 222
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 225
    :cond_0
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 226
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader;->internedItems:Ljava/util/Set;

    return-void
.end method

.method public setOrigin(Lcom/reandroid/common/Origin;)V
    .locals 0

    .line 498
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliReader;->origin:Lcom/reandroid/common/Origin;

    return-void
.end method

.method public setReaderSetting(Lcom/reandroid/dex/smali/SmaliReaderSetting;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliReader;->readerSetting:Lcom/reandroid/dex/smali/SmaliReaderSetting;

    return-void
.end method

.method public skip(I)V
    .locals 1

    .line 468
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v0

    if-le p1, v0, :cond_0

    move p1, v0

    .line 472
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void
.end method

.method public skipIfChar(C)Z
    .locals 2

    .line 453
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 454
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v1

    if-ne v1, p1, :cond_0

    const/4 p1, 0x1

    add-int/2addr v0, p1

    .line 455
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public skipSpaces()Z
    .locals 4

    .line 437
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 439
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 441
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v3

    invoke-static {v3}, Lcom/reandroid/dex/smali/SmaliReader;->isSpace(B)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    :cond_1
    if-eq v2, v0, :cond_2

    .line 447
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public skipWhitespaces()Z
    .locals 6

    .line 418
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 421
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 423
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v2

    add-int/2addr v2, v0

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_1

    .line 425
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v5

    invoke-static {v5}, Lcom/reandroid/dex/smali/SmaliReader;->isWhiteSpace(B)Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v4, v3, 0x1

    move v3, v4

    goto :goto_0

    :cond_1
    if-eq v4, v0, :cond_2

    .line 431
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    if-eq v4, v2, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public skipWhitespacesOrComment()Z
    .locals 4

    .line 401
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 405
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/4 v2, 0x1

    const/16 v3, 0x23

    if-ne v0, v3, :cond_2

    .line 406
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->nextLine()V

    :cond_1
    :goto_0
    move v1, v2

    .line 409
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 410
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    if-ne v0, v3, :cond_1

    .line 411
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->nextLine()V

    goto :goto_0

    :cond_3
    return v1
.end method

.method public startsWith([B)Z
    .locals 1

    .line 273
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([BI)Z

    move-result p0

    return p0
.end method

.method public startsWith([BI)Z
    .locals 5

    .line 276
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v0

    .line 277
    array-length v1, p1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 280
    :cond_0
    array-length v0, p1

    move v1, v2

    :goto_0
    if-ge v1, v0, :cond_2

    .line 282
    aget-byte v3, p1, v1

    add-int v4, p2, v1

    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v4

    if-eq v3, v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public startsWithSqueezeSpaces([B)I
    .locals 10

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 290
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    .line 291
    array-length v2, p1

    const/4 v3, -0x1

    if-eqz v1, :cond_4

    if-eqz v2, :cond_4

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_0
    if-ge v5, v1, :cond_3

    add-int v8, v0, v5

    .line 298
    invoke-virtual {p0, v8}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_0

    if-nez v7, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_0
    move v7, v4

    :goto_1
    if-ne v6, v2, :cond_1

    return v5

    .line 310
    :cond_1
    aget-byte v9, p1, v6

    add-int/lit8 v6, v6, 0x1

    if-eq v8, v9, :cond_2

    return v3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    if-ne v6, v2, :cond_4

    return v2

    :cond_4
    return v3
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 514
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->getCurrentOrigin()Lcom/reandroid/common/Origin;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/common/Origin;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
