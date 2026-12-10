.class public Lcom/reandroid/dex/header/DexVersion;
.super Lcom/reandroid/dex/header/HeaderPiece;


# static fields
.field public static final ClassDefinitionOrderEnforcedVersion:I = 0x25

.field private static final DEFAULT_BYTES:[B

.field public static final MinimumMultiLayoutVersion:I = 0x29


# instance fields
.field private mCache:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/dex/header/DexVersion;->DEFAULT_BYTES:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x30t
        0x33t
        0x35t
        0x0t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/header/HeaderPiece;-><init>()V

    sget-object v0, Lcom/reandroid/dex/header/DexVersion;->DEFAULT_BYTES:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-super {p0, v0}, Lcom/reandroid/dex/header/HeaderPiece;->set([B)V

    return-void
.end method


# virtual methods
.method public getVersionAsInteger()I
    .locals 3

    iget v0, p0, Lcom/reandroid/dex/header/DexVersion;->mCache:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getBytesInternal()[B

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v1, v1, -0x30

    mul-int/lit8 v1, v1, 0x64

    const/4 v2, 0x1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x30

    mul-int/lit8 v2, v2, 0xa

    add-int/2addr v1, v2

    const/4 v2, 0x2

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v1, v0

    iput v1, p0, Lcom/reandroid/dex/header/DexVersion;->mCache:I

    return v1

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public isClassDefinitionOrderEnforced()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getVersionAsInteger()I

    move-result p0

    const/16 v0, 0x25

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDefault()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getBytesInternal()[B

    move-result-object p0

    sget-object v0, Lcom/reandroid/dex/header/DexVersion;->DEFAULT_BYTES:[B

    invoke-static {p0, v0}, Lcom/reandroid/arsc/item/ByteArray;->equals([B[B)Z

    move-result p0

    return p0
.end method

.method public isMultiLayoutVersion()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getVersionAsInteger()I

    move-result p0

    const/16 v0, 0x29

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onBytesChanged()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/reandroid/dex/header/DexVersion;->mCache:I

    return-void
.end method

.method public setVersionAsInteger(I)V
    .locals 5

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/header/DexVersion;->setSize(I)V

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/16 v2, 0x3e7

    if-le p1, v2, :cond_1

    :cond_0
    move p1, v1

    :cond_1
    div-int/lit8 v2, p1, 0x64

    and-int/lit16 v3, v2, 0xff

    add-int/lit8 v3, v3, 0x30

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    mul-int/lit8 v2, v2, 0x64

    sub-int/2addr p1, v2

    div-int/lit8 v2, p1, 0xa

    and-int/lit16 v3, v2, 0xff

    add-int/lit8 v3, v3, 0x30

    int-to-byte v3, v3

    const/4 v4, 0x1

    aput-byte v3, v0, v4

    mul-int/lit8 v2, v2, 0xa

    sub-int/2addr p1, v2

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 p1, p1, 0x30

    int-to-byte p1, p1

    const/4 v2, 0x2

    aput-byte p1, v0, v2

    const/4 p1, 0x3

    aput-byte v1, v0, p1

    iput v1, p0, Lcom/reandroid/dex/header/DexVersion;->mCache:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/header/DexVersion;->getVersionAsInteger()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-super {p0}, Lcom/reandroid/dex/header/HeaderPiece;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
