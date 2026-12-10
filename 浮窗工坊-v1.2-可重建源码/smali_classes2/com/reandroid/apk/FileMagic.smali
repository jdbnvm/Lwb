.class public Lcom/reandroid/apk/FileMagic;
.super Ljava/lang/Object;
.source "FileMagic.java"


# static fields
.field private static final MAGIC_JPG:[B

.field private static final MAGIC_MAX_LENGTH:I = 0x10

.field private static final MAGIC_PNG:[B

.field private static final MAGIC_TTF:[B

.field private static final MAGIC_WEBP:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    .line 91
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/reandroid/apk/FileMagic;->MAGIC_PNG:[B

    .line 92
    new-array v1, v0, [B

    fill-array-data v1, :array_1

    sput-object v1, Lcom/reandroid/apk/FileMagic;->MAGIC_JPG:[B

    const/16 v1, 0xf

    .line 93
    new-array v1, v1, [B

    fill-array-data v1, :array_2

    sput-object v1, Lcom/reandroid/apk/FileMagic;->MAGIC_WEBP:[B

    .line 94
    new-array v0, v0, [B

    fill-array-data v0, :array_3

    sput-object v0, Lcom/reandroid/apk/FileMagic;->MAGIC_TTF:[B

    return-void

    nop

    :array_0
    .array-data 1
        -0x77t
        0x50t
        0x4et
        0x47t
        0xdt
        0xat
        0x1at
        0xat
    .end array-data

    :array_1
    .array-data 1
        -0x1t
        -0x28t
        -0x1t
        -0x20t
        0x0t
        0x10t
        0x4at
        0x46t
    .end array-data

    :array_2
    .array-data 1
        0x52t
        0x49t
        0x46t
        0x46t
        -0x1t
        -0x1t
        -0x1t
        0x0t
        0x57t
        0x45t
        0x42t
        0x50t
        0x56t
        0x50t
        0x38t
    .end array-data

    :array_3
    .array-data 1
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compareMagic([B[B)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 61
    array-length v1, p0

    .line 62
    array-length v2, p1

    if-le v1, v2, :cond_0

    .line 63
    array-length v1, p1

    :cond_0
    if-nez v1, :cond_1

    return v0

    :cond_1
    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 69
    aget-byte v3, p0, v2

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    .line 73
    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    return v0
.end method

.method public static getExtensionFromMagic(Lcom/reandroid/archive/InputSource;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-static {p0}, Lcom/reandroid/apk/FileMagic;->readFileMagic(Lcom/reandroid/archive/InputSource;)[B

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 30
    :cond_0
    invoke-static {p0}, Lcom/reandroid/apk/FileMagic;->isPng([B)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 31
    const-string p0, ".png"

    return-object p0

    .line 33
    :cond_1
    invoke-static {p0}, Lcom/reandroid/apk/FileMagic;->isJpeg([B)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 34
    const-string p0, ".jpg"

    return-object p0

    .line 36
    :cond_2
    invoke-static {p0}, Lcom/reandroid/apk/FileMagic;->isWebp([B)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 37
    const-string p0, ".webp"

    return-object p0

    .line 39
    :cond_3
    invoke-static {p0}, Lcom/reandroid/apk/FileMagic;->isTtf([B)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 40
    const-string p0, ".ttf"

    return-object p0

    :cond_4
    return-object v0
.end method

.method private static isJpeg([B)Z
    .locals 1

    .line 46
    sget-object v0, Lcom/reandroid/apk/FileMagic;->MAGIC_JPG:[B

    invoke-static {v0, p0}, Lcom/reandroid/apk/FileMagic;->compareMagic([B[B)Z

    move-result p0

    return p0
.end method

.method private static isPng([B)Z
    .locals 1

    .line 49
    sget-object v0, Lcom/reandroid/apk/FileMagic;->MAGIC_PNG:[B

    invoke-static {v0, p0}, Lcom/reandroid/apk/FileMagic;->compareMagic([B[B)Z

    move-result p0

    return p0
.end method

.method private static isTtf([B)Z
    .locals 1

    .line 55
    sget-object v0, Lcom/reandroid/apk/FileMagic;->MAGIC_TTF:[B

    invoke-static {v0, p0}, Lcom/reandroid/apk/FileMagic;->compareMagic([B[B)Z

    move-result p0

    return p0
.end method

.method private static isWebp([B)Z
    .locals 1

    .line 52
    sget-object v0, Lcom/reandroid/apk/FileMagic;->MAGIC_WEBP:[B

    invoke-static {v0, p0}, Lcom/reandroid/apk/FileMagic;->compareMagic([B[B)Z

    move-result p0

    return p0
.end method

.method private static readFileMagic(Lcom/reandroid/archive/InputSource;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object p0

    const/16 v0, 0x10

    .line 81
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 82
    invoke-virtual {p0, v1, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 83
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    if-ge v2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    return-object v1
.end method
