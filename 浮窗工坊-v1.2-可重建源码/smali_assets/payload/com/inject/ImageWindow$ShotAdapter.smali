.class Lcom/inject/ImageWindow$ShotAdapter;
.super Landroid/widget/BaseAdapter;
.source "ImageWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/ImageWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ShotAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/inject/ImageWindow;


# direct methods
.method private constructor <init>(Lcom/inject/ImageWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 485
    iput-object p1, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/inject/ImageWindow;Lcom/inject/ImageWindow$1;)V
    .locals 0

    .line 485
    invoke-direct {p0, p1}, Lcom/inject/ImageWindow$ShotAdapter;-><init>(Lcom/inject/ImageWindow;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 493
    iget-object v0, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    invoke-static {v0}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 498
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 504
    instance-of p3, p2, Landroid/widget/ImageView;

    if-eqz p3, :cond_0

    .line 505
    check-cast p2, Landroid/widget/ImageView;

    goto :goto_0

    .line 507
    :cond_0
    new-instance p2, Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p3}, Lcom/inject/ImageWindow;->access$1500(Lcom/inject/ImageWindow;)Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 508
    sget-object p3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 509
    invoke-static {}, Lcom/inject/Ui;->chip()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 510
    new-instance p3, Landroid/widget/AbsListView$LayoutParams;

    iget-object v0, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    .line 511
    const/16 v1, 0x60

    invoke-static {v0, v1}, Lcom/inject/ImageWindow;->access$2000(Lcom/inject/ImageWindow;I)I

    move-result v0

    const/4 v1, -0x1

    invoke-direct {p3, v1, v0}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 510
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    :goto_0
    if-ltz p1, :cond_1

    iget-object p3, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p3}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_1

    .line 514
    iget-object p3, p0, Lcom/inject/ImageWindow$ShotAdapter;->this$0:Lcom/inject/ImageWindow;

    invoke-static {p3}, Lcom/inject/ImageWindow;->access$700(Lcom/inject/ImageWindow;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inject/ImageScanner$Shot;

    iget-object p1, p1, Lcom/inject/ImageScanner$Shot;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 516
    :cond_1
    return-object p2
.end method
