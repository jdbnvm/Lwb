.class public Lcom/reandroid/utils/NumberX;
.super Ljava/lang/Number;
.source "NumberX.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Number;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# instance fields
.field private final value:J

.field private final width:I


# direct methods
.method private constructor <init>(IJ)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x8

    if-gt p1, v0, :cond_0

    .line 27
    iput p1, p0, Lcom/reandroid/utils/NumberX;->width:I

    .line 28
    iput-wide p2, p0, Lcom/reandroid/utils/NumberX;->value:J

    return-void

    .line 25
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Width out of range [1 ... 8], "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static encodeUnSigned(IJ)J
    .locals 4

    add-int/lit8 v0, p0, -0x1

    shl-int/lit8 v0, v0, 0x3

    ushr-long v0, p1, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const-wide/16 v2, 0x80

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-wide p1

    :cond_0
    rsub-int/lit8 p0, p0, 0x10

    shl-int/lit8 p0, p0, 0x3

    const-wide/16 v0, -0x1

    ushr-long/2addr v0, p0

    not-long v0, v0

    or-long/2addr p1, v0

    return-wide p1
.end method

.method private static hexWidth(J)I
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

    const/4 v3, 0x4

    ushr-long/2addr p0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static maxValueForWidth(I)J
    .locals 2

    .line 139
    invoke-static {p0}, Lcom/reandroid/utils/NumberX;->minValueForWidth(I)J

    move-result-wide v0

    not-long v0, v0

    return-wide v0
.end method

.method public static minValueForWidth(I)J
    .locals 2

    add-int/lit8 p0, p0, -0x1

    shl-int/lit8 p0, p0, 0x3

    const-wide/16 v0, 0x80

    shl-long/2addr v0, p0

    neg-long v0, v0

    return-wide v0
.end method

.method private static toHexChar(I)B
    .locals 1

    if-ltz p0, :cond_1

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    add-int/lit8 p0, p0, 0x30

    :goto_0
    int-to-byte p0, p0

    return p0

    :cond_0
    const/16 v0, 0x10

    if-gt p0, v0, :cond_1

    add-int/lit8 p0, p0, 0x57

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static toHexString(IJ)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x1

    if-nez p0, :cond_0

    move p0, v0

    :cond_0
    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    const/4 v2, 0x0

    if-gez v1, :cond_1

    neg-long p1, p1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    shl-int/2addr p0, v0

    .line 167
    invoke-static {p1, p2}, Lcom/reandroid/utils/NumberX;->hexWidth(J)I

    move-result v3

    invoke-static {p0, v3}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p0

    add-int/lit8 v3, p0, 0x2

    if-eqz v1, :cond_2

    add-int/lit8 v3, p0, 0x3

    .line 172
    :cond_2
    new-array v4, v3, [B

    if-eqz v1, :cond_3

    const/16 v1, 0x2d

    .line 175
    aput-byte v1, v4, v2

    move v1, v0

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    const/16 v5, 0x30

    .line 178
    aput-byte v5, v4, v1

    add-int/2addr v1, v0

    const/16 v5, 0x78

    .line 179
    aput-byte v5, v4, v1

    sub-int/2addr v3, v0

    :goto_2
    if-ge v2, p0, :cond_4

    const-wide/16 v0, 0xf

    and-long/2addr v0, p1

    long-to-int v0, v0

    .line 182
    invoke-static {v0}, Lcom/reandroid/utils/NumberX;->toHexChar(I)B

    move-result v0

    aput-byte v0, v4, v3

    const/4 v0, 0x4

    ushr-long/2addr p1, v0

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 186
    :cond_4
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v4}, Ljava/lang/String;-><init>([B)V

    return-object p0
.end method

.method public static toStandardWidth(I)I
    .locals 1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    const/4 v0, 0x5

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    return p0

    :cond_1
    const/16 p0, 0x8

    return p0
.end method

.method public static valueOf(IJ)Lcom/reandroid/utils/NumberX;
    .locals 1

    .line 101
    new-instance v0, Lcom/reandroid/utils/NumberX;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/NumberX;-><init>(IJ)V

    return-object v0
.end method

.method public static valueOf(J)Lcom/reandroid/utils/NumberX;
    .locals 2

    .line 92
    new-instance v0, Lcom/reandroid/utils/NumberX;

    invoke-static {p0, p1}, Lcom/reandroid/utils/NumberX;->widthOfSigned(J)I

    move-result v1

    invoke-direct {v0, v1, p0, p1}, Lcom/reandroid/utils/NumberX;-><init>(IJ)V

    return-object v0
.end method

.method public static valueOfUnsigned(IJ)Lcom/reandroid/utils/NumberX;
    .locals 1

    .line 96
    invoke-static {p0, p1, p2}, Lcom/reandroid/utils/NumberX;->encodeUnSigned(IJ)J

    move-result-wide p1

    .line 97
    new-instance v0, Lcom/reandroid/utils/NumberX;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/NumberX;-><init>(IJ)V

    return-object v0
.end method

.method public static widthOfSigned(J)I
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x1

    if-gez v0, :cond_1

    .line 115
    :goto_0
    invoke-static {v1}, Lcom/reandroid/utils/NumberX;->minValueForWidth(I)J

    move-result-wide v2

    cmp-long v0, v2, p0

    if-lez v0, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    if-lez v0, :cond_2

    .line 119
    :goto_1
    invoke-static {v1}, Lcom/reandroid/utils/NumberX;->maxValueForWidth(I)J

    move-result-wide v2

    cmp-long v0, v2, p0

    if-gez v0, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return v1
.end method


# virtual methods
.method public compareTo(Ljava/lang/Number;)I
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 18
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/NumberX;->compareTo(Ljava/lang/Number;)I

    move-result p0

    return p0
.end method

.method public doubleValue()D
    .locals 2

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 76
    :cond_0
    instance-of v1, p1, Ljava/lang/Number;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 79
    :cond_1
    check-cast p1, Ljava/lang/Number;

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v3

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    cmp-long p0, v3, p0

    if-nez p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public floatValue()F
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public intValue()I
    .locals 2

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public longValue()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/reandroid/utils/NumberX;->value:J

    return-wide v0
.end method

.method public toHex()Ljava/lang/String;
    .locals 3

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->toHexString(IJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unsigned()J
    .locals 5

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->longValue()J

    move-result-wide v0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/utils/NumberX;->width()I

    move-result p0

    const/16 v2, 0x8

    if-ne p0, v2, :cond_0

    return-wide v0

    :cond_0
    sub-int/2addr v2, p0

    shl-int/lit8 v2, v2, 0x3

    const-wide/16 v3, -0x1

    ushr-long/2addr v3, v2

    and-long/2addr v0, v3

    return-wide v0
.end method

.method public width()I
    .locals 0

    .line 42
    iget p0, p0, Lcom/reandroid/utils/NumberX;->width:I

    return p0
.end method
