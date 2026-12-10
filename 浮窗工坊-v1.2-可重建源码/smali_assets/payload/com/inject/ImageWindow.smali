.class final Lcom/inject/ImageWindow;
.super Ljava/lang/Object;
.source "ImageWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/ImageWindow$ShotAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private adapter:Lcom/inject/ImageWindow$ShotAdapter;

.field private final ctx:Landroid/content/Context;

.field private grid:Landroid/widget/GridView;

.field private final keys:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private listBox:Landroid/widget/LinearLayout;

.field private listParent:Landroid/widget/LinearLayout;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private previewBox:Landroid/widget/FrameLayout;

.field private previewImage:Landroid/widget/ImageView;

.field private previewShot:Lcom/inject/ImageScanner$Shot;

.field private root:Landroid/widget/LinearLayout;

.field private volatile scanning:Z

.field private final shots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/inject/ImageScanner$Shot;",
            ">;"
        }
    .end annotation
.end field

.field private shown:Z

.field private status:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->ui:Landroid/os/Handler;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    .line 47
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/inject/ImageWindow;->keys:Ljava/util/HashSet;

    .line 54
    iput-object p1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    .line 55
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/ImageWindow;->wm:Landroid/view/WindowManager;

    .line 56
    return-void
.end method

.method static synthetic access$000(Lcom/inject/ImageWindow;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/inject/ImageWindow;->startScan()V

    return-void
.end method

.method static synthetic access$100(Lcom/inject/ImageWindow;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/inject/ImageWindow;->saveAll()V

    return-void
.end method

.method static synthetic access$1000(Lcom/inject/ImageWindow;)Landroid/widget/LinearLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/inject/ImageWindow;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/inject/ImageWindow;->savePreview()V

    return-void
.end method

.method static synthetic access$1200(Lcom/inject/ImageWindow;)Landroid/widget/GridView;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/inject/ImageWindow;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)[B
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/inject/ImageWindow;->readEncoded(Lcom/inject/ImageScanner$Shot;)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/inject/ImageWindow;)Landroid/content/Context;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/inject/ImageWindow;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/inject/ImageWindow;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/inject/ImageWindow;->scanning:Z

    return p1
.end method

.method static synthetic access$1800(Lcom/inject/ImageWindow;)Ljava/util/HashSet;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->keys:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/inject/ImageWindow;)Lcom/inject/ImageWindow$ShotAdapter;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->adapter:Lcom/inject/ImageWindow$ShotAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lcom/inject/ImageWindow;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/inject/ImageWindow;->showDiag()V

    return-void
.end method

.method static synthetic access$2000(Lcom/inject/ImageWindow;I)I
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/inject/ImageWindow;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/inject/ImageWindow;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$400(Lcom/inject/ImageWindow;)Landroid/widget/LinearLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lcom/inject/ImageWindow;)Landroid/view/WindowManager;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$800(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/inject/ImageWindow;->showPreview(Lcom/inject/ImageScanner$Shot;)V

    return-void
.end method

.method static synthetic access$900(Lcom/inject/ImageWindow;)Landroid/widget/FrameLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private build()V
    .locals 12

    .line 106
    new-instance v0, Lcom/inject/Layout2;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->landscape(Landroid/content/Context;)Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/inject/Layout2;-><init>(Landroid/content/Context;Z)V

    .line 107
    iget-object v1, v0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    .line 108
    iget-object v1, v0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    .line 109
    iget-object v0, v0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/inject/ImageWindow;->listParent:Landroid/widget/LinearLayout;

    .line 110
    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v4

    invoke-static {}, Lcom/inject/Ui;->bgAlpha()I

    move-result v5

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v6

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v7

    const/4 v8, 0x1

    invoke-direct {p0, v5, v6, v8, v7}, Lcom/inject/ImageWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-static {v0, v2, v4, v5}, Lcom/inject/Bg;->apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V

    .line 111
    iget-object v0, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v6, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 113
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 117
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
    const-string v4, "\u5185\u5b58\u56fe\u7247"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    const/high16 v4, 0x41700000    # 15.0f

    const/4 v6, 0x2

    invoke-virtual {v3, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 121
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 122
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    const-string v3, "\u5237\u65b0"

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 125
    new-instance v4, Lcom/inject/ImageWindow$1;

    invoke-direct {v4, p0}, Lcom/inject/ImageWindow$1;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    const-string v3, "\u5168\u5b58"

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 134
    new-instance v4, Lcom/inject/ImageWindow$2;

    invoke-direct {v4, p0}, Lcom/inject/ImageWindow$2;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    const-string v3, "\u8bca\u65ad"

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 143
    new-instance v4, Lcom/inject/ImageWindow$3;

    invoke-direct {v4, p0}, Lcom/inject/ImageWindow$3;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    const-string v3, "\u00d7"

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 152
    new-instance v4, Lcom/inject/ImageWindow$4;

    invoke-direct {v4, p0}, Lcom/inject/ImageWindow$4;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    new-instance v3, Landroid/widget/HorizontalScrollView;

    iget-object v4, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 160
    invoke-virtual {v3, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 161
    invoke-virtual {v3, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 162
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    new-instance v3, Lcom/inject/ImageWindow$5;

    invoke-direct {v3, p0}, Lcom/inject/ImageWindow$5;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 193
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    .line 194
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const-string v3, "\u51c6\u5907\u626b\u63cf\u2026"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 196
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    invoke-direct {p0, v6}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v6}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v4

    const/4 v10, 0x4

    invoke-direct {p0, v10}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v11

    invoke-virtual {v0, v3, v4, v2, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 198
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    .line 201
    iget-object v0, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    new-instance v0, Landroid/widget/GridView;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    .line 204
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 205
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    .line 206
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    invoke-direct {p0, v1}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 207
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    invoke-virtual {v0, v6}, Landroid/widget/GridView;->setStretchMode(I)V

    .line 208
    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Bg;->available(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setBackgroundColor(I)V

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    invoke-direct {p0, v10}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v1

    invoke-direct {p0, v10}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v10}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v10}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v6

    invoke-virtual {v0, v1, v3, v4, v6}, Landroid/widget/GridView;->setPadding(IIII)V

    .line 210
    new-instance v0, Lcom/inject/ImageWindow$ShotAdapter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/inject/ImageWindow$ShotAdapter;-><init>(Lcom/inject/ImageWindow;Lcom/inject/ImageWindow$1;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->adapter:Lcom/inject/ImageWindow$ShotAdapter;

    .line 211
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/inject/ImageWindow;->adapter:Lcom/inject/ImageWindow$ShotAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 212
    iget-object v0, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    new-instance v1, Lcom/inject/ImageWindow$6;

    invoke-direct {v1, p0}, Lcom/inject/ImageWindow$6;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 218
    iget-object v0, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->grid:Landroid/widget/GridView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    iget-object v0, p0, Lcom/inject/ImageWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    .line 224
    iget-object v0, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 225
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ImageWindow;->previewImage:Landroid/widget/ImageView;

    .line 226
    iget-object v0, p0, Lcom/inject/ImageWindow;->previewImage:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 227
    iget-object v0, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->previewImage:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 231
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 232
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 234
    const v3, 0x800053

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 235
    invoke-direct {p0, v5}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v2, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 237
    const-string v3, "\u8fd4\u56de\u5217\u8868"

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 238
    new-instance v5, Lcom/inject/ImageWindow$7;

    invoke-direct {v5, p0}, Lcom/inject/ImageWindow$7;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 245
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    const-string v3, "\u4fdd\u5b58\u8fd9\u5f20"

    invoke-direct {p0, v3}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 248
    new-instance v5, Lcom/inject/ImageWindow$8;

    invoke-direct {v5, p0}, Lcom/inject/ImageWindow$8;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    iget-object v3, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    iget-object v0, p0, Lcom/inject/ImageWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    return-void
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 261
    new-instance v0, Lcom/inject/FitTextView;

    iget-object v1, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setTextColor(I)V

    .line 264
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 265
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setGravity(I)V

    .line 266
    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/inject/ImageWindow;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, p1, v4}, Lcom/inject/FitTextView;->setPadding(IIII)V

    .line 267
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p1

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-direct {p0, p1, v1, v3, v3}, Lcom/inject/ImageWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 268
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 270
    invoke-direct {p0, v2}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 271
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 284
    int-to-float p1, p1

    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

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

.method private newParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 87
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 88
    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    .line 89
    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    .line 90
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    .line 91
    invoke-static {v0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    .line 92
    invoke-static {v0}, Lcom/inject/Ui;->panelHeight(Landroid/content/Context;)I

    move-result v3

    const/16 v5, 0x28

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 97
    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 98
    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelX(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 99
    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelY(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 100
    return-object v1
.end method

.method private readEncoded(Lcom/inject/ImageScanner$Shot;)[B
    .locals 5

    .line 334
    iget v0, p1, Lcom/inject/ImageScanner$Shot;->encLen:I

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    .line 336
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 337
    iget-object p1, p1, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 338
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 339
    :catchall_0
    move-exception p1

    .line 340
    return-object v1

    .line 343
    :cond_0
    iget v0, p1, Lcom/inject/ImageScanner$Shot;->encLen:I

    .line 344
    const/high16 v2, 0x1000000

    if-le v0, v2, :cond_1

    const/high16 v0, 0x1000000

    .line 345
    :cond_1
    new-array v2, v0, [B

    .line 346
    iget-wide v3, p1, Lcom/inject/ImageScanner$Shot;->addr:J

    const/4 p1, 0x0

    invoke-static {v3, v4, v2, p1, v0}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v3

    .line 347
    if-gtz v3, :cond_2

    return-object v1

    .line 348
    :cond_2
    if-ge v3, v0, :cond_3

    .line 349
    new-array v0, v3, [B

    .line 350
    invoke-static {v2, p1, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 351
    return-object v0

    .line 353
    :cond_3
    return-object v2
.end method

.method private refresh()V
    .locals 3

    .line 327
    iget-object v0, p0, Lcom/inject/ImageWindow;->adapter:Lcom/inject/ImageWindow$ShotAdapter;

    invoke-virtual {v0}, Lcom/inject/ImageWindow$ShotAdapter;->notifyDataSetChanged()V

    .line 328
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5f20\uff08\u5185\u5b58\u91cc\u7684\u7f16\u7801\u56fe\u7247\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 329
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 276
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 277
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 278
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 279
    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 280
    :cond_0
    return-object v0
.end method

.method private saveAll()V
    .locals 2

    .line 381
    iget-object v0, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u8fd8\u6ca1\u6709\u56fe\u7247"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 383
    return-void

    .line 385
    :cond_0
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u4fdd\u5b58\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/inject/ImageWindow$11;

    invoke-direct {v1, p0}, Lcom/inject/ImageWindow$11;-><init>(Lcom/inject/ImageWindow;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 407
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 408
    return-void
.end method

.method private savePreview()V
    .locals 3

    .line 357
    iget-object v0, p0, Lcom/inject/ImageWindow;->previewShot:Lcom/inject/ImageScanner$Shot;

    .line 358
    if-nez v0, :cond_0

    .line 359
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u5148\u70b9\u4e00\u5f20\u56fe\u518d\u4fdd\u5b58"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 360
    return-void

    .line 362
    :cond_0
    iget-object v1, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const-string v2, "\u4fdd\u5b58\u4e2d\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/inject/ImageWindow$10;

    invoke-direct {v2, p0, v0}, Lcom/inject/ImageWindow$10;-><init>(Lcom/inject/ImageWindow;Lcom/inject/ImageScanner$Shot;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 377
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 378
    return-void
.end method

.method private showDiag()V
    .locals 6

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 297
    const-string v1, "\u5019\u9009 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6761\uff1a\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    sget-object v1, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x50

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 299
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    sget-object v4, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 300
    :cond_0
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 301
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 303
    const/4 v0, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v1, v0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 304
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 305
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v0}, Lcom/inject/ImageWindow;->dp(I)I

    move-result v0

    invoke-virtual {v1, v3, v4, v5, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 306
    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 307
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 308
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 309
    iget-object v1, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 310
    iget-object v1, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    const-string v0, "\u8fd4\u56de\u5217\u8868"

    invoke-direct {p0, v0}, Lcom/inject/ImageWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 313
    new-instance v1, Lcom/inject/ImageWindow$9;

    invoke-direct {v1, p0}, Lcom/inject/ImageWindow$9;-><init>(Lcom/inject/ImageWindow;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 322
    iget-object v1, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 323
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bca\u65ad\uff1a\u5019\u9009 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/inject/ImageScanner;->DEBUG:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6761"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 324
    return-void
.end method

.method private showPreview(Lcom/inject/ImageScanner$Shot;)V
    .locals 4

    .line 288
    iput-object p1, p0, Lcom/inject/ImageWindow;->previewShot:Lcom/inject/ImageScanner$Shot;

    .line 289
    iget-object v0, p0, Lcom/inject/ImageWindow;->previewImage:Landroid/widget/ImageView;

    iget-object v1, p1, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 290
    iget-object v0, p0, Lcom/inject/ImageWindow;->listBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 291
    iget-object v0, p0, Lcom/inject/ImageWindow;->previewBox:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 292
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Lcom/inject/ImageScanner$Shot;->w:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00d7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/inject/ImageScanner$Shot;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " @ 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/inject/ImageScanner$Shot;->addr:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    return-void
.end method

.method private startScan()V
    .locals 7

    .line 413
    iget-boolean v0, p0, Lcom/inject/ImageWindow;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    .line 414
    :cond_0
    invoke-static {}, Lcom/inject/Mem;->available()Z

    move-result v0

    if-nez v0, :cond_1

    .line 415
    iget-object v0, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    const-string v1, "native \u5e93\u4e0d\u53ef\u7528\uff08\u4ec5 arm64 \u652f\u6301\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 416
    return-void

    .line 418
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ImageWindow;->scanning:Z

    .line 419
    iget-object v0, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 420
    iget-object v0, p0, Lcom/inject/ImageWindow;->keys:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 421
    nop

    .line 423
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/inject/OverlayHost;->currentActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/inject/ImageScanner;->fromViews(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v1

    .line 424
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inject/ImageScanner$Shot;

    .line 425
    iget-object v3, v2, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    iget v4, v2, Lcom/inject/ImageScanner$Shot;->w:I

    iget v5, v2, Lcom/inject/ImageScanner$Shot;->h:I

    invoke-static {v3, v4, v5}, Lcom/inject/ImageScanner;->keyOf(Landroid/graphics/Bitmap;II)J

    move-result-wide v3

    .line 426
    iget-object v5, p0, Lcom/inject/ImageWindow;->keys:Ljava/util/HashSet;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 427
    :cond_2
    iget-object v5, p0, Lcom/inject/ImageWindow;->keys:Ljava/util/HashSet;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 428
    iget-object v3, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    add-int/lit8 v0, v0, 0x1

    .line 430
    goto :goto_0

    .line 433
    :cond_3
    goto :goto_1

    .line 431
    :catchall_0
    move-exception v1

    .line 432
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "views: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BOInject"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    :goto_1
    iget-object v1, p0, Lcom/inject/ImageWindow;->adapter:Lcom/inject/ImageWindow$ShotAdapter;

    invoke-virtual {v1}, Lcom/inject/ImageWindow$ShotAdapter;->notifyDataSetChanged()V

    .line 435
    iget-object v1, p0, Lcom/inject/ImageWindow;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u754c\u9762 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5f20\uff0c\u626b\u63cf\u5185\u5b58\u4e2d\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/inject/ImageWindow$12;

    invoke-direct {v1, p0}, Lcom/inject/ImageWindow$12;-><init>(Lcom/inject/ImageWindow;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 480
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 481
    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 75
    iget-boolean v0, p0, Lcom/inject/ImageWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/ImageWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    goto :goto_0

    .line 78
    :catchall_0
    move-exception v0

    .line 79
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

    .line 81
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/ImageWindow;->shown:Z

    .line 82
    return-void
.end method

.method isShown()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/inject/ImageWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    .line 63
    iget-boolean v0, p0, Lcom/inject/ImageWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object v0, p0, Lcom/inject/ImageWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 65
    :cond_1
    iget-object v0, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/ImageWindow;->build()V

    .line 66
    :cond_2
    invoke-direct {p0}, Lcom/inject/ImageWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ImageWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 67
    iget-object v0, p0, Lcom/inject/ImageWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/ImageWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ImageWindow;->shown:Z

    .line 69
    iget-object v0, p0, Lcom/inject/ImageWindow;->root:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    .line 70
    iget-object v0, p0, Lcom/inject/ImageWindow;->shots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/inject/ImageWindow;->startScan()V

    goto :goto_0

    .line 71
    :cond_3
    invoke-direct {p0}, Lcom/inject/ImageWindow;->refresh()V

    .line 72
    :goto_0
    return-void
.end method
