.class Lcom/reandroid/dex/header/HeaderPiece;
.super Lcom/reandroid/arsc/item/ByteArray;
.source "HeaderPiece.java"

# interfaces
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ByteArray;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;-><init>(I)V

    return-void
.end method

.method private static isPrintable(C)Z
    .locals 2

    const/16 v0, 0x7a

    const/4 v1, 0x1

    if-gt p0, v0, :cond_0

    const/16 v0, 0x61

    if-lt p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x5a

    if-gt p0, v0, :cond_1

    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    return v1

    :cond_1
    const/16 v0, 0x39

    if-gt p0, v0, :cond_2

    const/16 v0, 0x30

    if-lt p0, v0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method static printChars([B)Ljava/lang/String;
    .locals 6

    if-nez p0, :cond_0

    .line 51
    const-string p0, "null"

    return-object p0

    .line 53
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-byte v3, p0, v2

    .line 55
    invoke-static {v3}, Lcom/reandroid/dex/header/HeaderPiece;->toChar(B)C

    move-result v4

    .line 56
    invoke-static {v4}, Lcom/reandroid/dex/header/HeaderPiece;->isPrintable(C)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 57
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 59
    :cond_1
    invoke-static {v3}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 62
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static printHex([B)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 38
    const-string p0, "null"

    return-object p0

    .line 40
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 41
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    if-eqz v1, :cond_1

    const/16 v2, 0x20

    .line 43
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    const/4 v2, 0x0

    .line 45
    aget-byte v3, p0, v1

    invoke-static {v2, v3}, Lcom/reandroid/utils/HexUtil;->toHex2(Ljava/lang/String;B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toChar(B)C
    .locals 0

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/header/HeaderPiece;->getBytesInternal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/header/HeaderPiece;->printChars([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
