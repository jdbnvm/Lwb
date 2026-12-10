.class public final Lcom/bo/injector/PreviewOverlay;
.super Ljava/lang/Object;
.source "PreviewOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bo/injector/PreviewOverlay$BallView;,
        Lcom/bo/injector/PreviewOverlay$CropDrawable;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatCraft"


# instance fields
.field private final alphaPct:I

.field private final ballPng:[B

.field private final bgPng:[B

.field private final ctx:Landroid/content/Context;

.field private light:Z

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private menu:Landroid/widget/LinearLayout;

.field private menuOpen:Z

.field private root:Landroid/widget/FrameLayout;

.field private shown:Z

.field private final sizeDp:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetalphaPct(Lcom/bo/injector/PreviewOverlay;)I
    .locals 0

    iget p0, p0, Lcom/bo/injector/PreviewOverlay;->alphaPct:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetballPng(Lcom/bo/injector/PreviewOverlay;)[B
    .locals 0

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->ballPng:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lcom/bo/injector/PreviewOverlay;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlight(Lcom/bo/injector/PreviewOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlp(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetroot(Lcom/bo/injector/PreviewOverlay;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->root:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwm(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputlight(Lcom/bo/injector/PreviewOverlay;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mdecode(Lcom/bo/injector/PreviewOverlay;[B)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1}, Lcom/bo/injector/PreviewOverlay;->decode([B)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/bo/injector/PreviewOverlay;F)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstyleMenu(Lcom/bo/injector/PreviewOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/bo/injector/PreviewOverlay;->styleMenu()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleMenu(Lcom/bo/injector/PreviewOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/bo/injector/PreviewOverlay;->toggleMenu()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[B[BII)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    .line 55
    iput-object p2, p0, Lcom/bo/injector/PreviewOverlay;->ballPng:[B

    .line 56
    iput-object p3, p0, Lcom/bo/injector/PreviewOverlay;->bgPng:[B

    .line 57
    iput p4, p0, Lcom/bo/injector/PreviewOverlay;->sizeDp:I

    .line 58
    iput p5, p0, Lcom/bo/injector/PreviewOverlay;->alphaPct:I

    .line 59
    const-string p2, "window"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/bo/injector/PreviewOverlay;->wm:Landroid/view/WindowManager;

    return-void
.end method

.method private asset(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 269
    :try_start_0
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private build()V
    .locals 4

    .line 109
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bo/injector/PreviewOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    .line 110
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 112
    new-instance v0, Lcom/bo/injector/PreviewOverlay$BallView;

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/bo/injector/PreviewOverlay$BallView;-><init>(Lcom/bo/injector/PreviewOverlay;Landroid/content/Context;)V

    .line 113
    iget v1, p0, Lcom/bo/injector/PreviewOverlay;->sizeDp:I

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v1

    .line 114
    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    invoke-direct {p0}, Lcom/bo/injector/PreviewOverlay;->buildMenu()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 117
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 118
    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x43960000    # 300.0f

    invoke-direct {p0, v3}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result p0

    const/4 v3, -0x2

    invoke-direct {v2, p0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildMenu()Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v0, p0

    .line 122
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 123
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 124
    invoke-direct {v0, v3}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 126
    iget-object v3, v0, Lcom/bo/injector/PreviewOverlay;->bgPng:[B

    invoke-direct {v0, v3}, Lcom/bo/injector/PreviewOverlay;->decode([B)Landroid/graphics/Bitmap;

    move-result-object v3

    const/high16 v4, 0x41900000    # 18.0f

    if-eqz v3, :cond_0

    .line 128
    new-instance v6, Lcom/bo/injector/PreviewOverlay$CropDrawable;

    invoke-direct {v0, v4}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v4

    invoke-direct {v6, v3, v4}, Lcom/bo/injector/PreviewOverlay$CropDrawable;-><init>(Landroid/graphics/Bitmap;I)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 130
    :cond_0
    iget-boolean v3, v0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz v3, :cond_1

    const v3, -0xa0a0806

    goto :goto_0

    :cond_1
    const v3, -0xdece3d5

    :goto_0
    invoke-direct {v0, v4}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v4

    const/high16 v6, 0x33000000

    invoke-direct {v0, v3, v4, v6}, Lcom/bo/injector/PreviewOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    const/4 v3, 0x4

    .line 134
    new-array v4, v3, [Ljava/lang/String;

    const-string v6, "\u5185\u5b58\u5de5\u5177"

    const/4 v7, 0x0

    aput-object v6, v4, v7

    const-string v6, "\u56fe\u7247\u67e5\u770b\u5668"

    aput-object v6, v4, v2

    const-string v6, "\u6587\u4ef6"

    const/4 v8, 0x2

    aput-object v6, v4, v8

    const-string v6, "\u7f51\u7edc\u76d1\u542c"

    const/4 v9, 0x3

    aput-object v6, v4, v9

    .line 135
    new-array v6, v3, [Ljava/lang/String;

    const-string v10, "\u641c\u7d22 / \u4fee\u6539 / \u51bb\u7ed3\u8fdb\u7a0b\u5185\u5b58"

    aput-object v10, v6, v7

    const-string v10, "\u5185\u5b58 + \u754c\u9762\u4e0a\u7684\u56fe\u7247"

    aput-object v10, v6, v2

    const-string v10, "\u6253\u5f00\u7684\u6587\u4ef6 / \u5185\u5b58\u6620\u5c04 / \u5e94\u7528\u76ee\u5f55"

    aput-object v10, v6, v8

    const-string v10, "\u67e5\u770b\u8bf7\u6c42\u7f51\u5740\u3001\u8bf7\u6c42\u4f53\u4e0e\u54cd\u5e94"

    aput-object v10, v6, v9

    .line 137
    new-array v10, v3, [Ljava/lang/String;

    const-string v11, "icon_mem.png"

    aput-object v11, v10, v7

    const-string v11, "icon_img.png"

    aput-object v11, v10, v2

    const-string v11, "icon_file.png"

    aput-object v11, v10, v8

    const-string v11, "icon_net.png"

    aput-object v11, v10, v9

    move v9, v7

    :goto_2
    if-ge v9, v3, :cond_5

    .line 139
    aget-object v11, v4, v9

    .line 140
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 142
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v13, 0x40800000    # 4.0f

    .line 143
    invoke-direct {v0, v13}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v14

    const/high16 v15, 0x41100000    # 9.0f

    invoke-direct {v0, v15}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v3

    invoke-direct {v0, v13}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v15}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v15

    invoke-virtual {v12, v14, v3, v13, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 144
    new-instance v3, Lcom/bo/injector/PreviewOverlay$1;

    invoke-direct {v3, v0, v11}, Lcom/bo/injector/PreviewOverlay$1;-><init>(Lcom/bo/injector/PreviewOverlay;Ljava/lang/String;)V

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    new-instance v3, Landroid/widget/ImageView;

    iget-object v13, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 152
    aget-object v13, v10, v9

    invoke-direct {v0, v13}, Lcom/bo/injector/PreviewOverlay;->asset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v13

    if-eqz v13, :cond_2

    .line 154
    invoke-virtual {v3, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 155
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_3

    :cond_2
    const/high16 v13, 0x41000000    # 8.0f

    .line 157
    invoke-direct {v0, v13}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v13

    const v14, -0xc47d0a

    invoke-direct {v0, v14, v13, v7}, Lcom/bo/injector/PreviewOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v3, v13}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 159
    :goto_3
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42080000    # 34.0f

    invoke-direct {v0, v14}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    invoke-direct {v0, v5}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v13

    invoke-virtual {v3, v13, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 164
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41700000    # 15.0f

    .line 166
    invoke-virtual {v13, v8, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 167
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 168
    iget-boolean v11, v0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz v11, :cond_3

    const v11, -0xe9dfd5

    goto :goto_4

    :cond_3
    const v11, -0x170e01

    :goto_4
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    new-instance v11, Landroid/widget/TextView;

    iget-object v13, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v11, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    aget-object v13, v6, v9

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41300000    # 11.0f

    .line 172
    invoke-virtual {v11, v8, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 173
    iget-boolean v13, v0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz v13, :cond_4

    const v13, -0xa49485

    goto :goto_5

    :cond_4
    const v13, -0x705941

    :goto_5
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 174
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v11, v7, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x4

    goto/16 :goto_2

    .line 179
    :cond_5
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 180
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 181
    invoke-direct {v0, v3}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v3

    invoke-virtual {v2, v7, v3, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 183
    iget-boolean v3, v0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz v3, :cond_6

    const-string v3, "\u5207\u56de\u6df1\u8272"

    goto :goto_6

    :cond_6
    const-string v3, "\u5207\u5230\u4eae\u8272"

    :goto_6
    invoke-direct {v0, v3}, Lcom/bo/injector/PreviewOverlay;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 184
    new-instance v4, Lcom/bo/injector/PreviewOverlay$2;

    invoke-direct {v4, v0}, Lcom/bo/injector/PreviewOverlay$2;-><init>(Lcom/bo/injector/PreviewOverlay;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    const-string v3, "\u5173\u95ed\u9884\u89c8"

    invoke-direct {v0, v3}, Lcom/bo/injector/PreviewOverlay;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 194
    new-instance v4, Lcom/bo/injector/PreviewOverlay$3;

    invoke-direct {v4, v0}, Lcom/bo/injector/PreviewOverlay$3;-><init>(Lcom/bo/injector/PreviewOverlay;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 236
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    .line 238
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 239
    iget-boolean p1, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz p1, :cond_0

    const p1, -0xe9dfd5

    goto :goto_0

    :cond_0
    const p1, -0x170e01

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 240
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 241
    invoke-direct {p0, p1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 242
    iget-boolean p1, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz p1, :cond_1

    const p1, -0x19140f

    goto :goto_1

    :cond_1
    const p1, -0xe4d8c8

    :goto_1
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2}, Lcom/bo/injector/PreviewOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 243
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 245
    invoke-direct {p0, v1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 246
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private decode([B)Landroid/graphics/Bitmap;
    .locals 2

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 261
    :cond_0
    :try_start_0
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method private dp(F)I
    .locals 0

    .line 276
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private params()Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 94
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x228

    const/4 v5, -0x3

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x7f6

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v1, 0x800033

    .line 102
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/high16 v1, 0x41800000    # 16.0f

    .line 103
    invoke-direct {p0, v1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/high16 v1, 0x43480000    # 200.0f

    .line 104
    invoke-direct {p0, v1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v0
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 251
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 252
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    .line 253
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p3, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 254
    invoke-direct {p0, p1}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private styleMenu()V
    .locals 8

    .line 206
    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    .line 207
    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay;->bgPng:[B

    invoke-direct {p0, v0}, Lcom/bo/injector/PreviewOverlay;->decode([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 211
    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41900000    # 18.0f

    if-eqz v0, :cond_0

    .line 209
    new-instance v3, Lcom/bo/injector/PreviewOverlay$CropDrawable;

    invoke-direct {p0, v2}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v2

    invoke-direct {v3, v0, v2}, Lcom/bo/injector/PreviewOverlay$CropDrawable;-><init>(Landroid/graphics/Bitmap;I)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 211
    :cond_0
    iget-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-eqz v0, :cond_1

    const v0, -0xa0a0806

    goto :goto_0

    :cond_1
    const v0, -0xdece3d5

    :goto_0
    invoke-direct {p0, v2}, Lcom/bo/injector/PreviewOverlay;->dp(F)I

    move-result v2

    const/high16 v3, 0x33000000

    invoke-direct {p0, v0, v2, v3}, Lcom/bo/injector/PreviewOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    const/4 v0, 0x0

    move v1, v0

    .line 213
    :goto_2
    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 214
    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 215
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    .line 216
    check-cast v2, Landroid/widget/LinearLayout;

    move v3, v0

    .line 217
    :goto_3
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 218
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 219
    instance-of v5, v4, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_6

    .line 220
    check-cast v4, Landroid/widget/LinearLayout;

    move v5, v0

    .line 221
    :goto_4
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 222
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 223
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_5

    .line 224
    check-cast v6, Landroid/widget/TextView;

    .line 226
    iget-boolean v7, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    if-nez v5, :cond_3

    if-eqz v7, :cond_2

    const v7, -0xe9dfd5

    goto :goto_5

    :cond_2
    const v7, -0x170e01

    goto :goto_5

    :cond_3
    if-eqz v7, :cond_4

    const v7, -0xa49485

    goto :goto_5

    :cond_4
    const v7, -0x705941

    .line 224
    :goto_5
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    return-void
.end method

.method private toggleMenu()V
    .locals 2

    .line 280
    iget-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->menuOpen:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p0, Lcom/bo/injector/PreviewOverlay;->menuOpen:Z

    .line 281
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public hide()V
    .locals 3

    .line 75
    iget-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "remove: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FloatCraft"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->shown:Z

    .line 82
    iput-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->menuOpen:Z

    return-void
.end method

.method public isShown()Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/bo/injector/PreviewOverlay;->shown:Z

    return p0
.end method

.method public setLight(Z)V
    .locals 0

    .line 86
    iput-boolean p1, p0, Lcom/bo/injector/PreviewOverlay;->light:Z

    .line 87
    iget-object p1, p0, Lcom/bo/injector/PreviewOverlay;->menu:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/bo/injector/PreviewOverlay;->styleMenu()V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 3

    .line 67
    iget-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-direct {p0}, Lcom/bo/injector/PreviewOverlay;->build()V

    .line 69
    invoke-direct {p0}, Lcom/bo/injector/PreviewOverlay;->params()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/bo/injector/PreviewOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 70
    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay;->root:Landroid/widget/FrameLayout;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lcom/bo/injector/PreviewOverlay;->shown:Z

    return-void
.end method
