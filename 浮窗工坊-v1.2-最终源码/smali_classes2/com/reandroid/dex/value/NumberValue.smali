.class public Lcom/reandroid/dex/value/NumberValue;
.super Lcom/reandroid/dex/base/DexBlockItem;
.source "NumberValue.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 23
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexBlockItem;-><init>(I)V

    return-void
.end method

.method private static calculateSignedSize(JZ)I
    .locals 9

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v3, 0x1

    if-nez v2, :cond_0

    return v3

    :cond_0
    const/4 v2, 0x0

    move-wide v4, p0

    move v6, v2

    move v7, v6

    :goto_0
    cmp-long v8, v4, v0

    if-eqz v8, :cond_1

    long-to-int v7, v4

    const/16 v8, 0x8

    ushr-long/2addr v4, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const/16 v0, 0x80

    if-nez p2, :cond_3

    if-lt v7, v0, :cond_2

    add-int/2addr v6, v3

    :cond_2
    return v6

    .line 117
    :cond_3
    new-array p2, v6, [B

    .line 118
    invoke-static {p2, v2, v6, p0, p1}, Lcom/reandroid/dex/value/NumberValue;->putNumber([BIIJ)V

    add-int/lit8 p0, v6, -0x1

    :goto_1
    if-lez p0, :cond_4

    .line 121
    aget-byte p1, p2, p0

    const/16 v1, 0xff

    and-int/2addr p1, v1

    add-int/lit8 v2, p0, -0x1

    .line 122
    aget-byte v2, p2, v2

    and-int/2addr v2, v1

    if-ne p1, v1, :cond_4

    if-le v2, v0, :cond_4

    add-int/lit8 v6, v6, -0x1

    add-int/lit8 p0, p0, -0x1

    goto :goto_1

    :cond_4
    return v6
.end method

.method private static calculateUnsignedSize(J)I
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    cmp-long v3, p0, v0

    if-eqz v3, :cond_1

    const/16 v3, 0x8

    ushr-long/2addr p0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private setSignedNumberValue(JZ)V
    .locals 1

    .line 61
    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/value/NumberValue;->calculateSignedSize(JZ)I

    move-result p3

    .line 62
    invoke-virtual {p0, p3}, Lcom/reandroid/dex/value/NumberValue;->setSize(I)V

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p3, p1, p2}, Lcom/reandroid/dex/value/NumberValue;->putNumber([BIIJ)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 91
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber()J

    move-result-wide v2

    check-cast p1, Lcom/reandroid/dex/value/NumberValue;

    invoke-virtual {p1}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getSignedNumber()J
    .locals 2

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/value/NumberValue;->getSignedNumber([BII)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSize()I
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->countBytes()I

    move-result p0

    return p0
.end method

.method public getUnsignedNumber()J
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber([BII)J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/value/NumberValue;)V
    .locals 3

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/dex/value/NumberValue;->getBytes()[B

    move-result-object p1

    .line 72
    array-length v0, p1

    const/4 v1, 0x0

    .line 73
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/value/NumberValue;->setBytesLength(IZ)V

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object p0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 77
    aget-byte v2, p1, v1

    aput-byte v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setNumber(JI)V
    .locals 1

    .line 57
    invoke-virtual {p0, p3}, Lcom/reandroid/dex/value/NumberValue;->setSize(I)V

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p3, p1, p2}, Lcom/reandroid/dex/value/NumberValue;->putNumber([BIIJ)V

    return-void
.end method

.method public setNumberValue(B)V
    .locals 1

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/NumberValue;->setSize(I)V

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    aput-byte p1, p0, v0

    return-void
.end method

.method public setNumberValue(I)V
    .locals 4

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 46
    :goto_0
    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/dex/value/NumberValue;->setSignedNumberValue(JZ)V

    return-void
.end method

.method public setNumberValue(J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 49
    :goto_0
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/value/NumberValue;->setSignedNumberValue(JZ)V

    return-void
.end method

.method public setNumberValue(S)V
    .locals 4

    int-to-long v0, p1

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 43
    :goto_0
    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/dex/value/NumberValue;->setSignedNumberValue(JZ)V

    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/value/NumberValue;->setBytesLength(IZ)V

    return-void
.end method

.method public setUnsignedNumber(J)V
    .locals 2

    .line 52
    invoke-static {p1, p2}, Lcom/reandroid/dex/value/NumberValue;->calculateUnsignedSize(J)I

    move-result v0

    .line 53
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/value/NumberValue;->setSize(I)V

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getBytesInternal()[B

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, p2}, Lcom/reandroid/dex/value/NumberValue;->putNumber([BIIJ)V

    return-void
.end method

.method public toHex()Ljava/lang/String;
    .locals 2

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getUnsignedNumber()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/HexUtil;->toHex(JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->getSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/NumberValue;->toHex()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
