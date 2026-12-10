.class final Lcom/inject/ToolWindow;
.super Ljava/lang/Object;
.source "ToolWindow.java"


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

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    .line 65
    sget v0, Lcom/inject/ToolState;->type:I

    iput v0, p0, Lcom/inject/ToolWindow;->type:I

    .line 66
    sget v0, Lcom/inject/ToolState;->op:I

    iput v0, p0, Lcom/inject/ToolWindow;->op:I

    .line 67
    sget-object v0, Lcom/inject/ToolState;->results:[J

    iput-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    .line 68
    sget-object v0, Lcom/inject/ToolState;->valueText:Ljava/lang/String;

    iput-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    .line 70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    .line 75
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->typeViews:Ljava/util/ArrayList;

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inject/ToolWindow;->opViews:Ljava/util/ArrayList;

    .line 92
    iput-object p1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    .line 93
    invoke-static {p1}, Lcom/inject/Config;->read(Landroid/content/Context;)Lcom/inject/Config;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolWindow;->cfg:Lcom/inject/Config;

    .line 94
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    .line 95
    return-void
.end method

.method static synthetic access$100(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/inject/ToolWindow;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/inject/ToolWindow;->op:I

    return p1
.end method

.method static synthetic access$1100(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->toggleKeypad()V

    return-void
.end method

.method static synthetic access$1200(Lcom/inject/ToolWindow;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->onKey(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/inject/ToolWindow;Z)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->startSearch(Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/inject/ToolWindow;)[J
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->results:[J

    return-object p0
.end method

.method static synthetic access$1402(Lcom/inject/ToolWindow;[J)[J
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/inject/ToolWindow;->results:[J

    return-object p1
.end method

.method static synthetic access$1500(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->runSelfTest()V

    return-void
.end method

.method static synthetic access$1600(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->notifyData()V

    return-void
.end method

.method static synthetic access$1700(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->writeSelected()V

    return-void
.end method

.method static synthetic access$1800(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->freezeSelected()V

    return-void
.end method

.method static synthetic access$1900(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->addFavSelected()V

    return-void
.end method

.method static synthetic access$200(Lcom/inject/ToolWindow;I)J
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->addrAt(I)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$2000(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->removeFavSelected()V

    return-void
.end method

.method static synthetic access$2100(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->unfreezeSelected()V

    return-void
.end method

.method static synthetic access$2200(Lcom/inject/ToolWindow;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/inject/ToolWindow;->shown:Z

    return p0
.end method

.method static synthetic access$2302(Lcom/inject/ToolWindow;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$2400(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->updateMemText()V

    return-void
.end method

.method static synthetic access$2500(Lcom/inject/ToolWindow;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/inject/ToolWindow;)Ljava/util/Map;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/inject/ToolWindow;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    return p0
.end method

.method static synthetic access$2708(Lcom/inject/ToolWindow;)I
    .locals 2

    .line 49
    iget v0, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    return v0
.end method

.method static synthetic access$2800(Lcom/inject/ToolWindow;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/inject/ToolWindow;->freezeFails:I

    return p0
.end method

.method static synthetic access$2808(Lcom/inject/ToolWindow;)I
    .locals 2

    .line 49
    iget v0, p0, Lcom/inject/ToolWindow;->freezeFails:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/inject/ToolWindow;->freezeFails:I

    return v0
.end method

.method static synthetic access$2900(Lcom/inject/ToolWindow;Ljava/lang/String;Z)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/inject/ToolWindow;J)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/inject/ToolWindow;->toggleSelect(J)V

    return-void
.end method

.method static synthetic access$3002(Lcom/inject/ToolWindow;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/inject/ToolWindow;->scanning:Z

    return p1
.end method

.method static synthetic access$3102(Lcom/inject/ToolWindow;[J)[J
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/inject/ToolWindow;->selfHold:[J

    return-object p1
.end method

.method static synthetic access$3200(Lcom/inject/ToolWindow;)Landroid/widget/TextView;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/inject/ToolWindow;)Landroid/content/Context;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/inject/ToolWindow;I)I
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$3500(Lcom/inject/ToolWindow;IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(Lcom/inject/ToolWindow;)Ljava/util/ArrayList;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$400(Lcom/inject/ToolWindow;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/inject/ToolWindow;->viewMode:I

    return p0
.end method

.method static synthetic access$402(Lcom/inject/ToolWindow;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/inject/ToolWindow;->viewMode:I

    return p1
.end method

.method static synthetic access$500(Lcom/inject/ToolWindow;)Ljava/util/Set;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$600(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    return-void
.end method

.method static synthetic access$700(Lcom/inject/ToolWindow;II)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/inject/ToolWindow;->moveBy(II)V

    return-void
.end method

.method static synthetic access$802(Lcom/inject/ToolWindow;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/inject/ToolWindow;->type:I

    return p1
.end method

.method static synthetic access$900(Lcom/inject/ToolWindow;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/inject/ToolWindow;->refreshAll()V

    return-void
.end method

.method private actionRow1()Landroid/view/View;
    .locals 6

    .line 434
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 435
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 436
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 437
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 439
    const-string v3, "\u641c\u7d22"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 440
    invoke-virtual {p0}, Lcom/inject/ToolWindow;->accent()I

    move-result v4

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v4, v5, v1, v1}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 441
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 442
    new-instance v4, Lcom/inject/ToolWindow$11;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$11;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 450
    const-string v3, "\u518d\u6b21\u641c\u7d22"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 451
    new-instance v4, Lcom/inject/ToolWindow$12;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$12;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 457
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 459
    const-string v3, "\u6e05\u7a7a"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 460
    new-instance v4, Lcom/inject/ToolWindow$13;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$13;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 469
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 471
    const-string v3, "\u81ea\u68c0"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 472
    new-instance v4, Lcom/inject/ToolWindow$14;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$14;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 480
    const-string v3, "\u56fe\u7247"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 481
    new-instance v3, Lcom/inject/ToolWindow$15;

    invoke-direct {v3, p0}, Lcom/inject/ToolWindow$15;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 487
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 488
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 489
    return-object v0
.end method

.method private actionRow2()Landroid/view/View;
    .locals 5

    .line 493
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 494
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 495
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 496
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 498
    const-string v3, "\u5168\u9009"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 499
    new-instance v4, Lcom/inject/ToolWindow$16;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$16;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 510
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 512
    const-string v3, "\u5168\u4e0d\u9009"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 513
    new-instance v4, Lcom/inject/ToolWindow$17;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$17;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 520
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 522
    const-string v3, "\u5199\u5165\u9009\u4e2d"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 523
    new-instance v4, Lcom/inject/ToolWindow$18;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$18;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 529
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    const-string v3, "\u51bb\u7ed3\u9009\u4e2d"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 532
    new-instance v4, Lcom/inject/ToolWindow$19;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$19;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 538
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    const-string v3, "\u6536\u85cf\u9009\u4e2d"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 541
    new-instance v4, Lcom/inject/ToolWindow$20;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$20;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 547
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 549
    const-string v3, "\u53d6\u6d88\u6536\u85cf"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 550
    new-instance v4, Lcom/inject/ToolWindow$21;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$21;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 556
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 558
    const-string v3, "\u89e3\u51bb"

    invoke-direct {p0, v3, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 559
    new-instance v3, Lcom/inject/ToolWindow$22;

    invoke-direct {v3, p0}, Lcom/inject/ToolWindow$22;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 565
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 567
    return-object v0
.end method

.method private addFavSelected()V
    .locals 11

    .line 713
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 714
    const-string v0, "\u5148\u52fe\u9009\u8981\u6536\u85cf\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 715
    return-void

    .line 717
    :cond_0
    nop

    .line 718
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

    .line 719
    if-nez v3, :cond_1

    goto :goto_0

    .line 720
    :cond_1
    nop

    .line 721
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

    .line 722
    iget-wide v6, v6, Lcom/inject/ToolWindow$Fav;->addr:J

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v10, v6, v8

    if-nez v10, :cond_2

    .line 723
    nop

    .line 724
    goto :goto_2

    .line 726
    :cond_2
    goto :goto_1

    .line 721
    :cond_3
    const/4 v4, 0x0

    .line 727
    :goto_2
    if-nez v4, :cond_4

    .line 728
    iget-object v4, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    new-instance v5, Lcom/inject/ToolWindow$Fav;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget v3, p0, Lcom/inject/ToolWindow;->type:I

    invoke-direct {v5, v6, v7, v3}, Lcom/inject/ToolWindow$Fav;-><init>(JI)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 729
    add-int/lit8 v2, v2, 0x1

    .line 731
    :cond_4
    goto :goto_0

    .line 732
    :cond_5
    invoke-direct {p0}, Lcom/inject/ToolWindow;->saveFavs()V

    .line 733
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

    .line 734
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    .line 735
    return-void
.end method

.method private addrAt(I)J
    .locals 4

    .line 659
    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inject/ToolWindow$Fav;

    iget-wide v0, p1, Lcom/inject/ToolWindow$Fav;->addr:J

    return-wide v0

    .line 660
    :cond_0
    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 661
    nop

    .line 662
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

    .line 663
    add-int/lit8 v3, v1, 0x1

    if-ne v1, p1, :cond_1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 664
    :cond_1
    move v1, v3

    goto :goto_0

    .line 665
    :cond_2
    const-wide/16 v0, 0x0

    return-wide v0

    .line 667
    :cond_3
    iget-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method private build()V
    .locals 8

    .line 163
    new-instance v0, Lcom/inject/Layout2;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->landscape(Landroid/content/Context;)Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/inject/Layout2;-><init>(Landroid/content/Context;Z)V

    .line 164
    iget-object v1, v0, Lcom/inject/Layout2;->root:Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    .line 165
    iget-object v1, v0, Lcom/inject/Layout2;->controls:Landroid/widget/LinearLayout;

    .line 166
    iget-object v0, v0, Lcom/inject/Layout2;->listParent:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/inject/ToolWindow;->listParent:Landroid/widget/LinearLayout;

    .line 167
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

    .line 168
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

    .line 170
    invoke-direct {p0}, Lcom/inject/ToolWindow;->head()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    invoke-direct {p0}, Lcom/inject/ToolWindow;->chipRow()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    invoke-direct {p0}, Lcom/inject/ToolWindow;->opRow()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    invoke-direct {p0}, Lcom/inject/ToolWindow;->inputRow()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    invoke-direct {p0}, Lcom/inject/ToolWindow;->makeKeypad()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    .line 175
    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 176
    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    invoke-direct {p0}, Lcom/inject/ToolWindow;->actionRow1()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    invoke-direct {p0}, Lcom/inject/ToolWindow;->actionRow2()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    .line 181
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    const-string v2, "\u5185\u5b58\u8bfb\u53d6\u4e2d\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->accentText()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 183
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 184
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 185
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 186
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    .line 189
    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    const-string v4, "\u5c31\u7eea"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 192
    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v7, v3, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 193
    iget-object v0, p0, Lcom/inject/ToolWindow;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    .line 196
    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 197
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Bg;->available(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    invoke-static {}, Lcom/inject/Ui;->panel()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 198
    :cond_0
    new-instance v0, Lcom/inject/ToolWindow$RowAdapter;

    invoke-direct {v0, p0, v1}, Lcom/inject/ToolWindow$RowAdapter;-><init>(Lcom/inject/ToolWindow;Lcom/inject/ToolWindow$1;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    .line 199
    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 200
    iget-object v0, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    new-instance v1, Lcom/inject/ToolWindow$1;

    invoke-direct {v1, p0}, Lcom/inject/ToolWindow$1;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 208
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 210
    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 211
    iget-object v1, p0, Lcom/inject/ToolWindow;->listParent:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/ToolWindow;->listView:Landroid/widget/ListView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    invoke-direct {p0}, Lcom/inject/ToolWindow;->loadFavs()V

    .line 214
    return-void
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 5

    .line 1073
    new-instance v0, Lcom/inject/FitTextView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 1074
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1075
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 1076
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setGravity(I)V

    .line 1077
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

    .line 1078
    invoke-direct {p0, v0, p2}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    .line 1079
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1081
    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1082
    invoke-virtual {v0, p1}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1083
    return-object v0
.end method

.method private chipRow()Landroid/view/View;
    .locals 6

    .line 301
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 302
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 303
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 304
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 305
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_0

    .line 306
    nop

    .line 307
    invoke-static {v3}, Lcom/inject/MemTool;->typeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 308
    new-instance v5, Lcom/inject/ToolWindow$6;

    invoke-direct {v5, p0, v3}, Lcom/inject/ToolWindow$6;-><init>(Lcom/inject/ToolWindow;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 317
    iget-object v5, p0, Lcom/inject/ToolWindow;->typeViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 318
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 320
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 321
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 1095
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

    .line 755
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

    .line 834
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 835
    const-string v0, "\u5148\u5728\u53f3\u8fb9\u52fe\u9009\u8981\u51bb\u7ed3\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 836
    return-void

    .line 838
    :cond_0
    nop

    .line 839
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

    .line 840
    if-nez v3, :cond_1

    goto :goto_0

    .line 841
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-direct {p0, v4, v5}, Lcom/inject/ToolWindow;->typeOf(J)I

    move-result v4

    .line 842
    invoke-static {v4}, Lcom/inject/MemTool;->sizeOf(I)I

    move-result v5

    .line 843
    new-array v6, v5, [B

    .line 844
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-static {v7, v8, v6, v1, v5}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v7

    if-ne v7, v5, :cond_2

    .line 845
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 846
    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 845
    invoke-static {v5, v1, v4}, Lcom/inject/MemTool;->decode(Ljava/nio/ByteBuffer;II)D

    move-result-wide v5

    .line 847
    iget-object v7, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    new-instance v8, Lcom/inject/ToolWindow$Froze;

    invoke-direct {v8, v4, v5, v6}, Lcom/inject/ToolWindow$Froze;-><init>(ID)V

    invoke-interface {v7, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    add-int/lit8 v2, v2, 0x1

    .line 850
    :cond_2
    goto :goto_0

    .line 851
    :cond_3
    iput v1, p0, Lcom/inject/ToolWindow;->freezeWrites:I

    .line 852
    iput v1, p0, Lcom/inject/ToolWindow;->freezeFails:I

    .line 853
    invoke-direct {p0}, Lcom/inject/ToolWindow;->startFreezeLoop()V

    .line 854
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

    .line 855
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    .line 856
    return-void
.end method

.method private head()Landroid/view/View;
    .locals 7

    .line 217
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 221
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 222
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 223
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 225
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 226
    const-string v5, "\u25cf "

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    iget-object v5, p0, Lcom/inject/ToolWindow;->cfg:Lcom/inject/Config;

    iget v5, v5, Lcom/inject/Config;->color:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    const/4 v5, 0x2

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 229
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    new-instance v4, Lcom/inject/FitTextView;

    iget-object v5, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 232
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

    .line 233
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setTextColor(I)V

    .line 234
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setPreferSp(F)V

    .line 235
    const/high16 v5, 0x41100000    # 9.0f

    invoke-virtual {v4, v5}, Lcom/inject/FitTextView;->setMinSp(F)V

    .line 236
    invoke-virtual {v4, v1}, Lcom/inject/FitTextView;->setSingleLine(Z)V

    .line 237
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v1}, Lcom/inject/FitTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 238
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    const-string v1, "\u00d7"

    invoke-direct {p0, v1, v3}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 241
    new-instance v4, Lcom/inject/ToolWindow$2;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$2;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    new-instance v1, Lcom/inject/WrapRow;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v5

    invoke-direct {v1, v4, v5}, Lcom/inject/WrapRow;-><init>(Landroid/content/Context;I)V

    .line 251
    const-string v4, "\u6536\u85cf 0"

    invoke-direct {p0, v4, v3}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    .line 252
    iget-object v4, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    new-instance v5, Lcom/inject/ToolWindow$3;

    invoke-direct {v5, p0}, Lcom/inject/ToolWindow$3;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    iget-object v4, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    .line 262
    const-string v4, "\u51bb\u7ed3 0"

    invoke-direct {p0, v4, v3}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    .line 263
    iget-object v3, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    new-instance v4, Lcom/inject/ToolWindow$4;

    invoke-direct {v4, p0}, Lcom/inject/ToolWindow$4;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    iget-object v3, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    .line 272
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    nop

    .line 276
    new-instance v1, Lcom/inject/ToolWindow$5;

    invoke-direct {v1, p0}, Lcom/inject/ToolWindow$5;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 297
    return-object v0
.end method

.method private inputRow()Landroid/view/View;
    .locals 8

    .line 348
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 349
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 350
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 351
    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    const/4 v3, 0x2

    invoke-direct {p0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 353
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    .line 354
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

    .line 355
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

    .line 356
    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 357
    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 358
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

    .line 359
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

    .line 360
    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    new-instance v3, Lcom/inject/ToolWindow$8;

    invoke-direct {v3, p0}, Lcom/inject/ToolWindow$8;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    iget-object v2, p0, Lcom/inject/ToolWindow;->valueView:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    const-string v2, "\u952e\u76d8"

    invoke-direct {p0, v2, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 369
    new-instance v2, Lcom/inject/ToolWindow$9;

    invoke-direct {v2, p0}, Lcom/inject/ToolWindow$9;-><init>(Lcom/inject/ToolWindow;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 375
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 376
    return-object v0
.end method

.method private keypadKey(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 410
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 411
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 413
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 414
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 415
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p1

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v2}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 416
    return-object v0
.end method

.method private loadFavs()V
    .locals 8

    .line 760
    :try_start_0
    invoke-direct {p0}, Lcom/inject/ToolWindow;->favFile()Ljava/io/File;

    move-result-object v0

    .line 761
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 762
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 763
    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 765
    const/16 v0, 0x1000

    :try_start_1
    new-array v0, v0, [C

    .line 767
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/FileReader;->read([C)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_1

    invoke-virtual {v1, v0, v4, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 769
    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    .line 770
    nop

    .line 771
    new-instance v0, Lorg/json/JSONArray;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 772
    iget-object v1, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 773
    nop

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v4, v1, :cond_2

    .line 774
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 775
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

    .line 773
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 779
    :cond_2
    goto :goto_2

    .line 769
    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    .line 770
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 777
    :catchall_1
    move-exception v0

    .line 778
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

    .line 780
    :goto_2
    return-void
.end method

.method private makeKeypad()Landroid/view/View;
    .locals 20

    .line 385
    move-object/from16 v0, p0

    new-instance v1, Lcom/inject/WrapRow;

    iget-object v2, v0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    const/4 v3, 0x4

    invoke-direct {v0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v4

    invoke-direct {v1, v2, v4}, Lcom/inject/WrapRow;-><init>(Landroid/content/Context;I)V

    .line 386
    invoke-direct {v0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v2

    invoke-direct {v0, v3}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Lcom/inject/WrapRow;->setPadding(IIII)V

    .line 387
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

    .line 388
    const/4 v3, 0x0

    :goto_0
    const/16 v5, 0xf

    if-ge v3, v5, :cond_0

    aget-object v5, v2, v3

    .line 389
    new-instance v6, Lcom/inject/FitTextView;

    iget-object v7, v0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Lcom/inject/FitTextView;-><init>(Landroid/content/Context;)V

    .line 390
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setPreferSp(F)V

    .line 391
    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setMinSp(F)V

    .line 392
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setSingleLine(Z)V

    .line 393
    invoke-virtual {v6, v5}, Lcom/inject/FitTextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setTextColor(I)V

    .line 395
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setGravity(I)V

    .line 396
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result v7

    const/16 v8, 0x8

    invoke-direct {v0, v8}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v8

    invoke-direct {v0, v7, v8, v4, v4}, Lcom/inject/ToolWindow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 397
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x34

    invoke-direct {v0, v8}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v8

    const/16 v9, 0x22

    invoke-direct {v0, v9}, Lcom/inject/ToolWindow;->dp(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    new-instance v7, Lcom/inject/ToolWindow$10;

    invoke-direct {v7, v0, v5}, Lcom/inject/ToolWindow$10;-><init>(Lcom/inject/ToolWindow;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Lcom/inject/FitTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 404
    invoke-virtual {v1, v6}, Lcom/inject/WrapRow;->addView(Landroid/view/View;)V

    .line 388
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 406
    :cond_0
    return-object v1
.end method

.method private moveBy(II)V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr v1, p1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 152
    iget-object p1, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 154
    :try_start_0
    iget-object p1, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    goto :goto_0

    .line 155
    :catchall_0
    move-exception p1

    .line 156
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

    .line 158
    :goto_0
    return-void
.end method

.method private newParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    .line 134
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 135
    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    .line 136
    :cond_0
    const/16 v0, 0x7d2

    const/16 v4, 0x7d2

    .line 137
    :goto_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    .line 138
    invoke-static {v0}, Lcom/inject/Ui;->panelWidth(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    .line 139
    invoke-static {v0}, Lcom/inject/Ui;->panelHeight(Landroid/content/Context;)I

    move-result v3

    const/16 v5, 0x28

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 144
    const v0, 0x800033

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 145
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelX(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 146
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/Ui;->panelY(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 147
    return-object v1
.end method

.method private notifyData()V
    .locals 1

    .line 804
    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    invoke-virtual {v0}, Lcom/inject/ToolWindow$RowAdapter;->notifyDataSetChanged()V

    .line 805
    :cond_0
    return-void
.end method

.method private onKey(Ljava/lang/String;)V
    .locals 2

    .line 420
    const-string v0, "DEL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 421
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

    .line 422
    :cond_0
    const-string v0, "C"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 423
    const-string p1, ""

    iput-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    goto :goto_0

    .line 425
    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_2

    return-void

    .line 426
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

    .line 428
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    sput-object p1, Lcom/inject/ToolState;->valueText:Ljava/lang/String;

    .line 429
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

    .line 430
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

    .line 431
    return-void
.end method

.method private opRow()Landroid/view/View;
    .locals 6

    .line 325
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 326
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 327
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 328
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 329
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    .line 330
    nop

    .line 331
    invoke-static {v3}, Lcom/inject/MemTool;->opName(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v1}, Lcom/inject/ToolWindow;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 332
    new-instance v5, Lcom/inject/ToolWindow$7;

    invoke-direct {v5, p0, v3}, Lcom/inject/ToolWindow$7;-><init>(Lcom/inject/ToolWindow;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    iget-object v5, p0, Lcom/inject/ToolWindow;->opViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 341
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 343
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 344
    return-object v0
.end method

.method private rebuildRows()V
    .locals 15

    .line 636
    iget-object v0, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 637
    iget v0, p0, Lcom/inject/ToolWindow;->viewMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    .line 638
    nop

    .line 639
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

    .line 640
    add-int/lit8 v6, v4, 0x1

    const/16 v7, 0x190

    if-lt v4, v7, :cond_0

    goto :goto_1

    .line 641
    :cond_0
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 642
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inject/ToolWindow$Froze;

    .line 643
    iget-object v5, p0, Lcom/inject/ToolWindow;->rows:Ljava/util/ArrayList;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget v11, v4, Lcom/inject/ToolWindow$Froze;->type:I

    .line 644
    invoke-static {v11}, Lcom/inject/MemTool;->typeName(I)Ljava/lang/String;

    move-result-object v11

    iget v12, v4, Lcom/inject/ToolWindow$Froze;->type:I

    iget-wide v13, v4, Lcom/inject/ToolWindow$Froze;->val:D

    invoke-static {v12, v13, v14}, Lcom/inject/MemTool;->formatValue(ID)Ljava/lang/String;

    move-result-object v12

    iget v4, v4, Lcom/inject/ToolWindow$Froze;->type:I

    .line 645
    invoke-static {v4, v7, v8}, Lcom/inject/MemTool;->readAsString(IJ)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v10, v7, v1

    aput-object v11, v7, v2

    aput-object v12, v7, v3

    const/4 v8, 0x3

    aput-object v4, v7, v8

    .line 643
    const-string v4, "0x%08X  %s \u9501=%s \u73b0=%s"

    invoke-static {v9, v4, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 646
    move v4, v6

    goto :goto_0

    .line 647
    :cond_1
    :goto_1
    goto :goto_4

    .line 648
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

    .line 649
    :goto_2
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v0, :cond_4

    .line 650
    invoke-direct {p0, v4}, Lcom/inject/ToolWindow;->addrAt(I)J

    move-result-wide v5

    .line 651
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

    .line 649
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 654
    :cond_4
    :goto_4
    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/inject/ToolWindow;->adapter:Lcom/inject/ToolWindow$RowAdapter;

    invoke-virtual {v0}, Lcom/inject/ToolWindow$RowAdapter;->notifyDataSetChanged()V

    .line 655
    :cond_5
    invoke-direct {p0}, Lcom/inject/ToolWindow;->updateChips()V

    .line 656
    return-void
.end method

.method private refreshAll()V
    .locals 5

    .line 629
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

    .line 630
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

    .line 631
    :cond_3
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    .line 632
    return-void
.end method

.method private removeFavSelected()V
    .locals 6

    .line 738
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 739
    const-string v0, "\u5148\u52fe\u9009\u8981\u53d6\u6d88\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 740
    return-void

    .line 742
    :cond_0
    nop

    .line 743
    iget-object v0, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_0
    if-ltz v0, :cond_2

    .line 744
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

    .line 745
    iget-object v3, p0, Lcom/inject/ToolWindow;->favs:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 746
    add-int/lit8 v2, v2, 0x1

    .line 743
    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 749
    :cond_2
    invoke-direct {p0}, Lcom/inject/ToolWindow;->saveFavs()V

    .line 750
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

    .line 751
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    .line 752
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1087
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1088
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1089
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1090
    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1091
    :cond_0
    return-object v0
.end method

.method private runSelfTest()V
    .locals 2

    .line 1006
    iget-boolean v0, p0, Lcom/inject/ToolWindow;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    .line 1007
    :cond_0
    invoke-static {}, Lcom/inject/Mem;->available()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1008
    const-string v0, "\u6ca1\u6709 native \u5e93"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 1009
    return-void

    .line 1011
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ToolWindow;->scanning:Z

    .line 1012
    const-string v1, "\u81ea\u68c0\u4e2d\u2026"

    invoke-direct {p0, v1, v0}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    .line 1013
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/inject/ToolWindow$26;

    invoke-direct {v1, p0}, Lcom/inject/ToolWindow$26;-><init>(Lcom/inject/ToolWindow;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1042
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1043
    return-void
.end method

.method private saveFavs()V
    .locals 7

    .line 784
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 785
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

    .line 786
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 787
    const-string v4, "a"

    iget-wide v5, v2, Lcom/inject/ToolWindow$Fav;->addr:J

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 788
    const-string v4, "t"

    iget v2, v2, Lcom/inject/ToolWindow$Fav;->type:I

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 789
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 790
    goto :goto_0

    .line 791
    :cond_0
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {p0}, Lcom/inject/ToolWindow;->favFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 793
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 795
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    .line 796
    nop

    .line 799
    goto :goto_1

    .line 795
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    .line 796
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 797
    :catchall_1
    move-exception v0

    .line 798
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

    .line 800
    :goto_1
    return-void
.end method

.method private setStatus(Ljava/lang/String;Z)V
    .locals 1

    .line 1048
    iget-object p2, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/inject/ToolWindow$27;

    invoke-direct {v0, p0, p1}, Lcom/inject/ToolWindow$27;-><init>(Lcom/inject/ToolWindow;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1058
    return-void
.end method

.method private startFreezeLoop()V
    .locals 2

    .line 870
    iget-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    return-void

    .line 871
    :cond_0
    new-instance v0, Lcom/inject/ToolWindow$24;

    invoke-direct {v0, p0}, Lcom/inject/ToolWindow$24;-><init>(Lcom/inject/ToolWindow;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    .line 892
    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 893
    return-void
.end method

.method private startMemLoop()V
    .locals 2

    .line 573
    iget-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    return-void

    .line 574
    :cond_0
    new-instance v0, Lcom/inject/ToolWindow$23;

    invoke-direct {v0, p0}, Lcom/inject/ToolWindow$23;-><init>(Lcom/inject/ToolWindow;)V

    iput-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    .line 585
    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 586
    return-void
.end method

.method private startSearch(Z)V
    .locals 15

    .line 905
    iget-boolean v0, p0, Lcom/inject/ToolWindow;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    .line 906
    :cond_0
    invoke-static {}, Lcom/inject/Mem;->available()Z

    move-result v0

    if-nez v0, :cond_1

    .line 907
    const-string v0, "\u5f53\u524d\u8bbe\u5907\u4e0d\u652f\u6301\u5185\u5b58\u641c\u7d22"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 908
    return-void

    .line 912
    :cond_1
    iget v0, p0, Lcom/inject/ToolWindow;->op:I

    invoke-static {v0}, Lcom/inject/MemTool;->needValue(I)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    .line 914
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

    .line 915
    iget v5, p0, Lcom/inject/ToolWindow;->op:I

    if-ne v5, v4, :cond_4

    .line 916
    const/16 v5, 0x7e

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 917
    if-lez v5, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    if-ge v5, v6, :cond_3

    .line 918
    iget v6, p0, Lcom/inject/ToolWindow;->type:I

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v6

    .line 919
    iget v8, p0, Lcom/inject/ToolWindow;->type:I

    add-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v4

    .line 920
    goto :goto_1

    .line 917
    :cond_3
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v2, "range"

    invoke-direct {v0, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 921
    :cond_4
    iget v5, p0, Lcom/inject/ToolWindow;->type:I

    invoke-static {v5, v0}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 922
    move-wide v4, v6

    .line 927
    :goto_1
    move-wide v13, v6

    move-wide v7, v4

    move-wide v5, v13

    goto :goto_3

    .line 924
    :catchall_0
    move-exception v0

    .line 925
    iget v0, p0, Lcom/inject/ToolWindow;->op:I

    if-ne v0, v4, :cond_5

    const-string v0, "\u533a\u95f4\u8bf7\u7528 \u5c0f~\u5927 \u7684\u5f62\u5f0f"

    goto :goto_2

    :cond_5
    const-string v0, "\u6570\u503c\u683c\u5f0f\u4e0d\u5bf9"

    :goto_2
    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 926
    return-void

    .line 929
    :cond_6
    nop

    .line 930
    const-wide/16 v4, 0x0

    move-wide v7, v4

    move-wide v5, v7

    .line 932
    :goto_3
    if-nez p1, :cond_7

    iget v0, p0, Lcom/inject/ToolWindow;->op:I

    invoke-static {v0}, Lcom/inject/MemTool;->isCompare(I)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_4

    :cond_7
    const/4 v2, 0x1

    .line 933
    :goto_4
    if-eqz v2, :cond_8

    iget-object v0, p0, Lcom/inject/ToolWindow;->results:[J

    array-length v0, v0

    if-nez v0, :cond_8

    .line 934
    const-string v0, "\u8fd8\u6ca1\u6709\u7ed3\u679c\uff0c\u5148\u505a\u4e00\u6b21\u7cbe\u786e\u641c\u7d22"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 935
    return-void

    .line 937
    :cond_8
    iput-boolean v3, p0, Lcom/inject/ToolWindow;->scanning:Z

    .line 938
    if-eqz v2, :cond_9

    const-string v0, "\u7b5b\u9009\u4e2d\u2026"

    goto :goto_5

    :cond_9
    const-string v0, "\u641c\u7d22\u4e2d\u2026"

    :goto_5
    invoke-direct {p0, v0, v3}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    .line 939
    iget v4, p0, Lcom/inject/ToolWindow;->type:I

    .line 940
    iget v9, p0, Lcom/inject/ToolWindow;->op:I

    .line 941
    iget-object v3, p0, Lcom/inject/ToolWindow;->results:[J

    .line 942
    sget-object v10, Lcom/inject/ToolState;->vals:[D

    .line 943
    array-length v11, v3

    .line 944
    new-instance v12, Ljava/lang/Thread;

    new-instance v0, Lcom/inject/ToolWindow$25;

    move-object v1, p0

    invoke-direct/range {v0 .. v11}, Lcom/inject/ToolWindow$25;-><init>(Lcom/inject/ToolWindow;Z[JIDDI[DI)V

    invoke-direct {v12, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1002
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    .line 1003
    return-void
.end method

.method private stopFreeze()V
    .locals 2

    .line 896
    iget-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 897
    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 898
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/inject/ToolWindow;->freezeTask:Ljava/lang/Runnable;

    .line 900
    :cond_0
    return-void
.end method

.method private stopMemLoop()V
    .locals 2

    .line 589
    iget-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 590
    iget-object v0, p0, Lcom/inject/ToolWindow;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 591
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/inject/ToolWindow;->memTask:Ljava/lang/Runnable;

    .line 593
    :cond_0
    return-void
.end method

.method private styleChip(Landroid/widget/TextView;Z)V
    .locals 4

    .line 1068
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

    .line 1069
    if-eqz p2, :cond_2

    invoke-static {}, Lcom/inject/Ui;->text()I

    move-result p2

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/inject/Ui;->dim()I

    move-result p2

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1070
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1061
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

    .line 1062
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/inject/ToolWindow;->setStatus(Ljava/lang/String;Z)V

    .line 1063
    return-void
.end method

.method private toggleKeypad()V
    .locals 2

    .line 380
    iget-object v0, p0, Lcom/inject/ToolWindow;->keypad:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 381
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

    .line 382
    return-void
.end method

.method private toggleSelect(J)V
    .locals 2

    .line 808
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

    .line 809
    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 810
    :goto_0
    invoke-direct {p0}, Lcom/inject/ToolWindow;->notifyData()V

    .line 811
    return-void
.end method

.method private typeOf(J)I
    .locals 5

    .line 671
    iget-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inject/ToolWindow$Froze;

    .line 672
    if-eqz v0, :cond_0

    iget p1, v0, Lcom/inject/ToolWindow$Froze;->type:I

    return p1

    .line 673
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

    .line 674
    iget-wide v2, v1, Lcom/inject/ToolWindow$Fav;->addr:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_1

    iget p1, v1, Lcom/inject/ToolWindow$Fav;->type:I

    return p1

    .line 675
    :cond_1
    goto :goto_0

    .line 676
    :cond_2
    iget p1, p0, Lcom/inject/ToolWindow;->type:I

    return p1
.end method

.method private unfreezeSelected()V
    .locals 3

    .line 859
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 860
    const-string v0, "\u5148\u52fe\u9009\u8981\u89e3\u51bb\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 861
    return-void

    .line 863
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

    .line 864
    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow;->frozen:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/inject/ToolWindow;->stopFreeze()V

    .line 865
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

    .line 866
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    .line 867
    return-void
.end method

.method private updateChips()V
    .locals 6

    .line 690
    iget-object v0, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 691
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

    .line 692
    iget-object v0, p0, Lcom/inject/ToolWindow;->favChip:Landroid/widget/TextView;

    iget v3, p0, Lcom/inject/ToolWindow;->viewMode:I

    if-ne v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-direct {p0, v0, v3}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    .line 694
    :cond_2
    iget-object v0, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 695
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

    .line 696
    iget-object v0, p0, Lcom/inject/ToolWindow;->frozenChip:Landroid/widget/TextView;

    iget v3, p0, Lcom/inject/ToolWindow;->viewMode:I

    if-ne v3, v5, :cond_4

    const/4 v1, 0x1

    :cond_4
    invoke-direct {p0, v0, v1}, Lcom/inject/ToolWindow;->styleChip(Landroid/widget/TextView;Z)V

    .line 698
    :cond_5
    return-void
.end method

.method private updateMemText()V
    .locals 14

    .line 596
    iget-object v0, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 598
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 599
    nop

    .line 600
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 601
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getProcessMemoryInfo([I)[Landroid/os/Debug$MemoryInfo;

    move-result-object v2

    .line 602
    if-eqz v2, :cond_1

    array-length v3, v2

    if-lez v3, :cond_1

    aget-object v2, v2, v1

    goto :goto_0

    .line 604
    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    .line 605
    invoke-virtual {v3}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v4

    invoke-virtual {v3}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const/16 v6, 0x14

    shr-long/2addr v4, v6

    .line 606
    invoke-virtual {v3}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v7

    shr-long/2addr v7, v6

    .line 607
    nop

    .line 608
    if-eqz v0, :cond_2

    .line 609
    new-instance v3, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v3}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 610
    invoke-virtual {v0, v3}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 611
    iget-wide v9, v3, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    shr-long/2addr v9, v6

    goto :goto_1

    .line 608
    :cond_2
    const-wide/16 v9, 0x0

    .line 614
    :goto_1
    const/4 v0, 0x2

    const/4 v3, 0x1

    const/4 v6, 0x3

    if-eqz v2, :cond_3

    .line 615
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "\u8fdb\u7a0b %d MB\uff5cJava %d/%d MB\uff5cnative %d MB\uff5c\u7cfb\u7edf\u53ef\u7528 %d MB"

    .line 617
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

    .line 615
    invoke-static {v11, v12, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 619
    :cond_3
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "Java %d/%d MB\uff5c\u7cfb\u7edf\u53ef\u7528 %d MB"

    .line 620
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

    .line 619
    invoke-static {v2, v11, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 622
    :goto_2
    iget-object v1, p0, Lcom/inject/ToolWindow;->memView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 625
    goto :goto_3

    .line 623
    :catchall_0
    move-exception v0

    .line 624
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

    .line 626
    :goto_3
    return-void
.end method

.method private writeSelected()V
    .locals 9

    .line 814
    iget-object v0, p0, Lcom/inject/ToolWindow;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 815
    const-string v0, "\u5148\u5728\u53f3\u8fb9\u52fe\u9009\u8981\u6539\u7684\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 816
    return-void

    .line 820
    :cond_0
    :try_start_0
    iget v0, p0, Lcom/inject/ToolWindow;->type:I

    iget-object v1, p0, Lcom/inject/ToolWindow;->inputText:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/inject/MemTool;->parseValue(ILjava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 824
    nop

    .line 825
    nop

    .line 826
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

    .line 827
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

    .line 828
    :cond_1
    goto :goto_0

    .line 829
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

    .line 830
    invoke-direct {p0}, Lcom/inject/ToolWindow;->rebuildRows()V

    .line 831
    return-void

    .line 821
    :catchall_0
    move-exception v0

    .line 822
    const-string v0, "\u6570\u503c\u683c\u5f0f\u4e0d\u5bf9"

    invoke-direct {p0, v0}, Lcom/inject/ToolWindow;->toast(Ljava/lang/String;)V

    .line 823
    return-void
.end method


# virtual methods
.method accent()I
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/inject/ToolWindow;->cfg:Lcom/inject/Config;

    iget v0, v0, Lcom/inject/Config;->color:I

    return v0
.end method

.method hide()V
    .locals 3

    .line 120
    iget-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 121
    :cond_0
    invoke-direct {p0}, Lcom/inject/ToolWindow;->stopMemLoop()V

    .line 122
    invoke-direct {p0}, Lcom/inject/ToolWindow;->stopFreeze()V

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    goto :goto_0

    .line 125
    :catchall_0
    move-exception v0

    .line 126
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

    .line 128
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    .line 129
    return-void
.end method

.method isShown()Z
    .locals 1

    .line 98
    iget-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    return v0
.end method

.method show()V
    .locals 3

    .line 108
    iget-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    if-eqz v0, :cond_0

    return-void

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/inject/ToolWindow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 110
    :cond_1
    iget-object v0, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/inject/ToolWindow;->build()V

    .line 111
    :cond_2
    invoke-direct {p0}, Lcom/inject/ToolWindow;->newParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 112
    iget-object v0, p0, Lcom/inject/ToolWindow;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/inject/ToolWindow;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/ToolWindow;->shown:Z

    .line 114
    iget-object v0, p0, Lcom/inject/ToolWindow;->root:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/inject/Anim;->in(Landroid/view/View;)V

    .line 115
    invoke-direct {p0}, Lcom/inject/ToolWindow;->refreshAll()V

    .line 116
    invoke-direct {p0}, Lcom/inject/ToolWindow;->startMemLoop()V

    .line 117
    return-void
.end method
