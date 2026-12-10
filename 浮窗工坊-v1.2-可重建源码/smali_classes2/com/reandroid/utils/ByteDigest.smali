.class public abstract Lcom/reandroid/utils/ByteDigest;
.super Ljava/lang/Object;
.source "ByteDigest.java"


# instance fields
.field private oneByte:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fillZero([B)V
    .locals 3

    .line 69
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 71
    aput-byte v1, p0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static fillZero([I)V
    .locals 3

    .line 63
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 65
    aput v1, p0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static getBigEndianInteger([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x3

    .line 51
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr v0, p0

    return v0
.end method

.method static putBigEndianInteger([BII)V
    .locals 2

    ushr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    .line 57
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    .line 58
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    .line 59
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 60
    aput-byte p2, p0, p1

    return-void
.end method


# virtual methods
.method public abstract digest([BI)V
.end method

.method public digest()[B
    .locals 2

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/utils/ByteDigest;->getDigestLength()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 42
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/ByteDigest;->digest([BI)V

    return-object v0
.end method

.method public abstract getDigestLength()I
.end method

.method public abstract reset()V
.end method

.method public update(B)V
    .locals 3

    .line 26
    iget-object v0, p0, Lcom/reandroid/utils/ByteDigest;->oneByte:[B

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 28
    new-array v0, v1, [B

    .line 29
    iput-object v0, p0, Lcom/reandroid/utils/ByteDigest;->oneByte:[B

    :cond_0
    const/4 v2, 0x0

    .line 31
    aput-byte p1, v0, v2

    .line 32
    invoke-virtual {p0, v0, v2, v1}, Lcom/reandroid/utils/ByteDigest;->update([BII)V

    return-void
.end method

.method public update([B)V
    .locals 2

    const/4 v0, 0x0

    .line 35
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/utils/ByteDigest;->update([BII)V

    return-void
.end method

.method public abstract update([BII)V
.end method
