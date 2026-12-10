.class final Lcom/inject/Bg;
.super Ljava/lang/Object;
.source "Bg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/Bg$Img;
    }
.end annotation


# static fields
.field private static sBmp:Landroid/graphics/Bitmap;

.field private static sLoaded:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method static apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V
    .locals 0

    .line 55
    invoke-static {p0}, Lcom/inject/Bg;->bitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 56
    if-nez p0, :cond_0

    .line 57
    invoke-virtual {p1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 58
    return-void

    .line 60
    :cond_0
    new-instance p3, Lcom/inject/Bg$Img;

    invoke-direct {p3, p0, p2}, Lcom/inject/Bg$Img;-><init>(Landroid/graphics/Bitmap;I)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 61
    return-void
.end method

.method static available(Landroid/content/Context;)Z
    .locals 0

    .line 50
    invoke-static {p0}, Lcom/inject/Bg;->bitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static declared-synchronized bitmap(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 6

    const-class v0, Lcom/inject/Bg;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-boolean v1, Lcom/inject/Bg;->sLoaded:Z

    if-eqz v1, :cond_0

    sget-object p0, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    monitor-exit v0

    return-object p0

    .line 30
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/inject/Bg;->sLoaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 31
    nop

    .line 33
    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "bo_bg.png"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 34
    :try_start_3
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    sput-object v2, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;

    .line 35
    const-string v2, "BOInject"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bg loaded "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;

    if-nez v4, :cond_1

    const-string v4, "null"

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 39
    if-eqz p0, :cond_2

    .line 41
    goto :goto_2

    .line 36
    :catchall_0
    move-exception v2

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object p0, v1

    .line 37
    :goto_1
    :try_start_4
    sput-object v1, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 39
    if-eqz p0, :cond_2

    .line 41
    :goto_2
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 43
    :goto_3
    goto :goto_4

    .line 42
    :catchall_2
    move-exception p0

    goto :goto_3

    .line 46
    :cond_2
    :goto_4
    :try_start_6
    sget-object p0, Lcom/inject/Bg;->sBmp:Landroid/graphics/Bitmap;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    monitor-exit v0

    return-object p0

    .line 39
    :catchall_3
    move-exception v1

    if-eqz p0, :cond_3

    .line 41
    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 43
    goto :goto_5

    .line 42
    :catchall_4
    move-exception p0

    .line 45
    :cond_3
    :goto_5
    :try_start_8
    throw v1

    .line 28
    :goto_6
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    throw p0

    :catchall_5
    move-exception p0

    goto :goto_6
.end method
