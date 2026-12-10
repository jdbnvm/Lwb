.class public Lcom/reandroid/utils/NumbersUtil;
.super Ljava/lang/Object;
.source "NumbersUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static abs(I)I
    .locals 0

    if-gez p0, :cond_0

    neg-int p0, p0

    :cond_0
    return p0
.end method

.method public static bitCount(I)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    ushr-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static bitWidth(I)I
    .locals 1

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    ushr-int/lit8 p0, p0, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static bitWidth(J)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    ushr-long/2addr p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static getUInt(III)I
    .locals 1

    sub-int/2addr p1, p2

    const/4 v0, 0x1

    add-int/2addr p1, v0

    shr-int/2addr p0, p1

    shl-int p1, v0, p2

    sub-int/2addr p1, v0

    and-int/2addr p0, p1

    return p0
.end method

.method public static max(II)I
    .locals 0

    if-le p0, p1, :cond_0

    return p0

    :cond_0
    return p1
.end method

.method public static maxValue(I)J
    .locals 4

    if-gtz p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    add-int/lit8 p0, p0, -0x1

    const-wide/16 v0, 0x1

    shl-long v2, v0, p0

    sub-long/2addr v2, v0

    return-wide v2
.end method

.method public static min(II)I
    .locals 0

    if-ge p0, p1, :cond_0

    return p0

    :cond_0
    return p1
.end method

.method public static minValue(I)J
    .locals 2

    if-gtz p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    add-int/lit8 p0, p0, -0x1

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p0

    neg-long v0, v0

    return-wide v0
.end method

.method public static minimumBitsForSigned(J)I
    .locals 5

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x1

    if-gez v0, :cond_0

    neg-long p0, p0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 66
    :goto_0
    invoke-static {p0, p1}, Lcom/reandroid/utils/NumbersUtil;->bitWidth(J)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v2, v0, -0x1

    const-wide/16 v3, 0x1

    shl-long/2addr v3, v2

    cmp-long p0, p0, v3

    if-lez p0, :cond_1

    const/16 p0, 0x40

    if-ge v0, p0, :cond_1

    add-int/2addr v0, v1

    :cond_1
    return v0
.end method

.method public static minimumBitsForUnSigned(J)I
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 77
    :cond_0
    invoke-static {p0, p1}, Lcom/reandroid/utils/NumbersUtil;->bitWidth(J)I

    move-result p0

    return p0
.end method

.method public static minimumBytesForSigned(J)I
    .locals 0

    .line 107
    invoke-static {p0, p1}, Lcom/reandroid/utils/NumbersUtil;->minimumBitsForSigned(J)I

    move-result p0

    .line 108
    div-int/lit8 p1, p0, 0x8

    and-int/lit8 p0, p0, 0x7

    if-eqz p0, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    return p1
.end method

.method public static setUInt(IIII)I
    .locals 2

    const/4 v0, 0x1

    shl-int v1, v0, p3

    sub-int/2addr v1, v0

    and-int/2addr p1, v1

    sub-int/2addr p2, p3

    add-int/2addr p2, v0

    shl-int/2addr v1, p2

    not-int p3, v1

    and-int/2addr p0, p3

    shl-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method public static toBinaryString(I)Ljava/lang/String;
    .locals 3

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 147
    const-string v1, "0b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    invoke-static {p0}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object p0

    .line 149
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x20

    :goto_0
    if-lez v1, :cond_0

    const/16 v2, 0x30

    .line 151
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toSigned(IJ)J
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_2

    if-lez p0, :cond_2

    const/16 v0, 0x3f

    if-le p0, v0, :cond_0

    return-wide p1

    :cond_0
    const/4 v0, 0x1

    sub-int/2addr p0, v0

    const-wide/16 v1, 0x1

    shl-long v3, v1, p0

    shl-long v5, v3, v0

    sub-long v0, v5, v1

    and-long/2addr p1, v0

    cmp-long p0, p1, v3

    if-gez p0, :cond_1

    return-wide p1

    :cond_1
    sub-long/2addr p1, v5

    return-wide p1

    :cond_2
    return-wide v0
.end method

.method public static toSignedInt(II)I
    .locals 3

    if-eqz p1, :cond_2

    if-lez p0, :cond_2

    const/16 v0, 0x1f

    if-le p0, v0, :cond_0

    return p1

    :cond_0
    const/4 v0, 0x1

    shl-int v1, v0, p0

    add-int/lit8 v2, v1, -0x1

    and-int/2addr p1, v2

    sub-int/2addr p0, v0

    shl-int/2addr v0, p0

    if-ge p1, v0, :cond_1

    return p1

    :cond_1
    sub-int/2addr p1, v1

    return p1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method
