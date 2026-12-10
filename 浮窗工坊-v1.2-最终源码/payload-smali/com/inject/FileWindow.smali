.class final Lcom/inject/FileWindow;
.super Ljava/lang/Object;
.source "FileWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/FileWindow$Adapter;,
        Lcom/inject/FileWindow$RowIcon;
    }
.end annotation


# static fields
.field private static final K_APK:I = 0x2

.field private static final K_AUDIO:I = 0x8

.field private static final K_DB:I = 0xa

.field private static final K_DEX:I = 0x6

.field private static final K_FILE:I = 0x1

.field private static final K_FOLDER:I = 0x0

.field private static final K_IMG:I = 0x3

.field private static final K_SO:I = 0x5

.field private static final K_TXT:I = 0x4

.field private static final K_VIDEO:I = 0x9

.field private static final K_XML:I = 0xb

.field private static final K_ZIP:I = 0x7

.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private adapter:Lcom/inject/FileWindow$Adapter;

.field private final ctx:Landroid/content/Context;

.field private current:Lcom/inject/FileScanner$Item;

.field private currentDir:Ljava/io/File;

.field private detail:Landroid/widget/ScrollView;

.field private detailText:Landroid/widget/TextView;

.field private list:Landroid/widget/ListView;

.field private listParent:Landroid/widget/LinearLayout;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private mode:I

.field private final modeChips:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private root:Landroid/widget/LinearLayout;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/inject/FileScanner$Item;",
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

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/inject/FileWindow;->ui:Landroid/os/Handler;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/FileWindow;->modeChips:Ljava/util/ArrayList;

    .line 56
    iput-object p1, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    .line 57
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/FileWindow;->wm:Landroid/view/WindowManager;

    .line 58
    return-void
.end method

.method static synthetic access$000(Lcom/inject/FileWindow;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/inject/FileWindow;->exportAll()V

    return-void
.end method

.method static synthetic access$100(Lcom/inject/FileWindow;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/inject/FileWindow;->goUp()V

    return-void
.end method

.method static synthetic access$1000(Lcom/inject/FileWindow;Lcom/inject/FileScanner$Item;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/inject/FileWindow;->open(Lcom/inject/FileScanner$Item;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/inject/FileWindow;)Landroid/widget/ScrollView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/inject/FileWindow;)Landroid/widget/ListView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/inject/FileWindow;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/inject/FileWindow;->exportCurrent()V

    return-void
.end method

.method static synthetic access$1400(Lcom/inject/FileWindow;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/inject/FileWindow;->copyPath()V

    return-void
.end method

.method static synthetic access$1500(Lcom/inject/FileWindow;I)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/inject/FileWindow;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/inject/FileWindow;I)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/inject/FileWindow;->colorOf(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lcom/inject/FileWindow;)Landroid/content/Context;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/inject/FileWindow;)Landroid/widget/TextView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/inject/FileWindow;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/inject/FileWindow;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$2000(Ljava/lang/String;Z)I
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/inject/FileWindow;->kindOf(Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Lcom/inject/FileWindow;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/inject/FileWindow;->timeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/inject/FileWindow;)Landroid/widget/LinearLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lcom/inject/FileWindow;)Landroid/view/WindowManager;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$502(Lcom/inject/FileWindow;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/inject/FileWindow;->mode:I

    return p1
.end method

.method static synthetic access$602(Lcom/inject/FileWindow;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$700(Lcom/inject/FileWindow;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/inject/FileWindow;->refresh()V

    return-void
.end method

.method static synthetic access$900(Lcom/inject/FileWindow;)Ljava/util/List;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    return-object p0
.end method

.method private build()V
    .locals 11

    .line 103
    new-instance v0, Lcom/inject/Layout2;

    iget-object v1, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->landscape(Landroid/content/Context;)Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/inject/Layout2;-><init>(Landroid/content/Context;Z)V

    .line 104
    iget-object v1, v0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    .line 105
    iget-object v1, v0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    .line 106
    iget-object v0, v0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/inject/FileWindow;->listParent:Landroid/widget/LinearLayout;

    .line 107
    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/inject/FileWindow;->dp(I)I

    move-result v4

    invoke-static {}, Lcom/inject/Ui;->bgAlpha()I

    move-result v5

    invoke-direct {p0, v3}, Lcom/inject/FileWindow;->dp(I)I

    move-result v6

    const/4 v7, 0x1

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v8

    invoke-direct {p0, v5, v6, v7, v8}, Lcom/inject/FileWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-static {v0, v2, v4, v5}, Lcom/inject/Bg;->apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V

    .line 108
    iget-object v0, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/inject/FileWindow;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/inject/FileWindow;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v6, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 110
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 113
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 114
    const-string v4, "\u6587\u4ef6"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 116
    const/high16 v4, 0x41700000    # 15.0f

    const/4 v6, 0x2

    invoke-virtual {v3, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 117
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 118
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    const-string v3, "\u5168\u90e8\u5bfc\u51fa"

    invoke-direct {p0, v3}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 120
    new-instance v4, Lcom/inject/FileWindow$1;

    invoke-direct {v4, p0}, Lcom/inject/FileWindow$1;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    const-string v3, "\u4e0a\u7ea7\u76ee\u5f55"

    invoke-direct {p0, v3}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 129
    new-instance v4, Lcom/inject/FileWindow$2;

    invoke-direct {v4, p0}, Lcom/inject/FileWindow$2;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    const-string v3, "\u00d7"

    invoke-direct {p0, v3}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 137
    new-instance v4, Lcom/inject/FileWindow$3;

    invoke-direct {v4, p0}, Lcom/inject/FileWindow$3;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    new-instance v3, Lcom/inject/FileWindow$4;

    invoke-direct {v3, p0}, Lcom/inject/FileWindow$4;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 175
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 176
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 177
    const-string v3, "\u5185\u5b58\u6620\u5c04"

    const-string v4, "\u5e94\u7528\u76ee\u5f55"

    const-string v7, "\u6253\u5f00\u7684\u6587\u4ef6"

    filled-new-array {v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 178
    const/4 v4, 0x0

    :goto_0
    const/4 v7, 0x3

    if-ge v4, v7, :cond_0

    .line 179
    nop

    .line 180
    aget-object v7, v3, v4

    invoke-direct {p0, v7}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 181
    new-instance v9, Lcom/inject/FileWindow$5;

    invoke-direct {v9, p0, v4}, Lcom/inject/FileWindow$5;-><init>(Lcom/inject/FileWindow;I)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    iget-object v9, p0, Lcom/inject/FileWindow;->modeChips:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 192
    :cond_0
    new-instance v3, Lcom/inject/WrapRow;

    iget-object v4, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    const/4 v7, 0x6

    invoke-direct {p0, v7}, Lcom/inject/FileWindow;->dp(I)I

    move-result v9

    invoke-direct {v3, v4, v9}, Lcom/inject/WrapRow;-><init>(Landroid/content/Context;I)V

    .line 193
    :goto_1
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-lez v4, :cond_1

    .line 194
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 195
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 196
    invoke-virtual {v3, v4}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    .line 197
    goto :goto_1

    .line 198
    :cond_1
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    .line 201
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->accentText()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 202
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 203
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    invoke-direct {p0, v6}, Lcom/inject/FileWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/inject/FileWindow;->dp(I)I

    move-result v9

    const/4 v10, 0x4

    invoke-direct {p0, v10}, Lcom/inject/FileWindow;->dp(I)I

    move-result v10

    invoke-virtual {v0, v4, v9, v2, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 204
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    new-instance v0, Landroid/widget/ListView;

    iget-object v4, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    .line 207
    iget-object v0, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 208
    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Bg;->available(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v9

    invoke-virtual {v0, v9}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 209
    :cond_2
    new-instance v0, Lcom/inject/FileWindow$Adapter;

    invoke-direct {v0, p0, v4}, Lcom/inject/FileWindow$Adapter;-><init>(Lcom/inject/FileWindow;Lcom/inject/FileWindow$1;)V

    iput-object v0, p0, Lcom/inject/FileWindow;->adapter:Lcom/inject/FileWindow$Adapter;

    .line 210
    iget-object v0, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    iget-object v4, p0, Lcom/inject/FileWindow;->adapter:Lcom/inject/FileWindow$Adapter;

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 211
    iget-object v0, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    new-instance v4, Lcom/inject/FileWindow$6;

    invoke-direct {v4, p0}, Lcom/inject/FileWindow$6;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 217
    iget-object v0, p0, Lcom/inject/FileWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    .line 221
    iget-object v0, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 222
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    .line 223
    iget-object v0, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 224
    iget-object v0, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    invoke-virtual {v0, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 225
    iget-object v0, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 226
    iget-object v0, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    invoke-direct {p0, v7}, Lcom/inject/FileWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v7}, Lcom/inject/FileWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v7}, Lcom/inject/FileWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v7}, Lcom/inject/FileWindow;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 227
    iget-object v0, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 228
    iget-object v0, p0, Lcom/inject/FileWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    const-string v2, "\u8fd4\u56de\u5217\u8868"

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 234
    new-instance v3, Lcom/inject/FileWindow$7;

    invoke-direct {v3, p0}, Lcom/inject/FileWindow$7;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    const-string v2, "\u5bfc\u51fa\u5230\u4e0b\u8f7d"

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 244
    new-instance v3, Lcom/inject/FileWindow$8;

    invoke-direct {v3, p0}, Lcom/inject/FileWindow$8;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    const-string v2, "\u590d\u5236\u8def\u5f84"

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 253
    new-instance v3, Lcom/inject/FileWindow$9;

    invoke-direct {v3, p0}, Lcom/inject/FileWindow$9;-><init>(Lcom/inject/FileWindow;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    return-void
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 264
    new-instance v0, Lcom/inject/FitTextView;

    iget-object v1, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 265
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setTextColor(I)V

    .line 267
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 268
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setGravity(I)V

    .line 269
    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/inject/FileWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/inject/FileWindow;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, p1, v4}, Lcom/inject/FitTextView;->setPadding(IIII)V

    .line 270
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p1

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/inject/FileWindow;->dp(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-direct {p0, p1, v1, v3, v3}, Lcom/inject/FileWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 273
    invoke-direct {p0, v2}, Lcom/inject/FileWindow;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 274
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    return-object v0
.end method

.method private colorOf(I)I
    .locals 0

    .line 396
    packed-switch p1, :pswitch_data_0

    .line 408
    :pswitch_0
    const p1, -0xb4aa9d

    return p1

    .line 407
    :pswitch_1
    const p1, -0x9b8b75

    return p1

    .line 406
    :pswitch_2
    const p1, -0xf15a17

    return p1

    .line 405
    :pswitch_3
    const p1, -0x13b767

    return p1

    .line 404
    :pswitch_4
    const p1, -0xeb475a

    return p1

    .line 403
    :pswitch_5
    const p1, -0x265bbf

    return p1

    .line 402
    :pswitch_6
    const p1, -0xa4a42a

    return p1

    .line 401
    :pswitch_7
    const p1, -0x83a301

    return p1

    .line 400
    :pswitch_8
    const p1, -0xc47d0a

    return p1

    .line 399
    :pswitch_9
    const p1, -0x1fa8b6

    return p1

    .line 398
    :pswitch_a
    const p1, -0xde69a5

    return p1

    .line 397
    :pswitch_b
    const p1, -0xc0c0ba

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private copyPath()V
    .locals 4

    .line 649
    iget-object v0, p0, Lcom/inject/FileWindow;->current:Lcom/inject/FileScanner$Item;

    if-nez v0, :cond_0

    .line 650
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u5148\u9009\u4e00\u4e2a\u6587\u4ef6"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
    return-void

    .line 654
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    const-string v1, "clipboard"

    .line 655
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 656
    if-eqz v0, :cond_1

    .line 657
    const-string v1, "path"

    iget-object v2, p0, Lcom/inject/FileWindow;->current:Lcom/inject/FileScanner$Item;

    iget-object v2, v2, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 658
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u8def\u5f84\u5df2\u590d\u5236"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 662
    :cond_1
    goto :goto_0

    .line 660
    :catchall_0
    move-exception v0

    .line 661
    iget-object v1, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u590d\u5236\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 663
    :goto_0
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 287
    int-to-float p1, p1

    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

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

.method private exportAll()V
    .locals 3

    .line 572
    iget-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 573
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u5217\u8868\u662f\u7a7a\u7684"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 574
    return-void

    .line 576
    :cond_0
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u6279\u91cf\u5bfc\u51fa\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 577
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 578
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/inject/FileWindow$10;

    invoke-direct {v2, p0, v0}, Lcom/inject/FileWindow$10;-><init>(Lcom/inject/FileWindow;Ljava/util/ArrayList;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 617
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 618
    return-void
.end method

.method private exportCurrent()V
    .locals 5

    .line 621
    iget-object v0, p0, Lcom/inject/FileWindow;->current:Lcom/inject/FileScanner$Item;

    .line 622
    if-nez v0, :cond_0

    .line 623
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u5148\u9009\u4e00\u4e2a\u6587\u4ef6"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 624
    return-void

    .line 626
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 627
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1

    .line 628
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u53ea\u80fd\u5bfc\u51fa\u6587\u4ef6\uff0c\u4e0d\u80fd\u5bfc\u51fa\u76ee\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 629
    return-void

    .line 631
    :cond_1
    iget-object v2, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5bfc\u51fa\u4e2d\u2026 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 632
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/inject/FileWindow$11;

    invoke-direct {v3, p0, v0, v1}, Lcom/inject/FileWindow$11;-><init>(Lcom/inject/FileWindow;Lcom/inject/FileScanner$Item;Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 645
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 646
    return-void
.end method

.method private goUp()V
    .locals 3

    .line 321
    iget v0, p0, Lcom/inject/FileWindow;->mode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 322
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    const-string v1, "\u53ea\u6709\u300c\u5e94\u7528\u76ee\u5f55\u300d\u53ef\u4ee5\u7528\u4e0a\u7ea7\u76ee\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    return-void

    .line 325
    :cond_0
    iget-object v0, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    if-nez v0, :cond_1

    .line 326
    return-void

    .line 328
    :cond_1
    iget-object v0, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 329
    iget-object v1, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 330
    :goto_0
    if-eqz v0, :cond_4

    iget-object v2, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 331
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 334
    :cond_3
    iput-object v0, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    goto :goto_2

    .line 332
    :cond_4
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    .line 336
    :goto_2
    invoke-direct {p0}, Lcom/inject/FileWindow;->refresh()V

    .line 337
    return-void
.end method

.method private static kindOf(Ljava/lang/String;Z)I
    .locals 12

    .line 375
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    .line 376
    :cond_0
    const-string p1, ""

    if-nez p0, :cond_1

    move-object p0, p1

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 377
    :goto_0
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 378
    const/4 v2, 0x1

    if-lez v1, :cond_2

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 379
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/16 v1, 0xb

    const/16 v3, 0xa

    const/16 v4, 0x9

    const/16 v5, 0x8

    const/4 v6, 0x7

    const/4 v7, 0x6

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    sparse-switch p0, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string p0, "plist"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x27

    goto/16 :goto_2

    :sswitch_1
    const-string p0, "webp"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x5

    goto/16 :goto_2

    :sswitch_2
    const-string p0, "webm"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x21

    goto/16 :goto_2

    :sswitch_3
    const-string p0, "vdex"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x10

    goto/16 :goto_2

    :sswitch_4
    const-string p0, "json"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x26

    goto/16 :goto_2

    :sswitch_5
    const-string p0, "jpeg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x4

    goto/16 :goto_2

    :sswitch_6
    const-string p0, "heic"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x8

    goto/16 :goto_2

    :sswitch_7
    const-string p0, "flac"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x1c

    goto/16 :goto_2

    :sswitch_8
    const-string p0, "conf"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x28

    goto/16 :goto_2

    :sswitch_9
    const-string p0, "apks"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    goto/16 :goto_2

    :sswitch_a
    const-string p0, "zip"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x11

    goto/16 :goto_2

    :sswitch_b
    const-string p0, "xml"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x25

    goto/16 :goto_2

    :sswitch_c
    const-string p0, "wav"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x18

    goto/16 :goto_2

    :sswitch_d
    const-string p0, "txt"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x9

    goto/16 :goto_2

    :sswitch_e
    const-string p0, "tar"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x15

    goto/16 :goto_2

    :sswitch_f
    const-string p0, "png"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x2

    goto/16 :goto_2

    :sswitch_10
    const-string p0, "ogg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x19

    goto/16 :goto_2

    :sswitch_11
    const-string p0, "oat"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0xf

    goto/16 :goto_2

    :sswitch_12
    const-string p0, "mp4"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x1d

    goto/16 :goto_2

    :sswitch_13
    const-string p0, "mp3"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x17

    goto/16 :goto_2

    :sswitch_14
    const-string p0, "mkv"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x1e

    goto/16 :goto_2

    :sswitch_15
    const-string p0, "log"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0xb

    goto/16 :goto_2

    :sswitch_16
    const-string p0, "m4a"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x1a

    goto/16 :goto_2

    :sswitch_17
    const-string p0, "jpg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x3

    goto/16 :goto_2

    :sswitch_18
    const-string p0, "jar"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x12

    goto/16 :goto_2

    :sswitch_19
    const-string p0, "gif"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x6

    goto/16 :goto_2

    :sswitch_1a
    const-string p0, "dex"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0xe

    goto/16 :goto_2

    :sswitch_1b
    const-string p0, "csv"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0xc

    goto/16 :goto_2

    :sswitch_1c
    const-string p0, "bmp"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x7

    goto/16 :goto_2

    :sswitch_1d
    const-string p0, "avi"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x1f

    goto/16 :goto_2

    :sswitch_1e
    const-string p0, "apk"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto/16 :goto_2

    :sswitch_1f
    const-string p0, "aac"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x1b

    goto/16 :goto_2

    :sswitch_20
    const-string p0, "3gp"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x20

    goto/16 :goto_2

    :sswitch_21
    const-string p0, "xz"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x16

    goto :goto_2

    :sswitch_22
    const-string p0, "so"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0xd

    goto :goto_2

    :sswitch_23
    const-string p0, "md"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0xa

    goto :goto_2

    :sswitch_24
    const-string p0, "gz"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x14

    goto :goto_2

    :sswitch_25
    const-string p0, "db"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x22

    goto :goto_2

    :sswitch_26
    const-string p0, "7z"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x13

    goto :goto_2

    :sswitch_27
    const-string p0, "sqlite"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x23

    goto :goto_2

    :sswitch_28
    const-string p0, "properties"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x29

    goto :goto_2

    :sswitch_29
    const-string p0, "sqlite3"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 v0, 0x24

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v0, -0x1

    :goto_2
    packed-switch v0, :pswitch_data_0

    .line 391
    return v2

    .line 390
    :pswitch_0
    return v1

    .line 389
    :pswitch_1
    return v3

    .line 388
    :pswitch_2
    return v4

    .line 387
    :pswitch_3
    return v5

    .line 386
    :pswitch_4
    return v6

    .line 385
    :pswitch_5
    return v7

    .line 384
    :pswitch_6
    return v8

    .line 383
    :pswitch_7
    return v9

    .line 382
    :pswitch_8
    return v10

    .line 380
    :pswitch_9
    return v11

    :sswitch_data_0
    .sparse-switch
        -0x759c5e59 -> :sswitch_29
        -0x373272cd -> :sswitch_28
        -0x35579ff4 -> :sswitch_27
        0x723 -> :sswitch_26
        0xc7e -> :sswitch_25
        0xcf3 -> :sswitch_24
        0xd97 -> :sswitch_23
        0xe5c -> :sswitch_22
        0xf02 -> :sswitch_21
        0xcc5c -> :sswitch_20
        0x17843 -> :sswitch_1f
        0x17a1c -> :sswitch_1e
        0x17ad4 -> :sswitch_1d
        0x17d85 -> :sswitch_1c
        0x18206 -> :sswitch_1b
        0x18417 -> :sswitch_1a
        0x18fc4 -> :sswitch_19
        0x19a1b -> :sswitch_18
        0x19be1 -> :sswitch_17
        0x19fda -> :sswitch_16
        0x1a344 -> :sswitch_15
        0x1a698 -> :sswitch_14
        0x1a6f0 -> :sswitch_13
        0x1a6f1 -> :sswitch_12
        0x1ace2 -> :sswitch_11
        0x1ad8f -> :sswitch_10
        0x1b229 -> :sswitch_f
        0x1bfa5 -> :sswitch_e
        0x1c270 -> :sswitch_d
        0x1caec -> :sswitch_c
        0x1d017 -> :sswitch_b
        0x1d721 -> :sswitch_a
        0x2dc9d7 -> :sswitch_9
        0x2eaf24 -> :sswitch_8
        0x2fff68 -> :sswitch_7
        0x30ced7 -> :sswitch_6
        0x31e068 -> :sswitch_5
        0x31ece8 -> :sswitch_4
        0x3727e1 -> :sswitch_3
        0x379f99 -> :sswitch_2
        0x379f9c -> :sswitch_1
        0x65cf90e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private newParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 88
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 89
    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    .line 90
    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    .line 91
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    .line 92
    invoke-static {v0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelHeight(Landroid/content/Context;)I

    move-result v3

    const/16 v5, 0x28

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 96
    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 97
    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelX(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 98
    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelY(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 99
    return-object v1
.end method

.method private open(Lcom/inject/FileScanner$Item;)V
    .locals 7

    .line 340
    iget v0, p0, Lcom/inject/FileWindow;->mode:I

    const/4 v1, 0x2

    const-string v2, "\u76ee\u5f55"

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/inject/FileScanner$Item;->note:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 341
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 342
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 343
    iput-object v0, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    .line 344
    invoke-direct {p0}, Lcom/inject/FileWindow;->refresh()V

    .line 345
    return-void

    .line 348
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 350
    iget-object v3, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    :try_start_0
    const-string v3, "\u5927\u5c0f: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/inject/FileScanner;->sizeOf(Ljava/io/File;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/inject/FileScanner;->human(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "    "

    .line 353
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "\u6587\u4ef6"

    :goto_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    goto :goto_1

    .line 354
    :catchall_0
    move-exception v2

    .line 356
    :goto_1
    invoke-static {v0}, Lcom/inject/FileScanner;->preview(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 357
    if-eqz v0, :cond_2

    .line 358
    const-string v2, "\u2014\u2014 \u5185\u5bb9\u9884\u89c8\uff08\u6700\u591a 8KB\uff09\u2014\u2014\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 360
    :cond_2
    const-string v0, "(\u65e0\u6cd5\u8bfb\u53d6\u5185\u5bb9\uff0c\u53ef\u80fd\u4e0d\u5b58\u5728\u6216\u6ca1\u6709\u6743\u9650)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    :goto_2
    iput-object p1, p0, Lcom/inject/FileWindow;->current:Lcom/inject/FileScanner$Item;

    .line 363
    iget-object p1, p0, Lcom/inject/FileWindow;->detailText:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    iget-object p1, p0, Lcom/inject/FileWindow;->list:Landroid/widget/ListView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 365
    iget-object p1, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 366
    iget-object p1, p0, Lcom/inject/FileWindow;->detail:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 367
    return-void
.end method

.method private refresh()V
    .locals 8

    .line 291
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/inject/FileWindow;->modeChips:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4

    .line 292
    iget-object v2, p0, Lcom/inject/FileWindow;->modeChips:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 293
    iget v4, p0, Lcom/inject/FileWindow;->mode:I

    if-ne v1, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 294
    :goto_1
    if-eqz v4, :cond_1

    const v5, 0x333b82f6

    goto :goto_2

    :cond_1
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result v5

    :goto_2
    const/16 v6, 0x10

    invoke-direct {p0, v6}, Lcom/inject/FileWindow;->dp(I)I

    move-result v6

    if-eqz v4, :cond_2

    const v7, -0xc47d0a

    goto :goto_3

    :cond_2
    const/4 v7, 0x0

    :goto_3
    invoke-direct {p0, v5, v6, v3, v7}, Lcom/inject/FileWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 295
    if-eqz v4, :cond_3

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v3

    goto :goto_4

    :cond_3
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v3

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 291
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 297
    :cond_4
    iget-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 299
    :try_start_0
    iget v0, p0, Lcom/inject/FileWindow;->mode:I

    if-nez v0, :cond_5

    .line 300
    iget-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-static {}, Lcom/inject/FileScanner;->openFiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 301
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u5f00\u7684\u6587\u4ef6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\uff08fd\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_5

    .line 302
    :cond_5
    iget v0, p0, Lcom/inject/FileWindow;->mode:I

    if-ne v0, v3, :cond_6

    .line 303
    iget-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-static {}, Lcom/inject/FileScanner;->mappedFiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 304
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6620\u5c04\u8fdb\u5185\u5b58\u7684\u6587\u4ef6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 306
    :cond_6
    iget-object v0, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    if-nez v0, :cond_7

    .line 307
    iget-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    iget-object v1, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/inject/FileScanner;->appDirs(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 308
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5e94\u7528\u76ee\u5f55 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\uff08\u70b9\u76ee\u5f55\u8fdb\u5165\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 310
    :cond_7
    iget-object v0, p0, Lcom/inject/FileWindow;->rows:Ljava/util/List;

    iget-object v1, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    invoke-static {v1}, Lcom/inject/FileScanner;->listDir(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 311
    iget-object v0, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/inject/FileWindow;->currentDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 316
    :goto_5
    goto :goto_6

    .line 314
    :catchall_0
    move-exception v0

    .line 315
    iget-object v1, p0, Lcom/inject/FileWindow;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 317
    :goto_6
    iget-object v0, p0, Lcom/inject/FileWindow;->adapter:Lcom/inject/FileWindow$Adapter;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/inject/FileWindow;->adapter:Lcom/inject/FileWindow$Adapter;

    invoke-virtual {v0}, Lcom/inject/FileWindow$Adapter;->notifyDataSetChanged()V

    .line 318
    :cond_8
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 279
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 280
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 281
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 282
    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 283
    :cond_0
    return-object v0
.end method

.method private timeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 563
    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    .line 564
    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-gtz p1, :cond_0

    return-object v0

    .line 565
    :cond_0
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v3, "yy-MM-dd HH:mm"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 566
    :catchall_0
    move-exception p1

    .line 567
    return-object v0
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 76
    iget-boolean v0, p0, Lcom/inject/FileWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 78
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/FileWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    goto :goto_0

    .line 79
    :catchall_0
    move-exception v0

    .line 80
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

    .line 82
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/FileWindow;->shown:Z

    .line 83
    return-void
.end method

.method isShown()Z
    .locals 1

    .line 61
    iget-boolean v0, p0, Lcom/inject/FileWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    .line 65
    iget-boolean v0, p0, Lcom/inject/FileWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/inject/FileWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 67
    :cond_1
    iget-object v0, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/FileWindow;->build()V

    .line 68
    :cond_2
    invoke-direct {p0}, Lcom/inject/FileWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/FileWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 69
    iget-object v0, p0, Lcom/inject/FileWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/FileWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/FileWindow;->shown:Z

    .line 71
    iget-object v0, p0, Lcom/inject/FileWindow;->root:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    .line 72
    invoke-direct {p0}, Lcom/inject/FileWindow;->refresh()V

    .line 73
    return-void
.end method
