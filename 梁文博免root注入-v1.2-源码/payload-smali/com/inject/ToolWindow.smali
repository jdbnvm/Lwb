.class final Lcom/inject/ToolWindow;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/ToolWindow$RowAdapter;,
        Lcom/inject/ToolWindow$Froze;,
        Lcom/inject/ToolWindow$Fav;
    }
.end annotation


# static fields
.field private static final BAD:I = -0x9495

.field private static final OK:I = -0xb52180

.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private adapter:Lcom/inject/ToolWindow$RowAdapter;

.field private final cfg:Lcom/inject/Config;

.field private final ctx:Landroid/content/Context;

.field private favChip:Landroid/widget/TextView;

.field private final favs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/inject/ToolWindow$Fav;",
            ">;"
        }
    .end annotation
.end field

.field private freezeFails:I

.field private freezeTask:Ljava/lang/Runnable;

.field private freezeWrites:I

.field private final frozen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/inject/ToolWindow$Froze;",
            ">;"
        }
    .end annotation
.end field

.field private frozenChip:Landroid/widget/TextView;

.field private inputText:Ljava/lang/String;

.field private keypad:Landroid/view/View;

.field private listParent:Landroid/widget/LinearLayout;

.field private listView:Landroid/widget/ListView;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private memTask:Ljava/lang/Runnable;

.field private memView:Landroid/widget/TextView;

.field private op:I

.field private final opViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private results:[J

.field private root:Landroid/widget/LinearLayout;

.field private final rows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile scanning:Z

.field private final selected:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private selfHold:[J

.field private shown:Z

.field private statusView:Landroid/widget/TextView;

.field private type:I

.field private final typeViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final ui:Landroid/os/Handler;

.field private valueView:Landroid/widget/TextView;

.field private viewMode:I

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    sget v0, Lcom/inject/ToolState;->type:I

    iput v0, p0, Lcom/inject/ToolWindow;->type:I

    sget v0, Lcom/inject/ToolState;->op:I

    iput v0, p0, Lcom/inject/ToolWindow;->op:I

    sget-object v0, Lcom/inject/ToolState;->results:[J

    iput-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    sget-object v0, Lcom/inject/ToolState;->valueText:Ljava/lang/String;

    iput-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->typeViews:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->opViews:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/inject/Config;->read(Landroid/content/Context;)Lcom/inject/Config;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolWindow;->cfg:Lcom/inject/Config;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    return-void
.end method

.method static synthetic access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/inject/ToolWindow;I)I
    .locals 0

    iput p1, p0, Lcom/inject/ToolWindow;->op:I

    return p1
.end method

.method static synthetic access$1100(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->toggleKeypad()V

    return-void
.end method

.method static synthetic access$1200(Lcom/inject/ToolWindow;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->onKey(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/inject/ToolWindow;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->startSearch(Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/inject/ToolWindow;)[J
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->results:[J

    return-object p0
.end method

.method static synthetic access$1402(Lcom/inject/ToolWindow;[J)[J
    .locals 0

    iput-object p1, p0, Lcom/inject/ToolWindow;->results:[J

    return-object p1
.end method

.method static synthetic access$1500(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->runSelfTest()V

    return-void
.end method

.method static synthetic access$1600(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->notifyData()V

    return-void
.end method

.method static synthetic access$1700(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->writeSelected()V

    return-void
.end method

.method static synthetic access$1800(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->freezeSelected()V

    return-void
.end method

.method static synthetic access$1900(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->addFavSelected()V

    return-void
.end method

.method static synthetic access$200(Lcom/inject/ToolWindow;I)J
    .locals 0

    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->addrAt(I)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$2000(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->removeFavSelected()V

    return-void
.end method

.method static synthetic access$2100(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->unfreezeSelected()V

    return-void
.end method

.method static synthetic access$2200(Lcom/inject/ToolWindow;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/inject/ToolWindow;->shown:Z

    return p0
.end method

.method static synthetic access$2302(Lcom/inject/ToolWindow;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    iput-object p1, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$2400(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->updateMemText()V

    return-void
.end method

.method static synthetic access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/inject/ToolWindow;)I
    .locals 0

    iget p0, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    return p0
.end method

.method static synthetic access$2708(Lcom/inject/ToolWindow;)I
    .locals 2

    iget v0, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    return v0
.end method

.method static synthetic access$2800(Lcom/inject/ToolWindow;)I
    .locals 0

    iget p0, p0, Lcom/inject/ToolWindow;->freezeFails:I

    return p0
.end method

.method static synthetic access$2808(Lcom/inject/ToolWindow;)I
    .locals 2

    iget v0, p0, Lcom/inject/ToolWindow;->freezeFails:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/inject/ToolWindow;->freezeFails:I

    return v0
.end method

.method static synthetic access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/inject/ToolWindow;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/inject/ToolWindow;->toggleSelect(J)V

    return-void
.end method

.method static synthetic access$3002(Lcom/inject/ToolWindow;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/inject/ToolWindow;->scanning:Z

    return p1
.end method

.method static synthetic access$3102(Lcom/inject/ToolWindow;[J)[J
    .locals 0

    iput-object p1, p0, Lcom/inject/ToolWindow;->selfHold:[J

    return-object p1
.end method

.method static synthetic access$3200(Lcom/inject/ToolWindow;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/inject/ToolWindow;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/inject/ToolWindow;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$3500(Lcom/inject/ToolWindow;IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$400(Lcom/inject/ToolWindow;)I
    .locals 0

    iget p0, p0, Lcom/inject/ToolWindow;->viewMode:I

    return p0
.end method

.method static synthetic access$402(Lcom/inject/ToolWindow;I)I
    .locals 0

    iput p1, p0, Lcom/inject/ToolWindow;->viewMode:I

    return p1
.end method

.method static synthetic access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$600(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method static synthetic access$700(Lcom/inject/ToolWindow;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/inject/ToolWindow;->moveBy(II)V

    return-void
.end method

.method static synthetic access$802(Lcom/inject/ToolWindow;I)I
    .locals 0

    iput p1, p0, Lcom/inject/ToolWindow;->type:I

    return p1
.end method

.method static synthetic access$900(Lcom/inject/ToolWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/ToolWindow;->refreshAll()V

    return-void
.end method

.method private actionRow1()Landroid/view/View;
    .locals 6

    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v3, "\u641c\u7d22"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0}, Lcom/inject/ToolWindow;->accent()I

    move-result v4

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v4, v5, v1, v1}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v4, Lcom/inject/ToolWindow$11;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$11;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u518d\u6b21\u641c\u7d22"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$12;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$12;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u6e05\u7a7a"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$13;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$13;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u81ea\u68c0"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$14;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$14;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u56fe\u7247"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/inject/ToolWindow$15;

    invoke-direct {v3, p0}, Lcom/inject/ToolWindow$15;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private actionRow2()Landroid/view/View;
    .locals 5

    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v3, "\u5168\u9009"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$16;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$16;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u5168\u4e0d\u9009"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$17;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$17;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u5199\u5165\u9009\u4e2d"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$18;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$18;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u51bb\u7ed3\u9009\u4e2d"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$19;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$19;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u6536\u85cf\u9009\u4e2d"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$20;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$20;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u53d6\u6d88\u6536\u85cf"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/inject/ToolWindow$21;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$21;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u89e3\u51bb"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/inject/ToolWindow$22;

    invoke-direct {v3, p0}, Lcom/inject/ToolWindow$22;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private addFavSelected()V
    .locals 11

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u5148\u52fe\u9009\u8981\u6536\u85cf\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    nop

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    nop

    iget-object v5, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inject/ToolWindow$Fav;

    iget-wide v6, v6, Lcom/inject/ToolWindow$Fav;->addr:J

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v10, v6, v8

    if-nez v10, :cond_2

    nop

    goto :goto_2

    :cond_2
    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    new-instance v5, Lcom/inject/ToolWindow$Fav;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget v3, p0, Lcom/inject/ToolWindow;->type:I

    invoke-direct {v5, v6, v7, v3}, Lcom/inject/ToolWindow$Fav;-><init>(JI)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    :cond_4
    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lcom/inject/ToolWindow;->saveFavs()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u6536\u85cf "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\uff08\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v4}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method private addrAt(I)J
    .locals 4

    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inject/ToolWindow$Fav;

    iget-wide v0, p1, Lcom/inject/ToolWindow$Fav;->addr:J

    return-wide v0

    :cond_0
    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    nop

    iget-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    add-int/lit8 v3, v1, 0x1

    if-ne v1, p1, :cond_1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_1
    move v1, v3

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_3
    iget-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method private build()V
    .locals 8

    new-instance v0, Lcom/inject/Layout2;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->landscape(Landroid/content/Context;)Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/inject/Layout2;-><init>(Landroid/content/Context;Z)V

    iget-object v1, v0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    iget-object v0, v0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/inject/ToolWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-static {}, Lcom/inject/Ui;->bg()I

    move-result v5

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    const/4 v6, 0x1

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v7

    invoke-direct {p0, v5, v3, v6, v7}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-static {v0, v2, v4, v3}, Lcom/inject/Bg;->apply(Landroid/content/Context;Landroid/view/View;ILandroid/graphics/drawable/GradientDrawable;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->head()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->chipRow()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->opRow()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->inputRow()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->makeKeypad()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->actionRow1()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->actionRow2()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    const-string v2, "\u5185\u5b58\u8bfb\u53d6\u4e2d\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->accentText()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    const-string v4, "\u5c31\u7eea"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v7, v3, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Bg;->available(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setBackgroundColor(I)V

    :cond_0
    new-instance v0, Lcom/inject/ToolWindow$RowAdapter;

    invoke-direct {v0, p0, v1}, Lcom/inject/ToolWindow$RowAdapter;-><init>(Lcom/inject/ToolWindow;Lcom/inject/ToolWindow$1;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    new-instance v1, Lcom/inject/ToolWindow$1;

    invoke-direct {v1, p0}, Lcom/inject/ToolWindow$1;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/inject/ToolWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->loadFavs()V

    return-void
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 5

    new-instance v0, Lcom/inject/FitTextView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setGravity(I)V

    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result p1

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, p1, v4}, Lcom/inject/FitTextView;->setPadding(IIII)V

    invoke-direct {p0, v0, p2}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private chipRow()Landroid/view/View;
    .locals 6

    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_0

    nop

    invoke-static {v3}, Lcom/inject/MemTool;->typeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/inject/ToolWindow$6;

    invoke-direct {v5, p0, v3}, Lcom/inject/ToolWindow$6;-><init>(Lcom/inject/ToolWindow;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, p0, Lcom/inject/ToolWindow;->typeViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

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

.method private favFile()Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "bo_fav.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private freezeSelected()V
    .locals 9

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u5148\u5728\u53f3\u8fb9\u52fe\u9009\u8981\u51bb\u7ed3\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    nop

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-direct {p0, v4, v5}, Lcom/inject/ToolWindow;->typeOf(J)I

    move-result v4

    invoke-static {v4}, Lcom/inject/MemTool;->sizeOf(I)I

    move-result v5

    new-array v6, v5, [B

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8, v6, v1, v5}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v7

    if-ne v7, v5, :cond_2

    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {v5, v1, v4}, Lcom/inject/MemTool;->decode(Ljava/nio/ByteBuffer;II)D

    move-result-wide v5

    iget-object v7, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    new-instance v8, Lcom/inject/ToolWindow$Froze;

    invoke-direct {v8, v4, v5, v6}, Lcom/inject/ToolWindow$Froze;-><init>(ID)V

    invoke-interface {v7, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    :cond_2
    goto :goto_0

    :cond_3
    iput v1, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    iput v1, p0, Lcom/inject/ToolWindow;->freezeFails:I

    invoke-direct {p0}, Lcom/inject/ToolWindow;->startFreezeLoop()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u51bb\u7ed3 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\uff08\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\uff0c\u6bcf 80ms \u56de\u5199\u4e00\u6b21"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method private head()Landroid/view/View;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u25cf "

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Lcom/inject/ToolWindow;->cfg:Lcom/inject/Config;

    iget v5, v5, Lcom/inject/Config;->color:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v5, 0x2

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Lcom/inject/FitTextView;

    iget-object v5, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5185\u5b58\u5de5\u5177 \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lcom/inject/ToolWindow;->type:I

    invoke-static {v6}, Lcom/inject/MemTool;->typeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setTextColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setPreferSp(F)V

    const/high16 v5, 0x41100000    # 9.0f

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setMinSp(F)V

    invoke-virtual {v4, v1}, Lcom/inject/FitTextView;->setSingleLine(Z)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v1}, Lcom/inject/FitTextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u00d7"

    invoke-direct {p0, v1, v3}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    new-instance v4, Lcom/inject/ToolWindow$2;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$2;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lcom/inject/WrapRow;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {v1, v4, v5}, Lcom/inject/WrapRow;-><init>(Landroid/content/Context;I)V

    const-string v4, "\u6536\u85cf 0"

    invoke-direct {p0, v4, v3}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    new-instance v5, Lcom/inject/ToolWindow$3;

    invoke-direct {v5, p0}, Lcom/inject/ToolWindow$3;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    const-string v4, "\u51bb\u7ed3 0"

    invoke-direct {p0, v4, v3}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    new-instance v4, Lcom/inject/ToolWindow$4;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$4;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    new-instance v1, Lcom/inject/ToolWindow$5;

    invoke-direct {v1, p0}, Lcom/inject/ToolWindow$5;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private inputRow()Landroid/view/View;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    const/4 v3, 0x2

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "\u70b9\u8fd9\u91cc\u8f93\u5165\u6570\u503c"

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    :goto_0
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    const v4, 0x668fa6bf

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v4

    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v7

    invoke-direct {p0, v3, v5, v6, v7}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-virtual {v2, v5, v6, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    new-instance v3, Lcom/inject/ToolWindow$8;

    invoke-direct {v3, p0}, Lcom/inject/ToolWindow$8;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u952e\u76d8"

    invoke-direct {p0, v2, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/inject/ToolWindow$9;

    invoke-direct {v2, p0}, Lcom/inject/ToolWindow$9;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private keypadKey(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p1

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v2}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private loadFavs()V
    .locals 8

    :try_start_0
    invoke-direct {p0}, Lcom/inject/ToolWindow;->favFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v0, 0x1000

    :try_start_1
    new-array v0, v0, [C

    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/FileReader;->read([C)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_1

    invoke-virtual {v1, v0, v4, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    nop

    new-instance v0, Lorg/json/JSONArray;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    nop

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v4, v1, :cond_2

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    new-instance v3, Lcom/inject/ToolWindow$Fav;

    const-string v5, "a"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "t"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v3, v5, v6, v1}, Lcom/inject/ToolWindow$Fav;-><init>(JI)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load favs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method private makeKeypad()Landroid/view/View;
    .locals 20

    move-object/from16 v0, p0

    new-instance v1, Lcom/inject/WrapRow;

    iget-object v2, v0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    const/4 v3, 0x4

    invoke-direct {v0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-direct {v1, v2, v4}, Lcom/inject/WrapRow;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    invoke-direct {v0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Lcom/inject/WrapRow;->setPadding(IIII)V

    const-string v18, "DEL"

    const-string v19, "C"

    const-string v5, "1"

    const-string v6, "2"

    const-string v7, "3"

    const-string v8, "4"

    const-string v9, "5"

    const-string v10, "6"

    const-string v11, "7"

    const-string v12, "8"

    const-string v13, "9"

    const-string v14, "0"

    const-string v15, "."

    const-string v16, "-"

    const-string v17, "~"

    filled-new-array/range {v5 .. v19}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    const/16 v5, 0xf

    if-ge v3, v5, :cond_0

    aget-object v5, v2, v3

    new-instance v6, Lcom/inject/FitTextView;

    iget-object v7, v0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setPreferSp(F)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setMinSp(F)V

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setSingleLine(Z)V

    invoke-virtual {v6, v5}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setTextColor(I)V

    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setGravity(I)V

    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result v7

    const/16 v8, 0x8

    invoke-direct {v0, v8}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v8

    invoke-direct {v0, v7, v8, v4, v4}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x34

    invoke-direct {v0, v8}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v8

    const/16 v9, 0x22

    invoke-direct {v0, v9}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Lcom/inject/ToolWindow$10;

    invoke-direct {v7, v0, v5}, Lcom/inject/ToolWindow$10;-><init>(Lcom/inject/ToolWindow;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v6}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private moveBy(II)V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr v1, p1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    iget-object p1, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "move: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BOInject"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private newParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelHeight(Landroid/content/Context;)I

    move-result v3

    const/16 v5, 0x28

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelX(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelY(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v1
.end method

.method private notifyData()V
    .locals 1

    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    invoke-virtual {v0}, Lcom/inject/ToolWindow$RowAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method private onKey(Ljava/lang/String;)V
    .locals 2

    const-string v0, "DEL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "C"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, ""

    iput-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_2

    return-void

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    sput-object p1, Lcom/inject/ToolState;->valueText:Ljava/lang/String;

    iget-object p1, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u70b9\u8fd9\u91cc\u8f93\u5165\u6570\u503c"

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const v0, 0x668fa6bf

    goto :goto_2

    :cond_5
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v0

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private opRow()Landroid/view/View;
    .locals 6

    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    nop

    invoke-static {v3}, Lcom/inject/MemTool;->opName(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/inject/ToolWindow$7;

    invoke-direct {v5, p0, v3}, Lcom/inject/ToolWindow$7;-><init>(Lcom/inject/ToolWindow;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, p0, Lcom/inject/ToolWindow;->opViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private rebuildRows()V
    .locals 15

    iget-object v0, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    nop

    iget-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    add-int/lit8 v6, v4, 0x1

    const/16 v7, 0x190

    if-lt v4, v7, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inject/ToolWindow$Froze;

    iget-object v5, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget v11, v4, Lcom/inject/ToolWindow$Froze;->type:I

    invoke-static {v11}, Lcom/inject/MemTool;->typeName(I)Ljava/lang/String;

    move-result-object v11

    iget v12, v4, Lcom/inject/ToolWindow$Froze;->type:I

    iget-wide v13, v4, Lcom/inject/ToolWindow$Froze;->val:D

    invoke-static {v12, v13, v14}, Lcom/inject/MemTool;->formatValue(ID)Ljava/lang/String;

    move-result-object v12

    iget v4, v4, Lcom/inject/ToolWindow$Froze;->type:I

    invoke-static {v4, v7, v8}, Lcom/inject/MemTool;->readAsString(IJ)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v10, v7, v1

    aput-object v11, v7, v2

    aput-object v12, v7, v3

    const/4 v8, 0x3

    aput-object v4, v7, v8

    const-string v4, "0x%08X  %s \u9501=%s \u73b0=%s"

    invoke-static {v9, v4, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v4, v6

    goto :goto_0

    :cond_1
    :goto_1
    goto :goto_4

    :cond_2
    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    array-length v0, v0

    const/16 v4, 0x3e8

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_2
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v0, :cond_4

    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->addrAt(I)J

    move-result-wide v5

    iget-object v7, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-direct {p0, v5, v6}, Lcom/inject/ToolWindow;->typeOf(J)I

    move-result v10

    invoke-static {v10, v5, v6}, Lcom/inject/MemTool;->readAsString(IJ)Ljava/lang/String;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v9, v6, v1

    aput-object v5, v6, v2

    const-string v5, "0x%08X  %s"

    invoke-static {v8, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    invoke-virtual {v0}, Lcom/inject/ToolWindow$RowAdapter;->notifyDataSetChanged()V

    :cond_5
    invoke-direct {p0}, Lcom/inject/ToolWindow;->updateChips()V

    return-void
.end method

.method private refreshAll()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/inject/ToolWindow;->typeViews:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/inject/ToolWindow;->typeViews:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget v4, p0, Lcom/inject/ToolWindow;->type:I

    if-eq v1, v4, :cond_0

    const/4 v3, 0x0

    :cond_0
    invoke-direct {p0, v2, v3}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iget-object v2, p0, Lcom/inject/ToolWindow;->opViews:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/inject/ToolWindow;->opViews:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget v4, p0, Lcom/inject/ToolWindow;->op:I

    if-ne v1, v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    invoke-direct {p0, v2, v4}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method private removeFavSelected()V
    .locals 6

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u5148\u52fe\u9009\u8981\u53d6\u6d88\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    nop

    iget-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_0
    if-ltz v0, :cond_2

    iget-object v3, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    iget-object v4, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inject/ToolWindow$Fav;

    iget-wide v4, v4, Lcom/inject/ToolWindow$Fav;->addr:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/inject/ToolWindow;->saveFavs()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u53d6\u6d88\u6536\u85cf "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\uff08\u5171 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private runSelfTest()V
    .locals 2

    iget-boolean v0, p0, Lcom/inject/ToolWindow;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/inject/Mem;->available()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u6ca1\u6709 native \u5e93"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ToolWindow;->scanning:Z

    const-string v1, "\u81ea\u68c0\u4e2d\u2026"

    invoke-direct {p0, v1, v0}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/inject/ToolWindow$26;

    invoke-direct {v1, p0}, Lcom/inject/ToolWindow$26;-><init>(Lcom/inject/ToolWindow;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private saveFavs()V
    .locals 7

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inject/ToolWindow$Fav;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "a"

    iget-wide v5, v2, Lcom/inject/ToolWindow$Fav;->addr:J

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "t"

    iget v2, v2, Lcom/inject/ToolWindow$Fav;->type:I

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {p0}, Lcom/inject/ToolWindow;->favFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    nop

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "save favs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private setStatus(Ljava/lang/String;Z)V
    .locals 1

    iget-object p2, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/inject/ToolWindow$27;

    invoke-direct {v0, p0, p1}, Lcom/inject/ToolWindow$27;-><init>(Lcom/inject/ToolWindow;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startFreezeLoop()V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/inject/ToolWindow$24;

    invoke-direct {v0, p0}, Lcom/inject/ToolWindow$24;-><init>(Lcom/inject/ToolWindow;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startMemLoop()V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/inject/ToolWindow$23;

    invoke-direct {v0, p0}, Lcom/inject/ToolWindow$23;-><init>(Lcom/inject/ToolWindow;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startSearch(Z)V
    .locals 15

    iget-boolean v0, p0, Lcom/inject/ToolWindow;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/inject/Mem;->available()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u5f53\u524d\u8bbe\u5907\u4e0d\u652f\u6301\u5185\u5b58\u641c\u7d22"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_1
    iget v0, p0, Lcom/inject/ToolWindow;->op:I

    invoke-static {v0}, Lcom/inject/MemTool;->needValue(I)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    const/4 v4, 0x3

    :try_start_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    if-nez v0, :cond_2

    const-string v0, ""

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget v5, p0, Lcom/inject/ToolWindow;->op:I

    if-ne v5, v4, :cond_4

    const/16 v5, 0x7e

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    if-ge v5, v6, :cond_3

    iget v6, p0, Lcom/inject/ToolWindow;->type:I

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v6

    iget v8, p0, Lcom/inject/ToolWindow;->type:I

    add-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v4

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v2, "range"

    invoke-direct {v0, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    iget v5, p0, Lcom/inject/ToolWindow;->type:I

    invoke-static {v5, v0}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v4, v6

    :goto_1
    move-wide v13, v6

    move-wide v7, v4

    move-wide v5, v13

    goto :goto_3

    :catchall_0
    move-exception v0

    iget v0, p0, Lcom/inject/ToolWindow;->op:I

    if-ne v0, v4, :cond_5

    const-string v0, "\u533a\u95f4\u8bf7\u7528 \u5c0f~\u5927 \u7684\u5f62\u5f0f"

    goto :goto_2

    :cond_5
    const-string v0, "\u6570\u503c\u683c\u5f0f\u4e0d\u5bf9"

    :goto_2
    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_6
    nop

    const-wide/16 v4, 0x0

    move-wide v7, v4

    move-wide v5, v7

    :goto_3
    if-nez p1, :cond_7

    iget v0, p0, Lcom/inject/ToolWindow;->op:I

    invoke-static {v0}, Lcom/inject/MemTool;->isCompare(I)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_4

    :cond_7
    const/4 v2, 0x1

    :goto_4
    if-eqz v2, :cond_8

    iget-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    array-length v0, v0

    if-nez v0, :cond_8

    const-string v0, "\u8fd8\u6ca1\u6709\u7ed3\u679c\uff0c\u5148\u505a\u4e00\u6b21\u7cbe\u786e\u641c\u7d22"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_8
    iput-boolean v3, p0, Lcom/inject/ToolWindow;->scanning:Z

    if-eqz v2, :cond_9

    const-string v0, "\u7b5b\u9009\u4e2d\u2026"

    goto :goto_5

    :cond_9
    const-string v0, "\u641c\u7d22\u4e2d\u2026"

    :goto_5
    invoke-direct {p0, v0, v3}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    iget v4, p0, Lcom/inject/ToolWindow;->type:I

    iget v9, p0, Lcom/inject/ToolWindow;->op:I

    iget-object v3, p0, Lcom/inject/ToolWindow;->results:[J

    sget-object v10, Lcom/inject/ToolState;->vals:[D

    array-length v11, v3

    new-instance v12, Ljava/lang/Thread;

    new-instance v0, Lcom/inject/ToolWindow$25;

    move-object v1, p0

    invoke-direct/range {v0 .. v11}, Lcom/inject/ToolWindow$25;-><init>(Lcom/inject/ToolWindow;Z[JIDDI[DI)V

    invoke-direct {v12, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private stopFreeze()V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private stopMemLoop()V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private styleChip(Landroid/widget/TextView;Z)V
    .locals 4

    if-eqz p2, :cond_0

    const v0, 0x333b82f6

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v0

    :goto_0
    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v1

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/inject/ToolWindow;->accent()I

    move-result v2

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/inject/Ui;->stroke()I

    move-result v2

    :goto_1
    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_2

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p2

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result p2

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toast: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    return-void
.end method

.method private toggleKeypad()V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    iget-object v1, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private toggleSelect(J)V
    .locals 2

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_0
    invoke-direct {p0}, Lcom/inject/ToolWindow;->notifyData()V

    return-void
.end method

.method private typeOf(J)I
    .locals 5

    iget-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inject/ToolWindow$Froze;

    if-eqz v0, :cond_0

    iget p1, v0, Lcom/inject/ToolWindow$Froze;->type:I

    return p1

    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inject/ToolWindow$Fav;

    iget-wide v2, v1, Lcom/inject/ToolWindow$Fav;->addr:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_1

    iget p1, v1, Lcom/inject/ToolWindow$Fav;->type:I

    return p1

    :cond_1
    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/inject/ToolWindow;->type:I

    return p1
.end method

.method private unfreezeSelected()V
    .locals 3

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u5148\u52fe\u9009\u8981\u89e3\u51bb\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    iget-object v2, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/inject/ToolWindow;->stopFreeze()V

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u89e3\u51bb\u9009\u4e2d\uff0c\u5269\u4f59\u51bb\u7ed3 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method private updateChips()V
    .locals 6

    iget-object v0, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/inject/ToolWindow;->viewMode:I

    if-ne v4, v2, :cond_0

    const-string v4, "\u2714 \u6536\u85cf "

    goto :goto_0

    :cond_0
    const-string v4, "\u6536\u85cf "

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    iget v3, p0, Lcom/inject/ToolWindow;->viewMode:I

    if-ne v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-direct {p0, v0, v3}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    :cond_2
    iget-object v0, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_3

    const-string v4, "\u2714 \u51bb\u7ed3 "

    goto :goto_2

    :cond_3
    const-string v4, "\u51bb\u7ed3 "

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    iget v3, p0, Lcom/inject/ToolWindow;->viewMode:I

    if-ne v3, v5, :cond_4

    const/4 v1, 0x1

    :cond_4
    invoke-direct {p0, v0, v1}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    :cond_5
    return-void
.end method

.method private updateMemText()V
    .locals 14

    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    nop

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getProcessMemoryInfo([I)[Landroid/os/Debug$MemoryInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    array-length v3, v2

    if-lez v3, :cond_1

    aget-object v2, v2, v1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v4

    invoke-virtual {v3}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const/16 v6, 0x14

    shr-long/2addr v4, v6

    invoke-virtual {v3}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v7

    shr-long/2addr v7, v6

    nop

    if-eqz v0, :cond_2

    new-instance v3, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v3}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v0, v3}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v9, v3, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    shr-long/2addr v9, v6

    goto :goto_1

    :cond_2
    const-wide/16 v9, 0x0

    :goto_1
    const/4 v0, 0x2

    const/4 v3, 0x1

    const/4 v6, 0x3

    if-eqz v2, :cond_3

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "\u8fdb\u7a0b %d MB\uff5cJava %d/%d MB\uff5cnative %d MB\uff5c\u7cfb\u7edf\u53ef\u7528 %d MB"

    invoke-virtual {v2}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v13

    shr-int/lit8 v13, v13, 0xa

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget v2, v2, Landroid/os/Debug$MemoryInfo;->nativePss:I

    shr-int/lit8 v2, v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, 0x5

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v13, v8, v1

    aput-object v4, v8, v3

    aput-object v5, v8, v0

    aput-object v2, v8, v6

    const/4 v0, 0x4

    aput-object v7, v8, v0

    invoke-static {v11, v12, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "Java %d/%d MB\uff5c\u7cfb\u7edf\u53ef\u7528 %d MB"

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    aput-object v5, v6, v3

    aput-object v7, v6, v0

    invoke-static {v2, v11, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    iget-object v1, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5185\u5b58\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    return-void
.end method

.method private writeSelected()V
    .locals 9

    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u5148\u5728\u53f3\u8fb9\u52fe\u9009\u8981\u6539\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    iget v0, p0, Lcom/inject/ToolWindow;->type:I

    iget-object v1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    nop

    iget-object v2, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-direct {p0, v6, v7}, Lcom/inject/ToolWindow;->typeOf(J)I

    move-result v6

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {v6, v7, v8, v0, v1}, Lcom/inject/MemTool;->writeValue(IJD)Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5199\u5165 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-lez v4, :cond_3

    const/4 v3, 0x1

    :cond_3
    invoke-direct {p0, v0, v3}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void

    :catchall_0
    move-exception v0

    const-string v0, "\u6570\u503c\u683c\u5f0f\u4e0d\u5bf9"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method accent()I
    .locals 1

    iget-object v0, p0, Lcom/inject/ToolWindow;->cfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->color:I

    return v0
.end method

.method hide()V
    .locals 3

    iget-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/inject/ToolWindow;->stopMemLoop()V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->stopFreeze()V

    :try_start_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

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

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    return-void
.end method

.method isShown()Z
    .locals 1

    iget-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    iget-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/ToolWindow;->build()V

    :cond_2
    invoke-direct {p0}, Lcom/inject/ToolWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    iget-object v0, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->refreshAll()V

    invoke-direct {p0}, Lcom/inject/ToolWindow;->startMemLoop()V

    return-void
.end method
