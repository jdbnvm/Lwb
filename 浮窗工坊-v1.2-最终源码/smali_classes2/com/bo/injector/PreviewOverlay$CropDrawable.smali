.class final Lcom/bo/injector/PreviewOverlay$CropDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PreviewOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bo/injector/PreviewOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CropDrawable"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;
    }
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final holder:Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;

.field private final matrix:Landroid/graphics/Matrix;

.field private final paint:Landroid/graphics/Paint;

.field private final radius:F


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;I)V
    .locals 3

    .line 380
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 376
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->paint:Landroid/graphics/Paint;

    .line 377
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->matrix:Landroid/graphics/Matrix;

    .line 378
    new-instance v1, Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;-><init>(Lcom/bo/injector/PreviewOverlay-IA;)V

    iput-object v1, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->holder:Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;

    .line 381
    iput-object p1, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->bmp:Landroid/graphics/Bitmap;

    int-to-float p2, p2

    .line 382
    iput p2, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->radius:F

    const/16 p0, 0xd7

    .line 383
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 384
    new-instance p0, Landroid/graphics/BitmapShader;

    sget-object p2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p0, p1, p2, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p0, v1, Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;->shader:Landroid/graphics/BitmapShader;

    .line 387
    iget-object p0, v1, Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;->shader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 392
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/bo/injector/PreviewOverlay$CropDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 393
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 394
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v3, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 393
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 395
    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 396
    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 397
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget-object v6, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    div-float/2addr v5, v4

    .line 396
    invoke-virtual {v2, v3, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 398
    iget-object v1, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->holder:Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;

    iget-object v1, v1, Lcom/bo/injector/PreviewOverlay$CropDrawable$BitmapShaderHolder;->shader:Landroid/graphics/BitmapShader;

    iget-object v2, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 399
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 400
    iget v2, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->radius:F

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 401
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 402
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 403
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 404
    new-instance p0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v1, 0x66000000

    .line 405
    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 406
    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 407
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 413
    invoke-virtual {p0}, Lcom/bo/injector/PreviewOverlay$CropDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 418
    iget-object p0, p0, Lcom/bo/injector/PreviewOverlay$CropDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
