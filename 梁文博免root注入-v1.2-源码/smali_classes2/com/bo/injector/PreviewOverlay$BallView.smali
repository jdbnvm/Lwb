.class final Lcom/bo/injector/PreviewOverlay$BallView;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bo/injector/PreviewOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BallView"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private downRawX:F

.field private downRawY:F

.field private dragging:Z

.field private final paint:Landroid/graphics/Paint;

.field private final slop:I

.field private startX:I

.field private startY:I

.field final synthetic this$0:Lcom/bo/injector/PreviewOverlay;


# direct methods
.method constructor <init>(Lcom/bo/injector/PreviewOverlay;Landroid/content/Context;)V
    .locals 2

    iput-object p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetballPng(Lcom/bo/injector/PreviewOverlay;)[B

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$mdecode(Lcom/bo/injector/PreviewOverlay;[B)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->bmp:Landroid/graphics/Bitmap;

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->paint:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetctx(Lcom/bo/injector/PreviewOverlay;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->slop:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetalphaPct(Lcom/bo/injector/PreviewOverlay;)I

    move-result p0

    const/16 p1, 0x64

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x1e

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    mul-int/lit16 p0, p0, 0xff

    div-int/2addr p0, p1

    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    invoke-virtual {p0}, Lcom/bo/injector/PreviewOverlay$BallView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/bo/injector/PreviewOverlay$BallView;->getHeight()I

    move-result v1

    int-to-float v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    int-to-float v8, v1

    div-float v12, v8, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v1, v4}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$mdp(Lcom/bo/injector/PreviewOverlay;F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->bmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    new-instance v1, Landroid/graphics/RectF;

    sub-float v4, v2, v0

    sub-float v5, v12, v0

    add-float v6, v2, v0

    add-float v7, v12, v0

    invoke-direct {v1, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lcom/bo/injector/PreviewOverlay$BallView;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/bo/injector/PreviewOverlay$BallView;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-lez v4, :cond_1

    if-lez v5, :cond_1

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v6

    int-to-float v4, v4

    div-float/2addr v6, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v7

    int-to-float v5, v5

    div-float/2addr v7, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v7

    div-float/2addr v7, v6

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v8

    div-float/2addr v8, v6

    new-instance v6, Landroid/graphics/Rect;

    sub-float v9, v4, v7

    div-float/2addr v9, v3

    float-to-int v9, v9

    sub-float v10, v5, v8

    div-float/2addr v10, v3

    float-to-int v10, v10

    add-float/2addr v4, v7

    div-float/2addr v4, v3

    float-to-int v4, v4

    add-float/2addr v5, v8

    div-float/2addr v5, v3

    float-to-int v3, v5

    invoke-direct {v6, v9, v10, v4, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    float-to-int v4, v4

    iget v5, v1, Landroid/graphics/RectF;->top:F

    float-to-int v5, v5

    iget v7, v1, Landroid/graphics/RectF;->right:F

    float-to-int v7, v7

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    float-to-int v1, v1

    invoke-direct {v3, v4, v5, v7, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v12, v0, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->bmp:Landroid/graphics/Bitmap;

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_0
    new-instance v1, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v4, Landroid/graphics/LinearGradient;

    const-string v5, "#3B82F6"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    const-string v5, "#7C5CFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v4, p0, Lcom/bo/injector/PreviewOverlay$BallView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getAlpha()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p1, v2, v12, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, p0, Lcom/bo/injector/PreviewOverlay$BallView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getAlpha()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    :goto_0
    if-gt v1, v3, :cond_1

    iget-object v4, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v4, v5}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$mdp(Lcom/bo/injector/PreviewOverlay;F)I

    move-result v4

    mul-int/2addr v4, v1

    int-to-float v4, v4

    add-float/2addr v4, v2

    iget-object v5, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    const/high16 v6, 0x40600000    # 3.5f

    invoke-static {v5, v6}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$mdp(Lcom/bo/injector/PreviewOverlay;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1, v4, v12, v5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->downRawX:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->downRawY:F

    sub-float/2addr p1, v2

    iget-boolean v2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->dragging:Z

    if-nez v2, :cond_2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/bo/injector/PreviewOverlay$BallView;->slop:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Lcom/bo/injector/PreviewOverlay$BallView;->slop:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    :cond_1
    iput-boolean v1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->dragging:Z

    :cond_2
    iget-boolean v2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->dragging:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {v2}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetlp(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v3, p0, Lcom/bo/injector/PreviewOverlay$BallView;->startX:I

    float-to-int v0, v0

    add-int/2addr v3, v0

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {v0}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetlp(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v2, p0, Lcom/bo/injector/PreviewOverlay$BallView;->startY:I

    float-to-int p1, p1

    add-int/2addr v2, p1

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    iget-object p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetwm(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {v0}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetroot(Lcom/bo/injector/PreviewOverlay;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p0}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetlp(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return v1

    :cond_4
    iget-boolean p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->dragging:Z

    if-nez p1, :cond_5

    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p0}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$mtoggleMenu(Lcom/bo/injector/PreviewOverlay;)V

    :cond_5
    return v1

    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/bo/injector/PreviewOverlay$BallView;->downRawX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->downRawY:F

    iget-object p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetlp(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->startX:I

    iget-object p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->this$0:Lcom/bo/injector/PreviewOverlay;

    invoke-static {p1}, Lcom/bo/injector/PreviewOverlay;->-$$Nest$fgetlp(Lcom/bo/injector/PreviewOverlay;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->startY:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bo/injector/PreviewOverlay$BallView;->dragging:Z

    return v1
.end method
