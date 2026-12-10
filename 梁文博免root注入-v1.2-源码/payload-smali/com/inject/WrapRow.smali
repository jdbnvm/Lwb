.class final Lcom/inject/WrapRow;
.super Landroid/view/ViewGroup;


# instance fields
.field private final gapPx:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/inject/WrapRow;->gapPx:I

    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 6

    sub-int/2addr p4, p2

    nop

    const/4 p1, 0x0

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 p5, 0x0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/inject/WrapRow;->getChildCount()I

    move-result v1

    if-ge p2, v1, :cond_2

    invoke-virtual {p0, p2}, Lcom/inject/WrapRow;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    if-lez p3, :cond_1

    add-int v4, p3, v2

    if-le v4, p4, :cond_1

    nop

    iget p3, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v0, p3

    add-int/2addr p5, v0

    const/4 p3, 0x0

    const/4 v0, 0x0

    :cond_1
    add-int v4, p3, v2

    add-int v5, p5, v3

    invoke-virtual {v1, p3, p5, v4, v5}, Landroid/view/View;->layout(IIII)V

    iget v1, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v2, v1

    add-int/2addr p3, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-gtz p1, :cond_0

    invoke-virtual {p0}, Lcom/inject/WrapRow;->getSuggestedMinimumWidth()I

    move-result p1

    :cond_0
    if-gtz p1, :cond_1

    const/16 p1, 0x2710

    :cond_1
    nop

    const/4 p2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/inject/WrapRow;->getChildCount()I

    move-result v5

    if-ge v0, v5, :cond_4

    invoke-virtual {p0, v0}, Lcom/inject/WrapRow;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-virtual {p0, v5, v6, v7}, Lcom/inject/WrapRow;->measureChild(Landroid/view/View;II)V

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    if-lez v2, :cond_3

    add-int v7, v2, v6

    if-le v7, p1, :cond_3

    nop

    iget v2, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v3, v2

    add-int/2addr v4, v3

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_3
    iget v7, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v6, v7

    add-int/2addr v2, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    if-gtz p1, :cond_5

    move p1, v1

    :cond_5
    add-int/2addr v4, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/inject/WrapRow;->setMeasuredDimension(II)V

    return-void
.end method
