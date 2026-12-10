.class final Lcom/inject/ToolMenuWindow;
.super Ljava/lang/Object;
.source "ToolMenuWindow.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private root:Landroid/widget/FrameLayout;

.field private shown:Z

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    .line 36
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/ToolMenuWindow;->wm:Landroid/view/WindowManager;

    .line 37
    return-void
.end method

.method private build()V
    .locals 12

    .line 79
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    .line 80
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/inject/Ui;->light()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x33000000

    goto :goto_0

    :cond_0
    const/high16 v1, 0x66000000

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 81
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/inject/ToolMenuWindow$1;

    invoke-direct {v1, p0}, Lcom/inject/ToolMenuWindow$1;-><init>(Lcom/inject/ToolMenuWindow;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 91
    iget-object v2, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v4

    invoke-static {}, Lcom/inject/Ui;->bgAlpha()I

    move-result v5

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v3

    invoke-static {}, Lcom/inject/Ui;->strokeStrong()I

    move-result v6

    invoke-direct {p0, v5, v3, v1, v6}, Lcom/inject/ToolMenuWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-static {v2, v0, v4, v1}, Lcom/inject/Bg;->apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V

    .line 92
    new-instance v1, Lcom/inject/ToolMenuWindow$2;

    invoke-direct {v1, p0}, Lcom/inject/ToolMenuWindow$2;-><init>(Lcom/inject/ToolMenuWindow;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 100
    const-string v2, "\u5de5\u5177"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    const/4 v2, 0x2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 103
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    sget-object v1, Lcom/inject/BoSettings;->order:[I

    array-length v2, v1

    :goto_1
    if-ge v4, v2, :cond_2

    aget v3, v1, v4

    .line 107
    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->entryFor(I)Landroid/view/View;

    move-result-object v3

    .line 108
    if-eqz v3, :cond_1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 111
    :cond_2
    new-instance v11, Lcom/inject/ToolMenuWindow$3;

    invoke-direct {v11, p0}, Lcom/inject/ToolMenuWindow$3;-><init>(Lcom/inject/ToolMenuWindow;)V

    const-string v6, "bo_icon_net.png"

    const-string v7, "\u8bbe\u7f6e"

    const-string v8, "\u7403\u5927\u5c0f / \u900f\u660e\u5ea6 / \u4f4d\u7f6e / \u4e3b\u9898"

    const v9, -0x9b8b75

    const/16 v10, 0x53

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/inject/ToolMenuWindow;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 121
    const/16 v2, 0x122

    invoke-direct {p0, v2}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 122
    const/16 v2, 0x11

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 123
    iget-object v2, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 253
    int-to-float p1, p1

    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/Runnable;)Landroid/view/View;
    .locals 7

    .line 172
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 173
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 174
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 175
    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 176
    new-instance v2, Lcom/inject/ToolMenuWindow$8;

    invoke-direct {v2, p0, p6}, Lcom/inject/ToolMenuWindow$8;-><init>(Lcom/inject/ToolMenuWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance p6, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p6, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 184
    invoke-direct {p0, p1}, Lcom/inject/ToolMenuWindow;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 185
    const/4 v2, 0x2

    const/16 v3, 0x28

    if-eqz p1, :cond_0

    .line 186
    new-instance p4, Landroid/widget/ImageView;

    iget-object p5, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p4, p5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {p4, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 188
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p4, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 189
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result p5

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v4

    invoke-direct {p1, p5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p6, p4, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    goto :goto_0

    .line 191
    :cond_0
    new-instance p1, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 192
    invoke-static {p5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    const/4 p5, -0x1

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    const/high16 p5, 0x41900000    # 18.0f

    invoke-virtual {p1, v2, p5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 195
    sget-object p5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 196
    const/16 p5, 0x11

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setGravity(I)V

    .line 197
    invoke-direct {p0, v4}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result p5

    invoke-direct {p0, p4, p5, v1, v1}, Lcom/inject/ToolMenuWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 198
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result p5

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result v4

    invoke-direct {p4, p5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p6, p1, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    :goto_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result p4

    invoke-direct {p0, v3}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result p5

    invoke-direct {p1, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p6, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p1, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 203
    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 204
    const/16 p4, 0xc

    invoke-direct {p0, p4}, Lcom/inject/ToolMenuWindow;->dp(I)I

    move-result p4

    invoke-virtual {p1, p4, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    new-instance p4, Landroid/widget/TextView;

    iget-object p5, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p4, p5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 206
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 208
    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {p4, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 209
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 210
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance p2, Landroid/widget/TextView;

    iget-object p4, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p2, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 212
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 214
    const/high16 p3, 0x41300000    # 11.0f

    invoke-virtual {p2, v2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 215
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 219
    const-string p2, "\u203a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 221
    const/high16 p2, 0x41a00000    # 20.0f

    invoke-virtual {p1, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 222
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    return-object v0
.end method

.method private entryFor(I)Landroid/view/View;
    .locals 8

    .line 127
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    .line 166
    return-object v0

    .line 156
    :pswitch_0
    iget-object p1, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/inject/Config;->read(Landroid/content/Context;)Lcom/inject/Config;

    move-result-object p1

    iget-boolean p1, p1, Lcom/inject/Config;->net:Z

    if-nez p1, :cond_0

    return-object v0

    .line 157
    :cond_0
    new-instance v7, Lcom/inject/ToolMenuWindow$7;

    invoke-direct {v7, p0}, Lcom/inject/ToolMenuWindow$7;-><init>(Lcom/inject/ToolMenuWindow;)V

    const-string v2, "bo_icon_net.png"

    const-string v3, "\u7f51\u7edc\u76d1\u542c"

    const-string v4, "\u67e5\u770b\u8bf7\u6c42\u7f51\u5740\u3001\u8bf7\u6c42\u4f53\u4e0e\u54cd\u5e94"

    const v5, -0xef467f

    const/16 v6, 0x4e

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/inject/ToolMenuWindow;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 147
    :pswitch_1
    new-instance v6, Lcom/inject/ToolMenuWindow$6;

    invoke-direct {v6, p0}, Lcom/inject/ToolMenuWindow$6;-><init>(Lcom/inject/ToolMenuWindow;)V

    const-string v1, "bo_icon_file.png"

    const-string v2, "\u6587\u4ef6"

    const-string v3, "\u6253\u5f00\u7684\u6587\u4ef6 / \u5185\u5b58\u6620\u5c04 / \u5e94\u7528\u76ee\u5f55"

    const v4, -0x6b5c48

    const/16 v5, 0x46

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/inject/ToolMenuWindow;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 138
    :pswitch_2
    new-instance v6, Lcom/inject/ToolMenuWindow$5;

    invoke-direct {v6, p0}, Lcom/inject/ToolMenuWindow$5;-><init>(Lcom/inject/ToolMenuWindow;)V

    const-string v1, "bo_icon_img.png"

    const-string v2, "\u56fe\u7247\u67e5\u770b\u5668"

    const-string v3, "\u5185\u5b58 + \u754c\u9762\u4e0a\u7684\u56fe\u7247"

    const v4, -0xa61f5

    const/16 v5, 0x49

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/inject/ToolMenuWindow;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 129
    :pswitch_3
    new-instance v6, Lcom/inject/ToolMenuWindow$4;

    invoke-direct {v6, p0}, Lcom/inject/ToolMenuWindow$4;-><init>(Lcom/inject/ToolMenuWindow;)V

    const-string v1, "bo_icon_mem.png"

    const-string v2, "\u5185\u5b58\u5de5\u5177"

    const-string v3, "\u641c\u7d22 / \u4fee\u6539 / \u51bb\u7ed3\u8fdb\u7a0b\u5185\u5b58"

    const v4, -0xc47d0a

    const/16 v5, 0x4d

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/inject/ToolMenuWindow;->entry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ICLjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    .line 227
    nop

    .line 229
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 230
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 235
    if-eqz v1, :cond_0

    .line 237
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 239
    goto :goto_0

    .line 238
    :catchall_0
    move-exception v0

    .line 230
    :cond_0
    :goto_0
    return-object p1

    .line 231
    :catchall_1
    move-exception v2

    goto :goto_1

    :catchall_2
    move-exception v2

    move-object v1, v0

    .line 232
    :goto_1
    :try_start_3
    const-string v3, "BOInject"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "icon "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, ": "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 233
    nop

    .line 235
    if-eqz v1, :cond_1

    .line 237
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 239
    goto :goto_2

    .line 238
    :catchall_3
    move-exception p1

    .line 233
    :cond_1
    :goto_2
    return-object v0

    .line 235
    :catchall_4
    move-exception p1

    if-eqz v1, :cond_2

    .line 237
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 239
    goto :goto_3

    .line 238
    :catchall_5
    move-exception v0

    .line 241
    :cond_2
    :goto_3
    throw p1
.end method

.method private newParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 64
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 65
    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    .line 66
    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    .line 67
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x28

    const/4 v6, -0x3

    const/4 v2, -0x1

    const/4 v3, -0x1

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 74
    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 75
    return-object v1
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 245
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 246
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 247
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 248
    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 249
    :cond_0
    return-object v0
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 54
    iget-boolean v0, p0, Lcom/inject/ToolMenuWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 56
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    goto :goto_0

    .line 57
    :catchall_0
    move-exception v0

    .line 58
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/ToolMenuWindow;->shown:Z

    .line 61
    return-void
.end method

.method isShown()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/inject/ToolMenuWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    .line 44
    iget-boolean v0, p0, Lcom/inject/ToolMenuWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 46
    :cond_1
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/ToolMenuWindow;->build()V

    .line 47
    :cond_2
    invoke-direct {p0}, Lcom/inject/ToolMenuWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolMenuWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 48
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/inject/ToolMenuWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ToolMenuWindow;->shown:Z

    .line 50
    iget-object v0, p0, Lcom/inject/ToolMenuWindow;->root:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    .line 51
    return-void
.end method
