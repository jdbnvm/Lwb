.class final Lcom/inject/SettingsWindow;
.super Ljava/lang/Object;
.source "SettingsWindow.java"


# static fields
.field private static final MENU_NAMES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private orderBox:Landroid/widget/LinearLayout;

.field private root:Landroid/view/View;

.field private shown:Z

.field private status:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 23
    const-string v0, "\u6587\u4ef6"

    const-string v1, "\u7f51\u7edc\u76d1\u542c"

    const-string v2, "\u5185\u5b58\u5de5\u5177"

    const-string v3, "\u56fe\u7247\u67e5\u770b\u5668"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/inject/SettingsWindow;->MENU_NAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/inject/SettingsWindow;->ui:Landroid/os/Handler;

    .line 35
    iput-object p1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    .line 36
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/SettingsWindow;->wm:Landroid/view/WindowManager;

    .line 37
    return-void
.end method

.method static synthetic access$000(Lcom/inject/SettingsWindow;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/inject/SettingsWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$100(Lcom/inject/SettingsWindow;)Landroid/view/View;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lcom/inject/SettingsWindow;)Landroid/view/WindowManager;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/inject/SettingsWindow;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$300(Lcom/inject/SettingsWindow;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/inject/SettingsWindow;->apply()V

    return-void
.end method

.method static synthetic access$400(Lcom/inject/SettingsWindow;)Landroid/content/Context;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$500(Lcom/inject/SettingsWindow;)Landroid/widget/TextView;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/inject/SettingsWindow;II)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/inject/SettingsWindow;->swap(II)V

    return-void
.end method

.method private apply()V
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/BoSettings;->save(Landroid/content/Context;)V

    .line 282
    invoke-direct {p0}, Lcom/inject/SettingsWindow;->refresh()V

    .line 283
    invoke-static {}, Lcom/inject/OverlayHost;->applySettings()V

    .line 284
    iget-object v0, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u5df2\u4fdd\u5b58\u5e76\u5e94\u7528"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    :cond_0
    return-void
.end method

.method private build()V
    .locals 13

    .line 82
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 83
    iget-object v1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v3

    invoke-static {}, Lcom/inject/Ui;->bgAlpha()I

    move-result v4

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v5

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v6

    const/4 v7, 0x1

    invoke-direct {p0, v4, v5, v7, v6}, Lcom/inject/SettingsWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-static {v1, v0, v3, v4}, Lcom/inject/Bg;->apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V

    .line 84
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 87
    iput-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    .line 89
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 92
    new-instance v2, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 93
    const-string v5, "\u8bbe\u7f6e"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    const/high16 v5, 0x41800000    # 16.0f

    const/4 v6, 0x2

    invoke-virtual {v2, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 96
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 97
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    const-string v2, "\u00d7"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 99
    new-instance v5, Lcom/inject/SettingsWindow$1;

    invoke-direct {v5, p0}, Lcom/inject/SettingsWindow$1;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v2, Lcom/inject/SettingsWindow$2;

    invoke-direct {v2, p0}, Lcom/inject/SettingsWindow$2;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 137
    const-string v2, "\u60ac\u6d6e\u7403\u5927\u5c0f"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 139
    const/16 v3, 0x40

    const/16 v5, 0x48

    const/16 v8, 0x28

    const/16 v9, 0x30

    const/16 v10, 0x38

    filled-new-array {v8, v9, v10, v3, v5}, [I

    move-result-object v3

    const/4 v5, 0x0

    :goto_0
    const/4 v9, 0x5

    if-ge v5, v9, :cond_0

    aget v9, v3, v5

    .line 140
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "dp"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    .line 141
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "size:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 142
    new-instance v11, Lcom/inject/SettingsWindow$3;

    invoke-direct {v11, p0, v9}, Lcom/inject/SettingsWindow$3;-><init>(Lcom/inject/SettingsWindow;I)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 151
    :cond_0
    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    const-string v2, "\u900f\u660e\u5ea6"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 155
    const/16 v3, 0x50

    const/16 v5, 0x64

    const/16 v9, 0x3c

    filled-new-array {v8, v9, v3, v5}, [I

    move-result-object v3

    const/4 v5, 0x0

    :goto_1
    const/4 v8, 0x4

    if-ge v5, v8, :cond_1

    aget v8, v3, v5

    .line 156
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "%"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    .line 157
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "alpha:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 158
    new-instance v10, Lcom/inject/SettingsWindow$4;

    invoke-direct {v10, p0, v8}, Lcom/inject/SettingsWindow$4;-><init>(Lcom/inject/SettingsWindow;I)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 167
    :cond_1
    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    const-string v2, "\u4f4d\u7f6e\u8bb0\u5fc6"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    const-string v3, "\u8bb0\u4f4f\u4f4d\u7f6e"

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 172
    const-string v5, "pos:1"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 173
    new-instance v5, Lcom/inject/SettingsWindow$5;

    invoke-direct {v5, p0}, Lcom/inject/SettingsWindow$5;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    const-string v3, "\u6bcf\u6b21\u590d\u4f4d"

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 182
    const-string v5, "pos:0"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 183
    new-instance v5, Lcom/inject/SettingsWindow$6;

    invoke-direct {v5, p0}, Lcom/inject/SettingsWindow$6;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    const-string v2, "\u4e3b\u9898"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    const-string v3, "\u6df1\u8272"

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 198
    const-string v5, "theme:0"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 199
    new-instance v5, Lcom/inject/SettingsWindow$7;

    invoke-direct {v5, p0}, Lcom/inject/SettingsWindow$7;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    const-string v3, "\u4eae\u8272"

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 208
    const-string v5, "theme:1"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 209
    new-instance v5, Lcom/inject/SettingsWindow$8;

    invoke-direct {v5, p0}, Lcom/inject/SettingsWindow$8;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    const-string v2, "\u83dc\u5355\u987a\u5e8f\uff08\u2191\u2193 \u8c03\u6574\uff09"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/inject/SettingsWindow;->orderBox:Landroid/widget/LinearLayout;

    .line 221
    iget-object v2, p0, Lcom/inject/SettingsWindow;->orderBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 222
    iget-object v2, p0, Lcom/inject/SettingsWindow;->orderBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 225
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v3

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 227
    const-string v3, "\u6062\u590d\u9ed8\u8ba4"

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 228
    new-instance v5, Lcom/inject/SettingsWindow$9;

    invoke-direct {v5, p0}, Lcom/inject/SettingsWindow$9;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->scroll(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    const-string v2, "\u5173\u4e8e"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 246
    const-string v3, "\u4f5c\u8005\uff1a\u76f8\u671bx60"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 248
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 249
    invoke-direct {p0, v6}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v6}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v7

    invoke-virtual {v2, v5, v4, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 250
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    new-instance v2, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 253
    const-string v5, "B\u7ad9\uff1ahttps://b23.tv/Jn3QjjC"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    invoke-static {}, Lcom/inject/Ui;->accentText()I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 255
    invoke-virtual {v2, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 256
    invoke-direct {p0, v6}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v6}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v6}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v7

    invoke-virtual {v2, v3, v5, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 257
    new-instance v3, Lcom/inject/SettingsWindow$10;

    invoke-direct {v3, p0}, Lcom/inject/SettingsWindow$10;-><init>(Lcom/inject/SettingsWindow;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 273
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    .line 274
    iget-object v2, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 275
    iget-object v2, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v2, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 276
    iget-object v2, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v3

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 277
    iget-object v2, p0, Lcom/inject/SettingsWindow;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 279
    return-void
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 386
    new-instance v0, Lcom/inject/FitTextView;

    iget-object v1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 387
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setTextColor(I)V

    .line 389
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 390
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setGravity(I)V

    .line 391
    const/16 p1, 0x9

    invoke-direct {p0, p1}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, p1, v4}, Lcom/inject/FitTextView;->setPadding(IIII)V

    .line 392
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p1

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v1

    const/4 v3, 0x1

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v4

    invoke-direct {p0, p1, v1, v3, v4}, Lcom/inject/SettingsWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 393
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 395
    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 396
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 409
    int-to-float p1, p1

    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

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

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 377
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 378
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    const/high16 p1, 0x41300000    # 11.0f

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 381
    invoke-direct {p0, v1}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result p1

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 382
    return-object v0
.end method

.method private newParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 68
    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    .line 69
    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    .line 70
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    .line 71
    invoke-static {v0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelHeight(Landroid/content/Context;)I

    move-result v3

    const/16 v5, 0x28

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 75
    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 76
    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelX(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 77
    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelY(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 78
    return-object v1
.end method

.method private rebuildOrder()V
    .locals 9

    .line 296
    iget-object v0, p0, Lcom/inject/SettingsWindow;->orderBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 297
    :cond_0
    iget-object v0, p0, Lcom/inject/SettingsWindow;->orderBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 298
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/inject/BoSettings;->order:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 299
    nop

    .line 300
    sget-object v2, Lcom/inject/BoSettings;->order:[I

    aget v2, v2, v1

    .line 301
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 303
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 304
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 305
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ". "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v7, Lcom/inject/SettingsWindow;->MENU_NAMES:[Ljava/lang/String;

    sget-object v8, Lcom/inject/SettingsWindow;->MENU_NAMES:[Ljava/lang/String;

    array-length v8, v8

    add-int/lit8 v8, v8, -0x1

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v2, v7, v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    const/4 v2, 0x2

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 308
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    const-string v2, "\u2191"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 310
    new-instance v4, Lcom/inject/SettingsWindow$11;

    invoke-direct {v4, p0, v1}, Lcom/inject/SettingsWindow$11;-><init>(Lcom/inject/SettingsWindow;I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    const-string v2, "\u2193"

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 318
    new-instance v4, Lcom/inject/SettingsWindow$12;

    invoke-direct {v4, p0, v1}, Lcom/inject/SettingsWindow$12;-><init>(Lcom/inject/SettingsWindow;I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 324
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    iget-object v1, p0, Lcom/inject/SettingsWindow;->orderBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    move v1, v6

    goto/16 :goto_0

    .line 327
    :cond_1
    return-void
.end method

.method private refresh()V
    .locals 3

    .line 288
    iget-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    const-string v1, "size"

    sget v2, Lcom/inject/BoSettings;->sizeDp:I

    invoke-direct {p0, v0, v1, v2}, Lcom/inject/SettingsWindow;->styleGroup(Landroid/view/View;Ljava/lang/String;I)V

    .line 289
    iget-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    const-string v1, "alpha"

    sget v2, Lcom/inject/BoSettings;->alpha:I

    invoke-direct {p0, v0, v1, v2}, Lcom/inject/SettingsWindow;->styleGroup(Landroid/view/View;Ljava/lang/String;I)V

    .line 290
    iget-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    sget-boolean v1, Lcom/inject/BoSettings;->rememberPos:Z

    const-string v2, "pos"

    invoke-direct {p0, v0, v2, v1}, Lcom/inject/SettingsWindow;->styleGroup(Landroid/view/View;Ljava/lang/String;I)V

    .line 291
    iget-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    const-string v1, "theme"

    sget v2, Lcom/inject/BoSettings;->theme:I

    invoke-direct {p0, v0, v1, v2}, Lcom/inject/SettingsWindow;->styleGroup(Landroid/view/View;Ljava/lang/String;I)V

    .line 292
    invoke-direct {p0}, Lcom/inject/SettingsWindow;->rebuildOrder()V

    .line 293
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 401
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 402
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 403
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 404
    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 405
    :cond_0
    return-object v0
.end method

.method private scroll(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 363
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 364
    new-instance v0, Lcom/inject/WrapRow;

    iget-object v1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/inject/WrapRow;-><init>(Landroid/content/Context;I)V

    .line 365
    check-cast p1, Landroid/view/ViewGroup;

    .line 366
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 367
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 368
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 369
    invoke-virtual {v0, v2}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    .line 370
    goto :goto_0

    .line 371
    :cond_0
    return-object v0

    .line 373
    :cond_1
    return-object p1
.end method

.method private style(Landroid/view/ViewGroup;Ljava/lang/String;I)V
    .locals 7

    .line 344
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_7

    .line 345
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 346
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    .line 347
    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {p0, v1, p2, p3}, Lcom/inject/SettingsWindow;->style(Landroid/view/ViewGroup;Ljava/lang/String;I)V

    .line 348
    goto/16 :goto_4

    .line 350
    :cond_0
    instance-of v2, v1, Landroid/widget/TextView;

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 351
    :cond_1
    check-cast v1, Landroid/widget/TextView;

    .line 352
    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 353
    instance-of v3, v2, Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_4

    .line 354
    :cond_2
    check-cast v2, Ljava/lang/String;

    .line 355
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_4

    .line 356
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 357
    if-eqz v2, :cond_4

    const v3, 0x333b82f6

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result v3

    :goto_1
    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/inject/SettingsWindow;->dp(I)I

    move-result v4

    if-eqz v2, :cond_5

    const v5, -0xc47d0a

    goto :goto_2

    :cond_5
    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v5

    :goto_2
    const/4 v6, 0x1

    invoke-direct {p0, v3, v4, v6, v5}, Lcom/inject/SettingsWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 358
    if-eqz v2, :cond_6

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v2

    goto :goto_3

    :cond_6
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v2

    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 344
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 360
    :cond_7
    return-void
.end method

.method private styleGroup(Landroid/view/View;Ljava/lang/String;I)V
    .locals 0

    .line 340
    check-cast p1, Landroid/view/ViewGroup;

    invoke-direct {p0, p1, p2, p3}, Lcom/inject/SettingsWindow;->style(Landroid/view/ViewGroup;Ljava/lang/String;I)V

    .line 341
    return-void
.end method

.method private swap(II)V
    .locals 3

    .line 330
    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    sget-object v0, Lcom/inject/BoSettings;->order:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    sget-object v0, Lcom/inject/BoSettings;->order:[I

    array-length v0, v0

    if-ge p2, v0, :cond_0

    .line 331
    sget-object v0, Lcom/inject/BoSettings;->order:[I

    aget v0, v0, p1

    .line 332
    sget-object v1, Lcom/inject/BoSettings;->order:[I

    sget-object v2, Lcom/inject/BoSettings;->order:[I

    aget v2, v2, p2

    aput v2, v1, p1

    .line 333
    sget-object p1, Lcom/inject/BoSettings;->order:[I

    aput v0, p1, p2

    .line 334
    iget-object p1, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/inject/BoSettings;->save(Landroid/content/Context;)V

    .line 335
    invoke-direct {p0}, Lcom/inject/SettingsWindow;->rebuildOrder()V

    .line 336
    invoke-static {}, Lcom/inject/OverlayHost;->applySettings()V

    .line 337
    return-void

    .line 330
    :cond_0
    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 55
    iget-boolean v0, p0, Lcom/inject/SettingsWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 57
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/SettingsWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    goto :goto_0

    .line 58
    :catchall_0
    move-exception v0

    .line 59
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

    .line 61
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/SettingsWindow;->shown:Z

    .line 62
    return-void
.end method

.method isShown()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/inject/SettingsWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    .line 44
    iget-boolean v0, p0, Lcom/inject/SettingsWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/inject/SettingsWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 46
    :cond_1
    iget-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/SettingsWindow;->build()V

    .line 47
    :cond_2
    invoke-direct {p0}, Lcom/inject/SettingsWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/SettingsWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 48
    iget-object v0, p0, Lcom/inject/SettingsWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    iget-object v2, p0, Lcom/inject/SettingsWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/SettingsWindow;->shown:Z

    .line 50
    iget-object v0, p0, Lcom/inject/SettingsWindow;->root:Landroid/view/View;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    .line 51
    invoke-direct {p0}, Lcom/inject/SettingsWindow;->refresh()V

    .line 52
    return-void
.end method
