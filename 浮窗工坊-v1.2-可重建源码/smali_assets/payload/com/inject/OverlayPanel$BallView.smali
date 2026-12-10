.class final Lcom/inject/OverlayPanel$BallView;
.super Landroid/view/View;
.source "OverlayPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/OverlayPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BallView"
.end annotation


# instance fields
.field private final dot:Landroid/graphics/Paint;

.field private downRawX:F

.field private downRawY:F

.field private dragging:Z

.field private final fill:Landroid/graphics/Paint;

.field private final ring:Landroid/graphics/Paint;

.field private final slop:I

.field private startLpX:I

.field private startLpY:I

.field final synthetic this$0:Lcom/inject/OverlayPanel;


# direct methods
.method constructor <init>(Lcom/inject/OverlayPanel;Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    .line 154
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 145
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/inject/OverlayPanel$BallView;->ring:Landroid/graphics/Paint;

    .line 146
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/inject/OverlayPanel$BallView;->fill:Landroid/graphics/Paint;

    .line 147
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/inject/OverlayPanel$BallView;->dot:Landroid/graphics/Paint;

    .line 155
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/inject/OverlayPanel$BallView;->slop:I

    .line 156
    iget-object p2, p0, Lcom/inject/OverlayPanel$BallView;->ring:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 157
    iget-object p2, p0, Lcom/inject/OverlayPanel$BallView;->ring:Landroid/graphics/Paint;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p1, v0}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 158
    iget-object p2, p0, Lcom/inject/OverlayPanel$BallView;->ring:Landroid/graphics/Paint;

    const v0, -0xb2b3

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 159
    iget-object p2, p0, Lcom/inject/OverlayPanel$BallView;->fill:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/inject/OverlayPanel;->access$100(Lcom/inject/OverlayPanel;)Lcom/inject/Config;

    move-result-object p1

    iget p1, p1, Lcom/inject/Config;->color:I

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 160
    iget-object p1, p0, Lcom/inject/OverlayPanel$BallView;->dot:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 161
    return-void
.end method

.method private clamp()V
    .locals 4

    .line 253
    :try_start_0
    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v0}, Lcom/inject/OverlayPanel;->access$600(Lcom/inject/OverlayPanel;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 254
    invoke-virtual {p0}, Lcom/inject/OverlayPanel$BallView;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Lcom/inject/OverlayPanel$BallView;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    iget-object v2, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v2}, Lcom/inject/OverlayPanel;->access$100(Lcom/inject/OverlayPanel;)Lcom/inject/Config;

    move-result-object v2

    iget v2, v2, Lcom/inject/Config;->sizeDp:I

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v1

    .line 255
    :goto_0
    iget-object v2, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v2}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v3, 0x0

    if-gez v2, :cond_1

    iget-object v2, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v2}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 256
    :cond_1
    iget-object v2, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v2}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr v0, v1

    if-le v2, v0, :cond_2

    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v1}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 257
    :cond_2
    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v0}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez v0, :cond_3

    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v0}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 258
    :cond_3
    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v0}, Lcom/inject/OverlayPanel;->access$500(Lcom/inject/OverlayPanel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 261
    goto :goto_1

    .line 259
    :catchall_0
    move-exception v0

    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clamp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BOInject"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    :goto_1
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 165
    invoke-virtual {p0}, Lcom/inject/OverlayPanel$BallView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/inject/OverlayPanel$BallView;->getHeight()I

    move-result v1

    .line 166
    int-to-float v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    int-to-float v4, v1

    div-float/2addr v4, v3

    .line 167
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v1, v5}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 169
    new-instance v1, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v1, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 170
    const/high16 v6, 0x55000000

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    iget-object v6, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v6}, Lcom/inject/OverlayPanel;->access$200(Lcom/inject/OverlayPanel;)I

    move-result v6

    mul-int/lit8 v6, v6, 0x55

    div-int/lit16 v6, v6, 0xff

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 172
    iget-object v6, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v6, v3}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v4

    invoke-virtual {p1, v2, v6, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 174
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v1}, Lcom/inject/OverlayPanel;->access$300(Lcom/inject/OverlayPanel;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 175
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 176
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 177
    iget-object v5, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v5}, Lcom/inject/OverlayPanel;->access$200(Lcom/inject/OverlayPanel;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 178
    new-instance v5, Landroid/graphics/RectF;

    sub-float v6, v2, v0

    sub-float v7, v4, v0

    add-float v8, v2, v0

    add-float v9, v4, v0

    invoke-direct {v5, v6, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 179
    iget-object v6, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v6}, Lcom/inject/OverlayPanel;->access$300(Lcom/inject/OverlayPanel;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    .line 180
    iget-object v7, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v7}, Lcom/inject/OverlayPanel;->access$300(Lcom/inject/OverlayPanel;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 181
    if-lez v6, :cond_0

    if-lez v7, :cond_0

    .line 183
    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v8

    int-to-float v6, v6

    div-float/2addr v8, v6

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v9

    int-to-float v7, v7

    div-float/2addr v9, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 184
    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v9

    div-float/2addr v9, v8

    .line 185
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v10

    div-float/2addr v10, v8

    .line 186
    new-instance v8, Landroid/graphics/Rect;

    sub-float v11, v6, v9

    div-float/2addr v11, v3

    float-to-int v11, v11

    sub-float v12, v7, v10

    div-float/2addr v12, v3

    float-to-int v12, v12

    add-float/2addr v6, v9

    div-float/2addr v6, v3

    float-to-int v6, v6

    add-float/2addr v7, v10

    div-float/2addr v7, v3

    float-to-int v3, v7

    invoke-direct {v8, v11, v12, v6, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 189
    new-instance v3, Landroid/graphics/Rect;

    iget v6, v5, Landroid/graphics/RectF;->left:F

    float-to-int v6, v6

    iget v7, v5, Landroid/graphics/RectF;->top:F

    float-to-int v7, v7

    iget v9, v5, Landroid/graphics/RectF;->right:F

    float-to-int v9, v9

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    float-to-int v5, v5

    invoke-direct {v3, v6, v7, v9, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 191
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 192
    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v5, v2, v4, v0, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 193
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 194
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 195
    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v0}, Lcom/inject/OverlayPanel;->access$300(Lcom/inject/OverlayPanel;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1, v0, v8, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 196
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 198
    :cond_0
    goto :goto_1

    .line 199
    :cond_1
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->fill:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v3}, Lcom/inject/OverlayPanel;->access$100(Lcom/inject/OverlayPanel;)Lcom/inject/Config;

    move-result-object v3

    iget v3, v3, Lcom/inject/Config;->color:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 200
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->fill:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v3}, Lcom/inject/OverlayPanel;->access$200(Lcom/inject/OverlayPanel;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 201
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 202
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->ring:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v3}, Lcom/inject/OverlayPanel;->access$200(Lcom/inject/OverlayPanel;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 203
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v1, v3}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 204
    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    const/high16 v1, 0x40600000    # 3.5f

    invoke-static {v0, v1}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v0

    int-to-float v0, v0

    .line 205
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->dot:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v3}, Lcom/inject/OverlayPanel;->access$200(Lcom/inject/OverlayPanel;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 206
    const/4 v1, -0x1

    :goto_0
    if-gt v1, v5, :cond_2

    .line 207
    iget-object v3, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v3, v6}, Lcom/inject/OverlayPanel;->access$000(Lcom/inject/OverlayPanel;F)I

    move-result v3

    mul-int v3, v3, v1

    int-to-float v3, v3

    add-float/2addr v3, v2

    iget-object v6, p0, Lcom/inject/OverlayPanel$BallView;->dot:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v0, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 206
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 210
    :cond_2
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 214
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 248
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 245
    :pswitch_0
    invoke-static {p0, v1}, Lcom/inject/Anim;->press(Landroid/view/View;Z)V

    .line 246
    return v2

    .line 224
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/inject/OverlayPanel$BallView;->downRawX:F

    sub-float/2addr v0, v1

    .line 225
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/inject/OverlayPanel$BallView;->downRawY:F

    sub-float/2addr p1, v1

    .line 226
    iget-boolean v1, p0, Lcom/inject/OverlayPanel$BallView;->dragging:Z

    if-nez v1, :cond_1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/inject/OverlayPanel$BallView;->slop:I

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-gtz v1, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lcom/inject/OverlayPanel$BallView;->slop:I

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    .line 227
    :cond_0
    iput-boolean v2, p0, Lcom/inject/OverlayPanel$BallView;->dragging:Z

    .line 229
    :cond_1
    iget-boolean v1, p0, Lcom/inject/OverlayPanel$BallView;->dragging:Z

    if-eqz v1, :cond_2

    .line 230
    iget-object v1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v1}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v3, p0, Lcom/inject/OverlayPanel$BallView;->startLpX:I

    float-to-int v0, v0

    add-int/2addr v3, v0

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 231
    iget-object v0, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {v0}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/inject/OverlayPanel$BallView;->startLpY:I

    float-to-int p1, p1

    add-int/2addr v1, p1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 232
    iget-object p1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {p1}, Lcom/inject/OverlayPanel;->access$500(Lcom/inject/OverlayPanel;)V

    .line 234
    :cond_2
    return v2

    .line 236
    :pswitch_2
    invoke-static {p0, v1}, Lcom/inject/Anim;->press(Landroid/view/View;Z)V

    .line 237
    iget-boolean p1, p0, Lcom/inject/OverlayPanel$BallView;->dragging:Z

    if-nez p1, :cond_3

    .line 238
    invoke-static {}, Lcom/inject/OverlayHost;->openMenu()V

    goto :goto_0

    .line 240
    :cond_3
    invoke-direct {p0}, Lcom/inject/OverlayPanel$BallView;->clamp()V

    .line 241
    iget-object p1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-virtual {p1}, Lcom/inject/OverlayPanel;->rememberPosition()V

    .line 243
    :goto_0
    return v2

    .line 216
    :pswitch_3
    invoke-static {p0, v2}, Lcom/inject/Anim;->press(Landroid/view/View;Z)V

    .line 217
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/inject/OverlayPanel$BallView;->downRawX:F

    .line 218
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/inject/OverlayPanel$BallView;->downRawY:F

    .line 219
    iget-object p1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {p1}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/inject/OverlayPanel$BallView;->startLpX:I

    .line 220
    iget-object p1, p0, Lcom/inject/OverlayPanel$BallView;->this$0:Lcom/inject/OverlayPanel;

    invoke-static {p1}, Lcom/inject/OverlayPanel;->access$400(Lcom/inject/OverlayPanel;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/inject/OverlayPanel$BallView;->startLpY:I

    .line 221
    iput-boolean v1, p0, Lcom/inject/OverlayPanel$BallView;->dragging:Z

    .line 222
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
