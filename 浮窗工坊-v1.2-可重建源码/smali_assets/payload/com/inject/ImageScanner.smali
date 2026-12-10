.class final Lcom/inject/ImageScanner;
.super Ljava/lang/Object;
.source "ImageScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/ImageScanner$Shot;,
        Lcom/inject/ImageScanner$Progress;,
        Lcom/inject/ImageScanner$Result;
    }
.end annotation


# static fields
.field private static final CARRY:I = 0x10

.field static final DEBUG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile LAST_BOUNDS:Ljava/lang/String; = null

.field static final MAX_IMAGES:I = 0x78

.field private static final MAX_SCAN:J = 0x25800000L

.field private static final MAX_TRIES:I = 0x4b0

.field private static final READ_WIN:I = 0x100000


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    .line 22
    const-string v0, "?"

    sput-object v0, Lcom/inject/ImageScanner;->LAST_BOUNDS:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    return-void
.end method

.method private static addDrawable(Landroid/graphics/drawable/Drawable;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/util/List<",
            "Lcom/inject/ImageScanner$Shot;",
            ">;)V"
        }
    .end annotation

    .line 95
    nop

    .line 96
    :try_start_0
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 97
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    .line 96
    :cond_0
    const/4 p0, 0x0

    .line 99
    :goto_0
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 100
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    .line 101
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 102
    const/16 v0, 0x20

    if-lt v5, v0, :cond_3

    if-lt v6, v0, :cond_3

    .line 103
    nop

    .line 104
    const/16 v0, 0x1e0

    if-gt v5, v0, :cond_1

    if-gt v6, v0, :cond_1

    move-object v2, p0

    goto :goto_2

    .line 105
    :cond_1
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 106
    const/4 v1, 0x1

    const/4 v2, 0x1

    .line 107
    :goto_1
    div-int v3, v0, v2

    const/16 v4, 0x140

    if-le v3, v4, :cond_2

    mul-int/lit8 v2, v2, 0x2

    goto :goto_1

    .line 108
    :cond_2
    div-int v0, v5, v2

    div-int v2, v6, v2

    invoke-static {p0, v0, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    move-object v2, p0

    .line 110
    :goto_2
    new-instance v1, Lcom/inject/ImageScanner$Shot;

    const-string v8, "image/png"

    const-string v9, ".png"

    const-wide/16 v3, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v9}, Lcom/inject/ImageScanner$Shot;-><init>(Landroid/graphics/Bitmap;JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    goto :goto_3

    .line 102
    :cond_3
    return-void

    .line 99
    :cond_4
    return-void

    .line 111
    :catchall_0
    move-exception v0

    .line 113
    :goto_3
    return-void
.end method

.method private static decode([BIJI)Lcom/inject/ImageScanner$Shot;
    .locals 11

    .line 262
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, p4}, Lcom/inject/ImageScanner;->exactLength([BII)I

    move-result v0

    .line 263
    if-gtz v0, :cond_0

    move v8, p1

    goto :goto_0

    :cond_0
    move v8, v0

    .line 264
    :goto_0
    invoke-static {p1, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 265
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 266
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 267
    const/4 v4, 0x0

    invoke-static {p0, v4, v0, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 268
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/inject/ImageScanner;->LAST_BOUNDS:Ljava/lang/String;

    .line 269
    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v5, :cond_c

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v5, :cond_c

    .line 270
    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/16 v6, 0x2000

    if-gt v5, v6, :cond_b

    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gt v5, v6, :cond_b

    .line 272
    nop

    .line 273
    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, 0x1

    .line 274
    :goto_1
    div-int v7, v5, v6

    const/16 v9, 0xf0

    if-le v7, v9, :cond_1

    mul-int/lit8 v6, v6, 0x2

    goto :goto_1

    .line 276
    :cond_1
    nop

    .line 277
    filled-new-array {v0, v0, p1}, [I

    move-result-object p1

    .line 278
    move-object v3, v1

    const/4 v0, 0x0

    const/4 v5, 0x1

    :goto_2
    const/4 v7, 0x3

    if-ge v0, v7, :cond_3

    if-nez v3, :cond_3

    .line 279
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 280
    iput v6, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 281
    if-eq v0, v5, :cond_2

    sget-object v7, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v7, v3, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 282
    :cond_2
    aget v7, p1, v0

    invoke-static {p0, v4, v7, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 278
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 284
    :cond_3
    if-nez v3, :cond_4

    return-object v1

    .line 285
    :cond_4
    const/4 p0, 0x2

    if-ne p4, v5, :cond_5

    const-string p1, "image/png"

    goto :goto_3

    :cond_5
    if-ne p4, p0, :cond_6

    const-string p1, "image/jpeg"

    :goto_3
    move-object v9, p1

    goto :goto_5

    .line 286
    :cond_6
    if-ne p4, v7, :cond_7

    const-string p1, "image/gif"

    goto :goto_4

    :cond_7
    const-string p1, "image/webp"

    :goto_4
    move-object v9, p1

    .line 287
    :goto_5
    if-ne p4, v5, :cond_8

    const-string p0, ".png"

    goto :goto_6

    :cond_8
    if-ne p4, p0, :cond_9

    const-string p0, ".jpg"

    goto :goto_6

    :cond_9
    if-ne p4, v7, :cond_a

    const-string p0, ".gif"

    goto :goto_6

    :cond_a
    const-string p0, ".webp"

    :goto_6
    move-object v10, p0

    .line 288
    move-object p0, v2

    new-instance v2, Lcom/inject/ImageScanner$Shot;

    iget v6, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    move-wide v4, p2

    invoke-direct/range {v2 .. v10}, Lcom/inject/ImageScanner$Shot;-><init>(Landroid/graphics/Bitmap;JIIILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 270
    :cond_b
    return-object v1

    .line 269
    :cond_c
    return-object v1

    .line 289
    :catchall_0
    move-exception v0

    .line 290
    return-object v1
.end method

.method private static exactLength([BII)I
    .locals 6

    .line 297
    const/4 v0, 0x4

    const/16 v1, 0xff

    if-ne p2, v0, :cond_0

    const/16 v2, 0x8

    if-lt p1, v2, :cond_0

    .line 298
    :try_start_0
    aget-byte v0, p0, v0

    and-int/2addr v0, v1

    const/4 v3, 0x5

    aget-byte v3, p0, v3

    and-int/2addr v3, v1

    shl-int/2addr v3, v2

    or-int/2addr v0, v3

    const/4 v3, 0x6

    aget-byte v3, p0, v3

    and-int/2addr v3, v1

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v0, v3

    const/4 v3, 0x7

    aget-byte v3, p0, v3

    and-int/2addr v3, v1

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v0, v3

    .line 299
    add-int/2addr v0, v2

    .line 300
    if-lez v0, :cond_0

    if-gt v0, p1, :cond_0

    return v0

    .line 302
    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p2, v2, :cond_2

    .line 303
    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v2, 0x8

    if-gt v3, p1, :cond_2

    .line 304
    aget-byte v4, p0, v2

    const/16 v5, 0x49

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p0, v4

    const/16 v5, 0x45

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, p0, v4

    const/16 v5, 0x4e

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v2, 0x3

    aget-byte v4, p0, v4

    const/16 v5, 0x44

    if-ne v4, v5, :cond_1

    .line 305
    return v3

    .line 303
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 309
    :cond_2
    const/4 v2, 0x2

    if-ne p2, v2, :cond_4

    .line 310
    nop

    :goto_1
    add-int/lit8 p2, v0, 0x2

    if-gt p2, p1, :cond_4

    .line 311
    aget-byte v2, p0, v0

    and-int/2addr v2, v1

    if-ne v2, v1, :cond_3

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/2addr v2, v1

    const/16 v3, 0xd9

    if-ne v2, v3, :cond_3

    .line 312
    return p2

    .line 310
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 316
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 317
    :cond_4
    nop

    .line 318
    :goto_2
    return p1
.end method

.method static fromViews(Landroid/app/Activity;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/inject/ImageScanner$Shot;",
            ">;"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 66
    if-nez p0, :cond_0

    return-object v0

    .line 68
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 69
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/inject/ImageScanner;->walk(Landroid/view/View;Ljava/util/List;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    goto :goto_0

    .line 70
    :catchall_0
    move-exception p0

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "views: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "BOInject"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :goto_0
    return-object v0
.end method

.method static keyOf(Landroid/graphics/Bitmap;II)J
    .locals 9

    .line 116
    int-to-long v0, p1

    const/16 p1, 0x14

    shl-long/2addr v0, p1

    const-wide v2, -0x340d631b7bdddcdbL    # -7.302176725335867E57

    xor-long/2addr v0, v2

    int-to-long p1, p2

    const/4 v2, 0x4

    shl-long/2addr p1, v2

    xor-long/2addr v0, p1

    .line 117
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 118
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    .line 119
    if-lez p1, :cond_2

    if-lez p2, :cond_2

    .line 120
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    .line 121
    add-int/lit8 v5, p2, -0x1

    mul-int v6, v3, p2

    div-int/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 122
    const/4 v6, 0x0

    :goto_1
    if-ge v6, v4, :cond_0

    .line 123
    add-int/lit8 v7, p1, -0x1

    mul-int v8, v6, p1

    div-int/2addr v8, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 124
    invoke-virtual {p0, v7, v5}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    int-to-long v7, v7

    xor-long/2addr v0, v7

    .line 125
    const-wide v7, 0x100000001b3L

    mul-long v0, v0, v7

    .line 122
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 120
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 128
    :cond_1
    return-wide v0

    .line 119
    :cond_2
    return-wide v0
.end method

.method private static pixelKey(Lcom/inject/ImageScanner$Shot;)J
    .locals 11

    .line 206
    iget v0, p0, Lcom/inject/ImageScanner$Shot;->w:I

    int-to-long v0, v0

    const/16 v2, 0x14

    shl-long/2addr v0, v2

    const-wide v2, -0x340d631b7bdddcdbL    # -7.302176725335867E57

    xor-long/2addr v0, v2

    iget v2, p0, Lcom/inject/ImageScanner$Shot;->h:I

    int-to-long v2, v2

    const/4 v4, 0x4

    shl-long/2addr v2, v4

    xor-long/2addr v0, v2

    .line 207
    iget-object p0, p0, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    .line 208
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 209
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 210
    if-lez v2, :cond_2

    if-lez v3, :cond_2

    .line 211
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0x8

    if-ge v5, v6, :cond_1

    .line 212
    add-int/lit8 v7, v3, -0x1

    mul-int v8, v5, v3

    div-int/2addr v8, v6

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 213
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v6, :cond_0

    .line 214
    add-int/lit8 v9, v2, -0x1

    mul-int v10, v8, v2

    div-int/2addr v10, v6

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 215
    invoke-virtual {p0, v9, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v9

    int-to-long v9, v9

    xor-long/2addr v0, v9

    .line 216
    const-wide v9, 0x100000001b3L

    mul-long v0, v0, v9

    .line 213
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 211
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 219
    :cond_1
    return-wide v0

    .line 210
    :cond_2
    return-wide v0
.end method

.method static scan(Lcom/inject/ImageScanner$Progress;)Lcom/inject/ImageScanner$Result;
    .locals 31

    .line 132
    move-object/from16 v0, p0

    sget-object v1, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 133
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 134
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 135
    const v3, 0x100010

    new-array v3, v3, [B

    .line 136
    const/high16 v4, 0x100000

    new-array v4, v4, [B

    .line 137
    nop

    .line 138
    nop

    .line 139
    nop

    .line 141
    invoke-static {}, Lcom/inject/Mem;->readableRanges()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [J

    .line 142
    aget-wide v13, v11, v8

    .line 143
    const/4 v15, 0x0

    .line 144
    :goto_1
    const/16 v16, 0x1

    aget-wide v17, v11, v16

    cmp-long v19, v13, v17

    if-gez v19, :cond_f

    .line 145
    const-wide/32 v17, 0x25800000

    cmp-long v19, v6, v17

    if-gtz v19, :cond_d

    const/16 v17, 0x14

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v12

    const/16 v8, 0x78

    if-lt v12, v8, :cond_0

    move v12, v9

    goto/16 :goto_8

    .line 149
    :cond_0
    aget-wide v19, v11, v16

    move v12, v9

    sub-long v8, v19, v13

    move/from16 v20, v10

    move-object/from16 v19, v11

    const-wide/32 v10, 0x100000

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v9, v8

    .line 150
    const/16 v8, 0x10

    invoke-static {v13, v14, v3, v8, v9}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v22

    .line 151
    if-gtz v22, :cond_1

    .line 152
    int-to-long v8, v9

    add-long/2addr v13, v8

    .line 153
    nop

    .line 154
    move v9, v12

    move-object/from16 v11, v19

    move/from16 v10, v20

    const/4 v8, 0x0

    const/4 v15, 0x0

    goto :goto_1

    .line 156
    :cond_1
    add-int v8, v15, v22

    .line 157
    int-to-long v10, v15

    sub-long v10, v13, v10

    .line 158
    move-object/from16 v22, v5

    move/from16 v15, v20

    const/4 v5, 0x0

    :goto_2
    move-wide/from16 v23, v10

    add-int/lit8 v10, v5, 0x10

    if-gt v10, v8, :cond_b

    .line 159
    invoke-static {v3, v5, v8}, Lcom/inject/ImageScanner;->sigType([BII)I

    move-result v10

    .line 160
    if-nez v10, :cond_2

    move/from16 v26, v8

    move/from16 v25, v9

    move/from16 v20, v12

    move-wide/from16 v27, v13

    goto :goto_3

    .line 161
    :cond_2
    move/from16 v20, v12

    int-to-long v11, v5

    add-long v11, v23, v11

    .line 162
    aget-wide v25, v19, v16

    move-wide/from16 v27, v13

    sub-long v13, v25, v11

    move/from16 v26, v8

    move/from16 v25, v9

    const-wide/32 v8, 0x100000

    invoke-static {v8, v9, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    long-to-int v14, v13

    .line 163
    const/16 v13, 0x20

    if-ge v14, v13, :cond_3

    goto :goto_3

    .line 164
    :cond_3
    const/4 v8, 0x0

    invoke-static {v11, v12, v4, v8, v14}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v9

    .line 165
    if-ge v9, v13, :cond_4

    .line 158
    :goto_3
    move-object/from16 v29, v4

    move/from16 v30, v5

    move/from16 v12, v20

    const/16 v5, 0x78

    goto/16 :goto_6

    .line 166
    :cond_4
    add-int/lit8 v8, v20, 0x1

    .line 167
    const/16 v13, 0x4b0

    if-lt v15, v13, :cond_5

    move-object/from16 v29, v4

    move v9, v8

    goto/16 :goto_7

    .line 168
    :cond_5
    add-int/lit8 v15, v15, 0x1

    .line 169
    invoke-static {v4, v9, v11, v12, v10}, Lcom/inject/ImageScanner;->decode([BIJI)Lcom/inject/ImageScanner$Shot;

    move-result-object v13

    .line 170
    sget-object v14, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    move-object/from16 v29, v4

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 171
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 172
    if-nez v13, :cond_6

    const-string v12, "\u89e3\u7801\u5931\u8d25"

    move/from16 v30, v5

    goto :goto_4

    :cond_6
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v30, v5

    const-string v5, "OK "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v12, v13, Lcom/inject/ImageScanner$Shot;->w:I

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, "x"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v12, v13, Lcom/inject/ImageScanner$Shot;->h:I

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, " len="

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v12, v13, Lcom/inject/ImageScanner$Shot;->encLen:I

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_4
    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/16 v18, 0x0

    aput-object v11, v5, v18

    aput-object v10, v5, v16

    const/4 v10, 0x2

    aput-object v9, v5, v10

    sget-object v9, Lcom/inject/ImageScanner;->LAST_BOUNDS:Ljava/lang/String;

    const/4 v10, 0x3

    aput-object v9, v5, v10

    const/4 v9, 0x4

    aput-object v12, v5, v9

    .line 170
    const-string v9, "0x%08X st=%d read=%d bounds=%s %s"

    invoke-static {v4, v9, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    if-eqz v13, :cond_9

    .line 174
    invoke-static {v13}, Lcom/inject/ImageScanner;->pixelKey(Lcom/inject/ImageScanner$Shot;)J

    move-result-wide v4

    .line 175
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_8

    .line 176
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 177
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    if-eqz v0, :cond_7

    .line 179
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u627e\u5230 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u5f20\uff08\u626b\u63cf "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-long v9, v6, v17

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " MB\uff09"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Lcom/inject/ImageScanner$Progress;->onProgress(Ljava/lang/String;)V

    .line 181
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x78

    if-lt v4, v5, :cond_a

    .line 182
    new-instance v0, Lcom/inject/ImageScanner$Result;

    invoke-direct {v0, v1, v8, v6, v7}, Lcom/inject/ImageScanner$Result;-><init>(Ljava/util/List;IJ)V

    return-object v0

    .line 175
    :cond_8
    const/16 v5, 0x78

    goto :goto_5

    .line 173
    :cond_9
    const/16 v5, 0x78

    .line 158
    :cond_a
    :goto_5
    move v12, v8

    :goto_6
    add-int/lit8 v4, v30, 0x1

    move v5, v4

    move-wide/from16 v10, v23

    move/from16 v9, v25

    move/from16 v8, v26

    move-wide/from16 v13, v27

    move-object/from16 v4, v29

    goto/16 :goto_2

    :cond_b
    move-object/from16 v29, v4

    move/from16 v26, v8

    move/from16 v25, v9

    move/from16 v20, v12

    move-wide/from16 v27, v13

    move/from16 v9, v20

    .line 187
    :goto_7
    move/from16 v4, v26

    const/16 v5, 0x10

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 188
    sub-int v8, v4, v5

    const/4 v4, 0x0

    invoke-static {v3, v8, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 189
    nop

    .line 190
    move/from16 v8, v25

    int-to-long v10, v8

    add-long v13, v27, v10

    .line 191
    add-long/2addr v6, v10

    .line 192
    if-eqz v0, :cond_c

    const-wide/32 v20, 0x4000000

    rem-long v20, v6, v20

    cmp-long v8, v20, v10

    if-gez v8, :cond_c

    .line 193
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u626b\u63cf\u4e2d "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    shr-long v10, v6, v17

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " MB\uff0c\u5df2\u627e\u5230 "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " \u5f20"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Lcom/inject/ImageScanner$Progress;->onProgress(Ljava/lang/String;)V

    .line 195
    :cond_c
    move v10, v15

    move-object/from16 v11, v19

    move-object/from16 v4, v29

    const/4 v8, 0x0

    move v15, v5

    move-object/from16 v5, v22

    goto/16 :goto_1

    .line 145
    :cond_d
    move v12, v9

    const/16 v17, 0x14

    .line 146
    :goto_8
    if-eqz v0, :cond_e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fbe\u5230\u4e0a\u9650\uff0c\u5df2\u626b\u63cf "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-long v3, v6, v17

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/inject/ImageScanner$Progress;->onProgress(Ljava/lang/String;)V

    .line 147
    :cond_e
    new-instance v0, Lcom/inject/ImageScanner$Result;

    invoke-direct {v0, v1, v12, v6, v7}, Lcom/inject/ImageScanner$Result;-><init>(Ljava/util/List;IJ)V

    return-object v0

    .line 196
    :cond_f
    move-object/from16 v29, v4

    move-object/from16 v22, v5

    move v12, v9

    move/from16 v20, v10

    const/4 v4, 0x0

    move-object/from16 v4, v29

    const/4 v8, 0x0

    goto/16 :goto_0

    .line 197
    :cond_10
    const/16 v17, 0x14

    if-eqz v0, :cond_11

    .line 198
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u626b\u63cf\u5b8c\u6210\uff1a\u5171 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-long v3, v6, v17

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB\uff0c\u627e\u5230 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u5f20\uff0c\u5019\u9009 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/inject/ImageScanner$Progress;->onProgress(Ljava/lang/String;)V

    .line 201
    :cond_11
    new-instance v0, Lcom/inject/ImageScanner$Result;

    invoke-direct {v0, v1, v9, v6, v7}, Lcom/inject/ImageScanner$Result;-><init>(Ljava/util/List;IJ)V

    return-object v0
.end method

.method private static sigType([BII)I
    .locals 9

    .line 223
    aget-byte v0, p0, p1

    const/16 v1, 0xff

    and-int/2addr v0, v1

    .line 224
    const/16 v2, 0x89

    const/16 v3, 0x52

    const/16 v4, 0x50

    const/16 v5, 0x47

    const/16 v6, 0x49

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ne v0, v2, :cond_1

    .line 225
    add-int/lit8 v0, p1, 0x10

    if-gt v0, p2, :cond_0

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    if-ne p2, v4, :cond_0

    add-int/lit8 p2, p1, 0x2

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    const/16 v0, 0x4e

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0x3

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    if-ne p2, v5, :cond_0

    add-int/lit8 p2, p1, 0x4

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    const/16 v0, 0xd

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0x5

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    const/16 v0, 0xa

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0x6

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    const/16 v2, 0x1a

    if-ne p2, v2, :cond_0

    add-int/lit8 p2, p1, 0x7

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0xc

    aget-byte p2, p0, p2

    if-ne p2, v6, :cond_0

    add-int/lit8 p2, p1, 0xd

    aget-byte p2, p0, p2

    const/16 v0, 0x48

    if-ne p2, v0, :cond_0

    add-int/lit8 p2, p1, 0xe

    aget-byte p2, p0, p2

    const/16 v0, 0x44

    if-ne p2, v0, :cond_0

    add-int/lit8 p1, p1, 0xf

    aget-byte p0, p0, p1

    if-ne p0, v3, :cond_0

    .line 230
    return v7

    .line 232
    :cond_0
    return v8

    .line 234
    :cond_1
    const/4 v2, 0x3

    if-ne v0, v1, :cond_8

    .line 235
    add-int/lit8 v0, p1, 0x4

    if-le v0, p2, :cond_2

    return v8

    .line 236
    :cond_2
    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    const/16 v0, 0xd8

    if-ne p2, v0, :cond_7

    add-int/lit8 p2, p1, 0x2

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    if-ne p2, v1, :cond_7

    .line 237
    add-int/2addr p1, v2

    aget-byte p0, p0, p1

    and-int/2addr p0, v1

    .line 238
    const/16 p1, 0xe0

    if-lt p0, p1, :cond_3

    const/16 p1, 0xef

    if-le p0, p1, :cond_5

    :cond_3
    const/16 p1, 0xdb

    if-eq p0, p1, :cond_5

    const/16 p1, 0xc0

    if-lt p0, p1, :cond_4

    const/16 p1, 0xcf

    if-le p0, p1, :cond_5

    :cond_4
    const/16 p1, 0xfe

    if-eq p0, p1, :cond_5

    const/4 v7, 0x0

    .line 239
    :cond_5
    if-eqz v7, :cond_6

    const/4 v8, 0x2

    :cond_6
    return v8

    .line 236
    :cond_7
    return v8

    .line 241
    :cond_8
    const/16 v7, 0x46

    if-ne v0, v5, :cond_b

    .line 242
    add-int/lit8 v0, p1, 0x6

    if-gt v0, p2, :cond_a

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    if-ne p2, v6, :cond_a

    add-int/lit8 p2, p1, 0x2

    aget-byte p2, p0, p2

    if-ne p2, v7, :cond_a

    add-int/lit8 p2, p1, 0x3

    aget-byte p2, p0, p2

    const/16 v0, 0x38

    if-ne p2, v0, :cond_a

    add-int/lit8 p2, p1, 0x4

    aget-byte v0, p0, p2

    const/16 v1, 0x39

    if-eq v0, v1, :cond_9

    aget-byte p2, p0, p2

    const/16 v0, 0x37

    if-ne p2, v0, :cond_a

    :cond_9
    add-int/lit8 p1, p1, 0x5

    aget-byte p0, p0, p1

    const/16 p1, 0x61

    if-ne p0, p1, :cond_a

    .line 244
    return v2

    .line 246
    :cond_a
    return v8

    .line 248
    :cond_b
    if-ne v0, v3, :cond_e

    .line 249
    add-int/lit8 v0, p1, 0xc

    if-gt v0, p2, :cond_d

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    if-ne p2, v6, :cond_d

    add-int/lit8 p2, p1, 0x2

    aget-byte p2, p0, p2

    if-ne p2, v7, :cond_d

    add-int/lit8 p2, p1, 0x3

    aget-byte p2, p0, p2

    if-ne p2, v7, :cond_d

    add-int/lit8 p2, p1, 0x8

    aget-byte p2, p0, p2

    const/16 v0, 0x57

    if-ne p2, v0, :cond_d

    add-int/lit8 p2, p1, 0x9

    aget-byte p2, p0, p2

    const/16 v0, 0x45

    if-ne p2, v0, :cond_d

    add-int/lit8 p2, p1, 0xa

    aget-byte p2, p0, p2

    const/16 v0, 0x42

    if-ne p2, v0, :cond_d

    add-int/lit8 p2, p1, 0xb

    aget-byte p2, p0, p2

    if-ne p2, v4, :cond_d

    .line 251
    add-int/lit8 p2, p1, 0x4

    aget-byte p2, p0, p2

    and-int/2addr p2, v1

    add-int/lit8 v0, p1, 0x5

    aget-byte v0, p0, v0

    and-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    add-int/lit8 v0, p1, 0x6

    aget-byte v0, p0, v0

    and-int/2addr v0, v1

    const/16 v2, 0x10

    shl-int/2addr v0, v2

    or-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x7

    aget-byte p0, p0, p1

    and-int/2addr p0, v1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p2, p0

    .line 253
    if-le p2, v2, :cond_c

    const/high16 p0, 0x4000000

    if-ge p2, p0, :cond_c

    const/4 v8, 0x4

    :cond_c
    return v8

    .line 255
    :cond_d
    return v8

    .line 257
    :cond_e
    return v8
.end method

.method private static walk(Landroid/view/View;Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/inject/ImageScanner$Shot;",
            ">;I)V"
        }
    .end annotation

    .line 77
    if-eqz p0, :cond_2

    const/16 v0, 0x3c

    if-gt p2, v0, :cond_2

    .line 79
    :try_start_0
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 80
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/inject/ImageScanner;->addDrawable(Landroid/graphics/drawable/Drawable;Ljava/util/List;)V

    .line 82
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/inject/ImageScanner;->addDrawable(Landroid/graphics/drawable/Drawable;Ljava/util/List;)V

    .line 83
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 84
    check-cast p0, Landroid/view/ViewGroup;

    .line 85
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 86
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lcom/inject/ImageScanner;->walk(Landroid/view/View;Ljava/util/List;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 90
    :cond_1
    goto :goto_1

    .line 89
    :catchall_0
    move-exception p0

    .line 91
    :goto_1
    return-void

    .line 77
    :cond_2
    return-void
.end method
