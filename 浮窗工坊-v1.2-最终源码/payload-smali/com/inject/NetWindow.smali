.class final Lcom/inject/NetWindow;
.super Ljava/lang/Object;
.source "NetWindow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/NetWindow$Adapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private adapter:Lcom/inject/NetWindow$Adapter;

.field private final ctx:Landroid/content/Context;

.field private detail:Landroid/widget/ScrollView;

.field private detailText:Landroid/widget/TextView;

.field private list:Landroid/widget/ListView;

.field private listParent:Landroid/widget/LinearLayout;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private root:Landroid/widget/LinearLayout;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/inject/NetHook$Rec;",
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

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/inject/NetWindow;->ui:Landroid/os/Handler;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/NetWindow;->rows:Ljava/util/List;

    .line 50
    iput-object p1, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    .line 51
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/NetWindow;->wm:Landroid/view/WindowManager;

    .line 52
    return-void
.end method

.method static synthetic access$000(Lcom/inject/NetWindow;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/inject/NetWindow;->refresh()V

    return-void
.end method

.method static synthetic access$100(Lcom/inject/NetWindow;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/inject/NetWindow;I)I
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/inject/NetWindow;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/inject/NetWindow;)Landroid/widget/LinearLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$300(Lcom/inject/NetWindow;)Landroid/view/WindowManager;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/inject/NetWindow;)Ljava/util/List;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->rows:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/inject/NetWindow;Lcom/inject/NetHook$Rec;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/inject/NetWindow;->showDetail(Lcom/inject/NetHook$Rec;)V

    return-void
.end method

.method static synthetic access$700(Lcom/inject/NetWindow;)Landroid/widget/ScrollView;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/inject/NetWindow;)Landroid/widget/ListView;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/inject/NetWindow;)Landroid/content/Context;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method private build()V
    .locals 10

    .line 97
    new-instance v0, Lcom/inject/Layout2;

    iget-object v1, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->landscape(Landroid/content/Context;)Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/inject/Layout2;-><init>(Landroid/content/Context;Z)V

    .line 98
    iget-object v1, v0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    .line 99
    iget-object v1, v0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    .line 100
    iget-object v0, v0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/inject/NetWindow;->listParent:Landroid/widget/LinearLayout;

    .line 101
    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->dp(I)I

    move-result v4

    invoke-static {}, Lcom/inject/Ui;->bgAlpha()I

    move-result v5

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->dp(I)I

    move-result v6

    const/4 v7, 0x1

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v8

    invoke-direct {p0, v5, v6, v7, v8}, Lcom/inject/NetWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-static {v0, v2, v4, v5}, Lcom/inject/Bg;->apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V

    .line 102
    iget-object v0, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/inject/NetWindow;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/inject/NetWindow;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/inject/NetWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/inject/NetWindow;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v6, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 106
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 108
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    const-string v4, "\u7f51\u7edc\u8bf7\u6c42"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    const/high16 v4, 0x41700000    # 15.0f

    const/4 v6, 0x2

    invoke-virtual {v3, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 112
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 113
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    const-string v3, "\u6e05\u7a7a"

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 116
    new-instance v4, Lcom/inject/NetWindow$1;

    invoke-direct {v4, p0}, Lcom/inject/NetWindow$1;-><init>(Lcom/inject/NetWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    const-string v3, "\u00d7"

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 126
    new-instance v4, Lcom/inject/NetWindow$2;

    invoke-direct {v4, p0}, Lcom/inject/NetWindow$2;-><init>(Lcom/inject/NetWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    new-instance v3, Landroid/widget/HorizontalScrollView;

    iget-object v4, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v3, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 135
    invoke-virtual {v3, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 136
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    new-instance v3, Lcom/inject/NetWindow$3;

    invoke-direct {v3, p0}, Lcom/inject/NetWindow$3;-><init>(Lcom/inject/NetWindow;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 167
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    .line 168
    iget-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->accentText()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    iget-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 170
    iget-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    invoke-direct {p0, v6}, Lcom/inject/NetWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/inject/NetWindow;->dp(I)I

    move-result v7

    const/4 v9, 0x4

    invoke-direct {p0, v9}, Lcom/inject/NetWindow;->dp(I)I

    move-result v9

    invoke-virtual {v0, v4, v7, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 171
    iget-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    new-instance v0, Landroid/widget/ListView;

    iget-object v4, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    .line 174
    iget-object v0, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 175
    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Bg;->available(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 176
    :cond_0
    new-instance v0, Lcom/inject/NetWindow$Adapter;

    invoke-direct {v0, p0, v4}, Lcom/inject/NetWindow$Adapter;-><init>(Lcom/inject/NetWindow;Lcom/inject/NetWindow$1;)V

    iput-object v0, p0, Lcom/inject/NetWindow;->adapter:Lcom/inject/NetWindow$Adapter;

    .line 177
    iget-object v0, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    iget-object v4, p0, Lcom/inject/NetWindow;->adapter:Lcom/inject/NetWindow$Adapter;

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 178
    iget-object v0, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    new-instance v4, Lcom/inject/NetWindow$4;

    invoke-direct {v4, p0}, Lcom/inject/NetWindow$4;-><init>(Lcom/inject/NetWindow;)V

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 184
    iget-object v0, p0, Lcom/inject/NetWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v7, v9, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    .line 188
    iget-object v0, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 189
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    .line 190
    iget-object v0, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    iget-object v0, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    invoke-virtual {v0, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 192
    iget-object v0, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 193
    iget-object v0, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/inject/NetWindow;->dp(I)I

    move-result v3

    invoke-virtual {v0, v4, v5, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 194
    iget-object v0, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 195
    iget-object v0, p0, Lcom/inject/NetWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    const-string v0, "\u8fd4\u56de\u5217\u8868"

    invoke-direct {p0, v0}, Lcom/inject/NetWindow;->chip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 199
    new-instance v2, Lcom/inject/NetWindow$5;

    invoke-direct {v2, p0}, Lcom/inject/NetWindow$5;-><init>(Lcom/inject/NetWindow;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    return-void
.end method

.method private chip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 210
    new-instance v0, Lcom/inject/FitTextView;

    iget-object v1, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 211
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setTextColor(I)V

    .line 213
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 214
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setGravity(I)V

    .line 215
    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/inject/NetWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/NetWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/inject/NetWindow;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/inject/NetWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, p1, v4}, Lcom/inject/FitTextView;->setPadding(IIII)V

    .line 216
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p1

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/inject/NetWindow;->dp(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-direct {p0, p1, v1, v3, v3}, Lcom/inject/NetWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 217
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    invoke-direct {p0, v2}, Lcom/inject/NetWindow;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 220
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 233
    int-to-float p1, p1

    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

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

    .line 82
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 83
    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    .line 84
    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    .line 85
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    .line 86
    invoke-static {v0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelHeight(Landroid/content/Context;)I

    move-result v3

    const/16 v5, 0x28

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 90
    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 91
    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelX(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 92
    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelY(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 93
    return-object v1
.end method

.method private refresh()V
    .locals 3

    .line 237
    iget-object v0, p0, Lcom/inject/NetWindow;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 238
    iget-object v0, p0, Lcom/inject/NetWindow;->rows:Ljava/util/List;

    invoke-static {}, Lcom/inject/NetHook;->snapshot()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 239
    iget-object v0, p0, Lcom/inject/NetWindow;->adapter:Lcom/inject/NetWindow$Adapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/NetWindow;->adapter:Lcom/inject/NetWindow$Adapter;

    invoke-virtual {v0}, Lcom/inject/NetWindow$Adapter;->notifyDataSetChanged()V

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 241
    iget-object v0, p0, Lcom/inject/NetWindow;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/inject/NetWindow;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 242
    const-string v1, "\u6682\u65e0\u8bf7\u6c42\uff08\u8be5\u5e94\u7528\u53ef\u80fd\u6ca1\u7528 OkHttp\uff0c\u6216\u5ba2\u6237\u7aef\u5728 hook \u4e4b\u524d\u5c31\u5efa\u597d\u4e86\uff09"

    goto :goto_0

    .line 243
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/NetWindow;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6761\uff0c\u70b9\u4e00\u6761\u770b\u8be6\u60c5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 241
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    :cond_2
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 225
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 226
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 227
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 228
    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 229
    :cond_0
    return-object v0
.end method

.method private showDetail(Lcom/inject/NetHook$Rec;)V
    .locals 6

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 249
    const-string v1, "\u65f6\u95f4  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm:ss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    iget-wide v4, p1, Lcom/inject/NetHook$Rec;->time:J

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 250
    const-string v2, "   \u8017\u65f6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/inject/NetHook$Rec;->ms:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    const-string v1, "\u3010\u8bf7\u6c42\u3011\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/inject/NetHook$Rec;->method:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/inject/NetHook$Rec;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    iget-object v1, p1, Lcom/inject/NetHook$Rec;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p1, Lcom/inject/NetHook$Rec;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    :cond_0
    iget-object v1, p1, Lcom/inject/NetHook$Rec;->reqBody:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 254
    const-string v1, "\u8bf7\u6c42\u4f53\uff1a\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Lcom/inject/NetHook$Rec;->reqBody:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    :cond_1
    const-string v1, "\u3010\u54cd\u5e94\u3011 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Lcom/inject/NetHook$Rec;->code:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    iget-object v1, p1, Lcom/inject/NetHook$Rec;->respHeaders:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p1, Lcom/inject/NetHook$Rec;->respHeaders:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    :cond_2
    iget-object v1, p1, Lcom/inject/NetHook$Rec;->respBody:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 259
    const-string v1, "\u54cd\u5e94\u4f53\uff1a\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lcom/inject/NetHook$Rec;->respBody:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    :cond_3
    iget-object p1, p0, Lcom/inject/NetWindow;->detailText:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    iget-object p1, p0, Lcom/inject/NetWindow;->list:Landroid/widget/ListView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setVisibility(I)V

    .line 263
    iget-object p1, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 264
    iget-object p1, p0, Lcom/inject/NetWindow;->detail:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 265
    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    .line 70
    iget-boolean v0, p0, Lcom/inject/NetWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 72
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/NetWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    goto :goto_0

    .line 73
    :catchall_0
    move-exception v0

    .line 74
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

    .line 76
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/NetWindow;->shown:Z

    .line 77
    return-void
.end method

.method isShown()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/inject/NetWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    .line 59
    iget-boolean v0, p0, Lcom/inject/NetWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/inject/NetWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 61
    :cond_1
    iget-object v0, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/NetWindow;->build()V

    .line 62
    :cond_2
    invoke-direct {p0}, Lcom/inject/NetWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/NetWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 63
    iget-object v0, p0, Lcom/inject/NetWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/NetWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/NetWindow;->shown:Z

    .line 65
    iget-object v0, p0, Lcom/inject/NetWindow;->root:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    .line 66
    invoke-direct {p0}, Lcom/inject/NetWindow;->refresh()V

    .line 67
    return-void
.end method
