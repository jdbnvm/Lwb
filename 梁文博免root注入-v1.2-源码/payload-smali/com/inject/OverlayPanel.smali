.class final Lcom/inject/OverlayPanel;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/OverlayPanel$BallView;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BOInject"


# instance fields
.field private attached:Z

.field private ball:Lcom/inject/OverlayPanel$BallView;

.field private ballIcon:Landroid/graphics/Bitmap;

.field private final cfg:Lcom/inject/Config;

.field private final ctx:Landroid/content/Context;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private root:Landroid/widget/FrameLayout;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/inject/Config;->read(Landroid/content/Context;)Lcom/inject/Config;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/OverlayPanel;->cfg:Lcom/inject/Config;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/inject/OverlayPanel;->wm:Landroid/view/WindowManager;

    invoke-direct {p0}, Lcom/inject/OverlayPanel;->build()V

    return-void
.end method

.method static synthetic access$000(Lcom/inject/OverlayPanel;F)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/inject/OverlayPanel;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/inject/OverlayPanel;)Lcom/inject/Config;
    .locals 0

    iget-object p0, p0, Lcom/inject/OverlayPanel;->cfg:Lcom/inject/Config;

    return-object p0
.end method

.method static synthetic access$200(Lcom/inject/OverlayPanel;)I
    .locals 0

    invoke-direct {p0}, Lcom/inject/OverlayPanel;->alphaOf()I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/inject/OverlayPanel;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/inject/OverlayPanel;->ballIcon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$500(Lcom/inject/OverlayPanel;)V
    .locals 0

    invoke-direct {p0}, Lcom/inject/OverlayPanel;->updateLayout()V

    return-void
.end method

.method static synthetic access$600(Lcom/inject/OverlayPanel;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method private alphaOf()I
    .locals 3

    sget v0, Lcom/inject/BoSettings;->alpha:I

    const/16 v1, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v2, 0x1e

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit16 v0, v0, 0xff

    div-int/2addr v0, v1

    return v0
.end method

.method private build()V
    .locals 7

    invoke-direct {p0}, Lcom/inject/OverlayPanel;->loadBallIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/inject/OverlayPanel;->ballIcon:Landroid/graphics/Bitmap;

    sget v0, Lcom/inject/BoSettings;->sizeDp:I

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/inject/OverlayPanel;->dp(F)I

    move-result v0

    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    new-instance v1, Lcom/inject/OverlayPanel$BallView;

    iget-object v2, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/inject/OverlayPanel$BallView;-><init>(Lcom/inject/OverlayPanel;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/inject/OverlayPanel;->ball:Lcom/inject/OverlayPanel$BallView;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/inject/OverlayPanel;->ball:Lcom/inject/OverlayPanel$BallView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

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

    const/16 v5, 0x228

    const/4 v6, -0x3

    const/4 v2, -0x2

    const/4 v3, -0x2

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v1, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    sget-boolean v0, Lcom/inject/BoSettings;->rememberPos:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/inject/BoSettings;->posX:I

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    sget v1, Lcom/inject/BoSettings;->posX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    sget v1, Lcom/inject/BoSettings;->posY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->cfg:Lcom/inject/Config;

    iget v1, v1, Lcom/inject/Config;->x:I

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/inject/OverlayPanel;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->cfg:Lcom/inject/Config;

    iget v1, v1, Lcom/inject/Config;->y:I

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/inject/OverlayPanel;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->statusBar(Landroid/content/Context;)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/inject/OverlayPanel;->dp(F)I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    :goto_1
    return-void
.end method

.method private clampPos()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    sget v1, Lcom/inject/BoSettings;->sizeDp:I

    int-to-float v1, v1

    invoke-direct {p0, v1}, Lcom/inject/OverlayPanel;->dp(F)I

    move-result v1

    iget-object v2, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lcom/inject/Ui;->statusBar(Landroid/content/Context;)I

    move-result v2

    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v4, 0x0

    if-gez v3, :cond_0

    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    :cond_0
    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v5, v1

    if-le v3, v5, :cond_1

    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    :cond_1
    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ge v3, v2, :cond_2

    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    :cond_2
    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v4, v1

    if-le v3, v4, :cond_3

    iget-object v3, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    iget-object v0, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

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

.method private loadBallIcon()Landroid/graphics/Bitmap;
    .locals 3

    nop

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "bo_ball.png"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    return-object v0

    :catchall_1
    move-exception v2

    goto :goto_1

    :catchall_2
    move-exception v1

    move-object v1, v0

    :goto_1
    nop

    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :cond_1
    :goto_2
    return-object v0
.end method

.method private updateLayout()V
    .locals 3

    iget-boolean v0, p0, Lcom/inject/OverlayPanel;->attached:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/inject/OverlayPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update layout: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_0
    return-void
.end method


# virtual methods
.method hide()V
    .locals 3

    iget-boolean v0, p0, Lcom/inject/OverlayPanel;->attached:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inject/OverlayPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove view: "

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

    iput-boolean v0, p0, Lcom/inject/OverlayPanel;->attached:Z

    return-void
.end method

.method isShown()Z
    .locals 1

    iget-boolean v0, p0, Lcom/inject/OverlayPanel;->attached:Z

    return v0
.end method

.method rememberPosition()V
    .locals 1

    sget-boolean v0, Lcom/inject/BoSettings;->rememberPos:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    sput v0, Lcom/inject/BoSettings;->posX:I

    iget-object v0, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    sput v0, Lcom/inject/BoSettings;->posY:I

    iget-object v0, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/BoSettings;->save(Landroid/content/Context;)V

    return-void
.end method

.method show()V
    .locals 3

    iget-boolean v0, p0, Lcom/inject/OverlayPanel;->attached:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/inject/OverlayPanel;->clampPos()V

    iget-object v0, p0, Lcom/inject/OverlayPanel;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/inject/OverlayHost;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/inject/OverlayPanel;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/inject/OverlayPanel;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/inject/OverlayPanel;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/inject/OverlayPanel;->attached:Z

    iget-object v0, p0, Lcom/inject/OverlayPanel;->ball:Lcom/inject/OverlayPanel$BallView;

    invoke-static {v0}, Lcom/inject/Anim;->ballIn(Landroid/view/View;)V

    iget-object v0, p0, Lcom/inject/OverlayPanel;->ball:Lcom/inject/OverlayPanel$BallView;

    invoke-virtual {v0}, Lcom/inject/OverlayPanel$BallView;->invalidate()V

    return-void
.end method
