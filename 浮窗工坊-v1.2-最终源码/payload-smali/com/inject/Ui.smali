.class final Lcom/inject/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    return-void
.end method

.method static accentText()I
    .locals 1

    .line 21
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xe2b128

    goto :goto_0

    :cond_0
    const v0, -0x804801

    :goto_0
    return v0
.end method

.method static bg()I
    .locals 1

    .line 12
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xa0806

    goto :goto_0

    :cond_0
    const v0, -0xece3d5

    :goto_0
    return v0
.end method

.method static bgAlpha()I
    .locals 1

    .line 13
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xd000001

    goto :goto_0

    :cond_0
    const v0, -0xdeee5da

    :goto_0
    return v0
.end method

.method static chip()I
    .locals 1

    .line 16
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x19140f

    goto :goto_0

    :cond_0
    const v0, -0xe4d8c8

    :goto_0
    return v0
.end method

.method static dim()I
    .locals 1

    .line 18
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xa49485

    goto :goto_0

    :cond_0
    const v0, -0x705941

    :goto_0
    return v0
.end method

.method static dpPx(Landroid/content/Context;I)I
    .locals 0

    .line 24
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static landscape(Landroid/content/Context;)Z
    .locals 1

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 29
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static light()Z
    .locals 2

    .line 9
    sget v0, Lcom/inject/BoSettings;->theme:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    :cond_0
    return v1
.end method

.method static panel()I
    .locals 1

    .line 14
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const v0, -0xf1e9da

    :goto_0
    return v0
.end method

.method static panelAlt()I
    .locals 1

    .line 15
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xd0a07

    goto :goto_0

    :cond_0
    const v0, -0xefe5d8

    :goto_0
    return v0
.end method

.method static panelHeight(Landroid/content/Context;)I
    .locals 1

    .line 78
    invoke-static {p0}, Lcom/inject/Ui;->panelSize(Landroid/content/Context;)[I

    move-result-object p0

    const/4 v0, 0x1

    aget p0, p0, v0

    return p0
.end method

.method private static panelSize(Landroid/content/Context;)[I
    .locals 7

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 35
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 36
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 37
    invoke-static {p0}, Lcom/inject/Ui;->statusBar(Landroid/content/Context;)I

    move-result v3

    .line 38
    iget v4, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v6, 0x10

    if-le v4, v5, :cond_0

    .line 40
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float v1, v1, v2

    const/16 v2, 0x2d0

    invoke-static {p0, v2}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-int v1, v1

    .line 41
    const/16 v2, 0x168

    invoke-static {p0, v2}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 42
    const/16 v2, 0xdc

    invoke-static {p0, v2}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v2

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v4, v3

    const/16 v3, 0x18

    invoke-static {p0, v3}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v3

    sub-int/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 43
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p0, v6}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    filled-new-array {p0, v2}, [I

    move-result-object p0

    return-object p0

    .line 47
    :cond_0
    invoke-static {p0, v6}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v1, v4

    .line 48
    sub-int/2addr v2, v3

    const/16 v4, 0x5a

    invoke-static {p0, v4}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v2, v4

    const/16 v4, 0x26c

    invoke-static {p0, v4}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 49
    if-lez v1, :cond_3

    if-lez v2, :cond_3

    .line 52
    int-to-float v4, v2

    int-to-float v5, v1

    div-float/2addr v4, v5

    .line 55
    iget v5, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v5, v3

    const/16 v3, 0x1e

    invoke-static {p0, v3}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v3

    sub-int/2addr v5, v3

    .line 56
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p0, v6}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v3

    sub-int/2addr v0, v3

    .line 59
    const/16 v3, 0xc8

    if-lt v5, v2, :cond_1

    .line 60
    nop

    .line 61
    goto :goto_0

    .line 63
    :cond_1
    invoke-static {p0, v3}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 64
    int-to-float v1, v2

    div-float/2addr v1, v4

    float-to-int v1, v1

    .line 66
    :goto_0
    if-le v1, v0, :cond_2

    .line 67
    nop

    .line 68
    int-to-float v1, v0

    mul-float v1, v1, v4

    float-to-int v2, v1

    goto :goto_1

    .line 66
    :cond_2
    move v0, v1

    .line 70
    :goto_1
    invoke-static {p0, v3}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p0, v3}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result p0

    invoke-static {p0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 50
    :cond_3
    const/16 v0, 0x140

    invoke-static {p0, v0}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result v0

    const/16 v1, 0x1e0

    invoke-static {p0, v1}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method static panelWidth(Landroid/content/Context;)I
    .locals 1

    .line 74
    invoke-static {p0}, Lcom/inject/Ui;->panelSize(Landroid/content/Context;)[I

    move-result-object p0

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method static panelX(Landroid/content/Context;)I
    .locals 1

    .line 83
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 84
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result p0

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    const/4 p0, 0x0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static panelY(Landroid/content/Context;)I
    .locals 2

    .line 88
    invoke-static {p0}, Lcom/inject/Ui;->statusBar(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x2c

    invoke-static {p0, v1}, Lcom/inject/Ui;->dpPx(Landroid/content/Context;I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method static statusBar(Landroid/content/Context;)I
    .locals 4

    .line 94
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 95
    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 96
    if-lez v1, :cond_0

    .line 97
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    if-lez v0, :cond_0

    return v0

    .line 101
    :cond_0
    goto :goto_0

    .line 100
    :catchall_0
    move-exception v0

    .line 102
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float p0, p0, v0

    float-to-int p0, p0

    return p0
.end method

.method static stroke()I
    .locals 1

    .line 19
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x1a000000

    goto :goto_0

    :cond_0
    const v0, 0x22ffffff

    :goto_0
    return v0
.end method

.method static strokeStrong()I
    .locals 1

    .line 20
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x33000000

    goto :goto_0

    :cond_0
    const v0, 0x33ffffff

    :goto_0
    return v0
.end method

.method static text()I
    .locals 1

    .line 17
    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xe9dfd5

    goto :goto_0

    :cond_0
    const v0, -0x170e01

    :goto_0
    return v0
.end method
