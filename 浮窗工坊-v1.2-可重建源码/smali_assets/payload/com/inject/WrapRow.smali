.class final Lcom/inject/WrapRow;
.super Landroid/view/ViewGroup;
.source "WrapRow.java"


# instance fields
.field private final gapPx:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 13
    iput p2, p0, Lcom/inject/WrapRow;->gapPx:I

    .line 14
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 6

    .line 44
    sub-int/2addr p4, p2

    .line 45
    nop

    .line 46
    const/4 p1, 0x0

    const/4 p2, 0x0

    const/4 p3, 0x0

    const/4 p5, 0x0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/inject/WrapRow;->getChildCount()I

    move-result v1

    if-ge p2, v1, :cond_2

    .line 47
    invoke-virtual {p0, p2}, Lcom/inject/WrapRow;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 48
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 49
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    .line 50
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    .line 51
    if-lez p3, :cond_1

    add-int v4, p3, v2

    if-le v4, p4, :cond_1

    .line 52
    nop

    .line 53
    iget p3, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v0, p3

    add-int/2addr p5, v0

    .line 54
    const/4 p3, 0x0

    const/4 v0, 0x0

    .line 56
    :cond_1
    add-int v4, p3, v2

    add-int v5, p5, v3

    invoke-virtual {v1, p3, p5, v4, v5}, Landroid/view/View;->layout(IIII)V

    .line 57
    iget v1, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v2, v1

    add-int/2addr p3, v2

    .line 58
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 46
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 60
    :cond_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    .line 18
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 19
    if-gtz p1, :cond_0

    invoke-virtual {p0}, Lcom/inject/WrapRow;->getSuggestedMinimumWidth()I

    move-result p1

    .line 20
    :cond_0
    if-gtz p1, :cond_1

    const/16 p1, 0x2710

    .line 21
    :cond_1
    nop

    .line 22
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

    .line 23
    invoke-virtual {p0, v0}, Lcom/inject/WrapRow;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 24
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    const/16 v7, 0x8

    if-ne v6, v7, :cond_2

    goto :goto_1

    .line 25
    :cond_2
    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 26
    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 25
    invoke-virtual {p0, v5, v6, v7}, Lcom/inject/WrapRow;->measureChild(Landroid/view/View;II)V

    .line 27
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    .line 28
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    .line 29
    if-lez v2, :cond_3

    add-int v7, v2, v6

    if-le v7, p1, :cond_3

    .line 30
    nop

    .line 31
    iget v2, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v3, v2

    add-int/2addr v4, v3

    .line 32
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 34
    :cond_3
    iget v7, p0, Lcom/inject/WrapRow;->gapPx:I

    add-int/2addr v6, v7

    add-int/2addr v2, v6

    .line 35
    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 36
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 22
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 38
    :cond_4
    if-gtz p1, :cond_5

    move p1, v1

    :cond_5
    add-int/2addr v4, v3

    .line 39
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 38
    invoke-virtual {p0, p1, p2}, Lcom/inject/WrapRow;->setMeasuredDimension(II)V

    .line 40
    return-void
.end method
