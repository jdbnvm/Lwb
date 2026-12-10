.class public Lcom/reandroid/graphics/AndroidColor;
.super Ljava/lang/Object;
.source "AndroidColor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/graphics/AndroidColor$ColorIterator;,
        Lcom/reandroid/graphics/AndroidColor$Type;
    }
.end annotation


# static fields
.field public static final LENGTH:D


# instance fields
.field private alpha:I

.field private blue:I

.field private green:I

.field private red:I

.field private type:Lcom/reandroid/graphics/AndroidColor$Type;

.field private upperCase:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x407b9ab851eb851fL    # 441.67

    .line 645
    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->of(D)D

    move-result-wide v0

    sput-wide v0, Lcom/reandroid/graphics/AndroidColor;->LENGTH:D

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, v0, v0, v0, v0}, Lcom/reandroid/graphics/AndroidColor;-><init>(IIII)V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput p1, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    .line 38
    iput p2, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    .line 39
    iput p3, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    .line 40
    iput p4, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    return-void
.end method

.method public static decode(Ljava/lang/String;)Lcom/reandroid/graphics/AndroidColor;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 349
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    return-object v0

    :cond_1
    const/4 v2, 0x0

    .line 353
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x23

    if-eq v3, v4, :cond_2

    return-object v0

    .line 356
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v5, 0x9

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 357
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    :goto_0
    if-ge v4, v1, :cond_4

    .line 359
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 360
    invoke-static {v5}, Lcom/reandroid/utils/HexUtil;->isHexChar(C)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x8

    if-le v4, v6, :cond_3

    return-object v0

    .line 366
    :cond_3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 368
    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/reandroid/graphics/AndroidColor;->parseHex(Ljava/lang/String;Z)Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    return-object p0
.end method

.method public static decodeAll(Ljava/lang/String;)Lcom/reandroid/graphics/AndroidColor$ColorIterator;
    .locals 1

    .line 343
    new-instance v0, Lcom/reandroid/graphics/AndroidColor$ColorIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/graphics/AndroidColor$ColorIterator;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static deltaSquare(II)I
    .locals 0

    sub-int/2addr p0, p1

    mul-int/2addr p0, p0

    return p0
.end method

.method public static parseHex(Ljava/lang/String;)Lcom/reandroid/graphics/AndroidColor;
    .locals 1

    const/4 v0, 0x1

    .line 371
    invoke-static {p0, v0}, Lcom/reandroid/graphics/AndroidColor;->parseHex(Ljava/lang/String;Z)Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    return-object p0
.end method

.method private static parseHex(Ljava/lang/String;Z)Lcom/reandroid/graphics/AndroidColor;
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    .line 375
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    .line 376
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x23

    if-ne v2, v3, :cond_c

    .line 382
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v2}, Lcom/reandroid/graphics/AndroidColor$Type;->valueOf(I)Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v2

    if-nez v2, :cond_1

    if-nez p1, :cond_0

    return-object v0

    .line 385
    :cond_0
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid hex color string length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 390
    :cond_1
    new-instance v3, Lcom/reandroid/graphics/AndroidColor;

    invoke-direct {v3}, Lcom/reandroid/graphics/AndroidColor;-><init>()V

    .line 391
    iput-object v2, v3, Lcom/reandroid/graphics/AndroidColor;->type:Lcom/reandroid/graphics/AndroidColor$Type;

    const/4 v4, 0x1

    .line 392
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 393
    invoke-static {v5}, Lcom/reandroid/utils/StringsUtil;->containsUpperAZ(Ljava/lang/String;)Z

    move-result v6

    invoke-virtual {v3, v6}, Lcom/reandroid/graphics/AndroidColor;->setUpperCase(Z)V

    .line 395
    invoke-virtual {v2}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v4, 0x2

    .line 400
    :cond_2
    invoke-virtual {v2}, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha()Z

    move-result v2

    const-string v6, "Invalid hex: "

    const/4 v7, -0x1

    if-eqz v2, :cond_5

    .line 401
    invoke-virtual {v5, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Lcom/reandroid/utils/HexUtil;->decodeHex(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v7, :cond_4

    if-nez p1, :cond_3

    return-object v0

    .line 404
    :cond_3
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 408
    :cond_4
    iput v2, v3, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    .line 409
    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 411
    :cond_5
    invoke-virtual {v5, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Lcom/reandroid/utils/HexUtil;->decodeHex(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v7, :cond_7

    if-nez p1, :cond_6

    return-object v0

    .line 414
    :cond_6
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 418
    :cond_7
    iput v2, v3, Lcom/reandroid/graphics/AndroidColor;->red:I

    .line 419
    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 420
    invoke-virtual {v2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v7}, Lcom/reandroid/utils/HexUtil;->decodeHex(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v7, :cond_9

    if-nez p1, :cond_8

    return-object v0

    .line 423
    :cond_8
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 427
    :cond_9
    iput v5, v3, Lcom/reandroid/graphics/AndroidColor;->green:I

    .line 428
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 429
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v7}, Lcom/reandroid/utils/HexUtil;->decodeHex(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v7, :cond_b

    if-nez p1, :cond_a

    return-object v0

    .line 432
    :cond_a
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 436
    :cond_b
    iput v1, v3, Lcom/reandroid/graphics/AndroidColor;->blue:I

    return-object v3

    :cond_c
    if-nez p1, :cond_d

    return-object v0

    .line 378
    :cond_d
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid hex color: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static toDistance(F)D
    .locals 4

    float-to-double v0, p0

    .line 448
    sget-wide v2, Lcom/reandroid/graphics/AndroidColor;->LENGTH:D

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public static toPercent(D)F
    .locals 2

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double/2addr p0, v0

    .line 445
    sget-wide v0, Lcom/reandroid/graphics/AndroidColor;->LENGTH:D

    div-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method


# virtual methods
.method public addRgb(I)Lcom/reandroid/graphics/AndroidColor;
    .locals 3

    if-eqz p1, :cond_1

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->copy()Lcom/reandroid/graphics/AndroidColor;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xff

    goto :goto_0

    :cond_0
    const/16 v1, 0xf

    .line 165
    :goto_0
    iget v2, v0, Lcom/reandroid/graphics/AndroidColor;->red:I

    add-int/2addr v2, p1

    if-ltz v2, :cond_1

    if-gt v2, v1, :cond_1

    .line 169
    iput v2, v0, Lcom/reandroid/graphics/AndroidColor;->red:I

    .line 170
    iget v2, v0, Lcom/reandroid/graphics/AndroidColor;->green:I

    add-int/2addr v2, p1

    if-ltz v2, :cond_1

    if-gt v2, v1, :cond_1

    .line 174
    iput v2, v0, Lcom/reandroid/graphics/AndroidColor;->green:I

    .line 175
    iget v2, v0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    add-int/2addr v2, p1

    if-ltz v2, :cond_1

    if-gt v2, v1, :cond_1

    .line 179
    iput v2, v0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    return-object v0

    :cond_1
    return-object p0
.end method

.method public alpha()I
    .locals 0

    .line 130
    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    return p0
.end method

.method public alpha(I)V
    .locals 1

    .line 133
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    if-ne v0, p1, :cond_0

    if-eqz p1, :cond_0

    return-void

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/graphics/AndroidColor$Type;->fit(I)I

    move-result p1

    iput p1, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    return-void
.end method

.method public argb()Lcom/reandroid/graphics/AndroidColor;
    .locals 5

    .line 65
    new-instance v0, Lcom/reandroid/graphics/AndroidColor;

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    iget v2, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    iget v3, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/reandroid/graphics/AndroidColor;-><init>(IIII)V

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v1

    .line 67
    invoke-virtual {v1}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    goto :goto_0

    .line 70
    :cond_0
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    .line 72
    :goto_0
    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->setType(Lcom/reandroid/graphics/AndroidColor$Type;)V

    .line 73
    iget-boolean v1, p0, Lcom/reandroid/graphics/AndroidColor;->upperCase:Z

    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->setUpperCase(Z)V

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->alpha()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/graphics/AndroidColor;->alpha(I)V

    return-object v0
.end method

.method public blue()I
    .locals 0

    .line 150
    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    return p0
.end method

.method public blue(I)V
    .locals 1

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/graphics/AndroidColor$Type;->fit(I)I

    move-result p1

    iput p1, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    return-void
.end method

.method public compareTo(Lcom/reandroid/graphics/AndroidColor;Lcom/reandroid/graphics/AndroidColor;)I
    .locals 2

    .line 248
    invoke-virtual {p1, p0}, Lcom/reandroid/graphics/AndroidColor;->distance(Lcom/reandroid/graphics/AndroidColor;)D

    move-result-wide v0

    invoke-virtual {p1, p2}, Lcom/reandroid/graphics/AndroidColor;->distance(Lcom/reandroid/graphics/AndroidColor;)D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    return p0
.end method

.method public copy()Lcom/reandroid/graphics/AndroidColor;
    .locals 5

    .line 51
    new-instance v0, Lcom/reandroid/graphics/AndroidColor;

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    iget v2, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    iget v3, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    iget v4, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/reandroid/graphics/AndroidColor;-><init>(IIII)V

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->setType(Lcom/reandroid/graphics/AndroidColor$Type;)V

    .line 53
    iget-boolean p0, p0, Lcom/reandroid/graphics/AndroidColor;->upperCase:Z

    invoke-virtual {v0, p0}, Lcom/reandroid/graphics/AndroidColor;->setUpperCase(Z)V

    return-object v0
.end method

.method public distance(Lcom/reandroid/graphics/AndroidColor;)D
    .locals 4

    if-ne p1, p0, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    .line 256
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v1

    if-eq v0, v1, :cond_2

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 258
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->toEightBit()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p1

    goto :goto_0

    .line 260
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->toEightBit()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    .line 263
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->red()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->red()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->deltaSquare(II)I

    move-result v0

    int-to-double v0, v0

    .line 264
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->green()I

    move-result v2

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->green()I

    move-result v3

    invoke-static {v2, v3}, Lcom/reandroid/graphics/AndroidColor;->deltaSquare(II)I

    move-result v2

    int-to-double v2, v2

    add-double/2addr v0, v2

    .line 265
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->blue()I

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->blue()I

    move-result p0

    invoke-static {p1, p0}, Lcom/reandroid/graphics/AndroidColor;->deltaSquare(II)I

    move-result p0

    int-to-double p0, p0

    add-double/2addr v0, p0

    .line 266
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double/2addr p0, v0

    .line 268
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-double p0, p0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method public equals(Lcom/reandroid/graphics/AndroidColor;D)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 309
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/graphics/AndroidColor;->distance(Lcom/reandroid/graphics/AndroidColor;)D

    move-result-wide p0

    cmpg-double p0, p0, p2

    if-gtz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public equals(Lcom/reandroid/graphics/AndroidColor;F)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 300
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/graphics/AndroidColor;->distance(Lcom/reandroid/graphics/AndroidColor;)D

    move-result-wide p0

    invoke-static {p2}, Lcom/reandroid/graphics/AndroidColor;->toDistance(F)D

    move-result-wide v2

    cmpg-double p0, p0, v2

    if-gtz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 316
    :cond_0
    instance-of v1, p1, Lcom/reandroid/graphics/AndroidColor;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 319
    :cond_1
    check-cast p1, Lcom/reandroid/graphics/AndroidColor;

    .line 321
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v3

    if-eq v1, v3, :cond_3

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 323
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->toEightBit()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p1

    goto :goto_0

    .line 325
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->toEightBit()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    .line 328
    :cond_3
    :goto_0
    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    iget v3, p1, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    if-ne v1, v3, :cond_4

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    iget v3, p1, Lcom/reandroid/graphics/AndroidColor;->red:I

    if-ne v1, v3, :cond_4

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    iget v3, p1, Lcom/reandroid/graphics/AndroidColor;->green:I

    if-ne v1, v3, :cond_4

    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    iget p1, p1, Lcom/reandroid/graphics/AndroidColor;->blue:I

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    return v2
.end method

.method public equalsRgb(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 276
    :cond_0
    instance-of v1, p1, Lcom/reandroid/graphics/AndroidColor;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 279
    :cond_1
    check-cast p1, Lcom/reandroid/graphics/AndroidColor;

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v3

    if-eq v1, v3, :cond_3

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 283
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->toEightBit()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p1

    goto :goto_0

    .line 285
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->toEightBit()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    .line 288
    :cond_3
    :goto_0
    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    iget v3, p1, Lcom/reandroid/graphics/AndroidColor;->red:I

    if-ne v1, v3, :cond_4

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    iget v3, p1, Lcom/reandroid/graphics/AndroidColor;->green:I

    if-ne v1, v3, :cond_4

    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    iget p1, p1, Lcom/reandroid/graphics/AndroidColor;->blue:I

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    return v2
.end method

.method public getType()Lcom/reandroid/graphics/AndroidColor$Type;
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/reandroid/graphics/AndroidColor;->type:Lcom/reandroid/graphics/AndroidColor$Type;

    if-nez v0, :cond_0

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->alpha()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->red()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->green()I

    move-result v2

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->blue()I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Lcom/reandroid/graphics/AndroidColor$Type;->getFor(IIII)Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public green()I
    .locals 0

    .line 144
    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    return p0
.end method

.method public green(I)V
    .locals 1

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/graphics/AndroidColor$Type;->fit(I)I

    move-result p1

    iput p1, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    return-void
.end method

.method public hasAlpha()Z
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha()Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 336
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->intValue()I

    move-result p0

    return p0
.end method

.method public intValue()I
    .locals 2

    .line 240
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    shl-int/lit8 v0, v0, 0x18

    .line 241
    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 242
    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 243
    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    or-int/2addr v0, p0

    return v0
.end method

.method public inverse()Lcom/reandroid/graphics/AndroidColor;
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->copy()Lcom/reandroid/graphics/AndroidColor;

    move-result-object v0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->mask()I

    move-result p0

    .line 59
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor;->red()I

    move-result v1

    not-int v1, v1

    and-int/2addr v1, p0

    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->red(I)V

    .line 60
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor;->green()I

    move-result v1

    not-int v1, v1

    and-int/2addr v1, p0

    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->green(I)V

    .line 61
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor;->blue()I

    move-result v1

    not-int v1, v1

    and-int/2addr v1, p0

    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->blue(I)V

    return-object v0
.end method

.method public isEightBit()Z
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result p0

    return p0
.end method

.method public red()I
    .locals 0

    .line 138
    iget p0, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    return p0
.end method

.method public red(I)V
    .locals 1

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/graphics/AndroidColor$Type;->fit(I)I

    move-result p1

    iput p1, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    return-void
.end method

.method public rgb()Lcom/reandroid/graphics/AndroidColor;
    .locals 5

    .line 78
    new-instance v0, Lcom/reandroid/graphics/AndroidColor;

    iget v1, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    iget v2, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    iget v3, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/reandroid/graphics/AndroidColor;-><init>(IIII)V

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    goto :goto_0

    .line 83
    :cond_0
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    .line 85
    :goto_0
    invoke-virtual {v0, v1}, Lcom/reandroid/graphics/AndroidColor;->setType(Lcom/reandroid/graphics/AndroidColor$Type;)V

    .line 86
    iget-boolean p0, p0, Lcom/reandroid/graphics/AndroidColor;->upperCase:Z

    invoke-virtual {v0, p0}, Lcom/reandroid/graphics/AndroidColor;->setUpperCase(Z)V

    return-object v0
.end method

.method public setEightBit(Z)V
    .locals 4

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    .line 187
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v1

    if-ne p1, v1, :cond_0

    return-void

    :cond_0
    const/16 v1, 0xff

    const/16 v2, 0xf

    if-eqz p1, :cond_1

    .line 195
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor$Type;->toEightBit()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object p1

    goto :goto_0

    .line 199
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor$Type;->toFourBit()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object p1

    move v3, v2

    move v2, v1

    move v1, v3

    .line 201
    :goto_0
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    mul-int/2addr v0, v1

    div-int/2addr v0, v2

    iput v0, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    .line 202
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    mul-int/2addr v0, v1

    div-int/2addr v0, v2

    iput v0, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    .line 203
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    mul-int/2addr v0, v1

    div-int/2addr v0, v2

    iput v0, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    .line 204
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    mul-int/2addr v0, v1

    div-int/2addr v0, v2

    iput v0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    .line 205
    iput-object p1, p0, Lcom/reandroid/graphics/AndroidColor;->type:Lcom/reandroid/graphics/AndroidColor$Type;

    return-void
.end method

.method public setHasAlpha(Z)V
    .locals 2

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha()Z

    move-result v1

    if-eq p1, v1, :cond_5

    .line 111
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne v0, v1, :cond_0

    .line 112
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    goto :goto_0

    .line 113
    :cond_0
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne v0, v1, :cond_1

    .line 114
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    goto :goto_0

    .line 115
    :cond_1
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne v0, v1, :cond_2

    .line 116
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    goto :goto_0

    .line 117
    :cond_2
    sget-object v1, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne v0, v1, :cond_3

    .line 118
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    :cond_3
    :goto_0
    if-eqz p1, :cond_4

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->alpha()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/reandroid/graphics/AndroidColor$Type;->fit(I)I

    move-result p1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    .line 124
    :goto_1
    invoke-virtual {p0, v0}, Lcom/reandroid/graphics/AndroidColor;->setType(Lcom/reandroid/graphics/AndroidColor$Type;)V

    .line 125
    invoke-virtual {p0, p1}, Lcom/reandroid/graphics/AndroidColor;->alpha(I)V

    :cond_5
    return-void
.end method

.method public setType(Lcom/reandroid/graphics/AndroidColor$Type;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/reandroid/graphics/AndroidColor;->type:Lcom/reandroid/graphics/AndroidColor$Type;

    return-void
.end method

.method public setUpperCase(Z)V
    .locals 0

    .line 48
    iput-boolean p1, p0, Lcom/reandroid/graphics/AndroidColor;->upperCase:Z

    return-void
.end method

.method public toEightBit()Lcom/reandroid/graphics/AndroidColor;
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->copy()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    const/4 v0, 0x1

    .line 94
    invoke-virtual {p0, v0}, Lcom/reandroid/graphics/AndroidColor;->setEightBit(Z)V

    return-object p0
.end method

.method public toFourBit()Lcom/reandroid/graphics/AndroidColor;
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->isEightBit()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 101
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->copy()Lcom/reandroid/graphics/AndroidColor;

    move-result-object p0

    const/4 v0, 0x0

    .line 102
    invoke-virtual {p0, v0}, Lcom/reandroid/graphics/AndroidColor;->setEightBit(Z)V

    return-object p0
.end method

.method public toHexString()Ljava/lang/String;
    .locals 4

    .line 219
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->getType()Lcom/reandroid/graphics/AndroidColor$Type;

    move-result-object v0

    .line 220
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 226
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 227
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->alpha:I

    invoke-static {v3, v0, v2}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    :cond_1
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->red:I

    invoke-static {v3, v0, v2}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->green:I

    invoke-static {v3, v0, v2}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    iget v0, p0, Lcom/reandroid/graphics/AndroidColor;->blue:I

    invoke-static {v3, v0, v2}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 233
    iget-boolean p0, p0, Lcom/reandroid/graphics/AndroidColor;->upperCase:Z

    if-eqz p0, :cond_2

    .line 234
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor;->toHexString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
