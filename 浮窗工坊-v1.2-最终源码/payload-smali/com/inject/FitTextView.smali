.class final Lcom/inject/FitTextView;
.super Landroid/widget/TextView;
.source "FitTextView.java"


# instance fields
.field private minSp:F

.field private preferSp:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 10
    const/high16 p1, 0x40e00000    # 7.0f

    iput p1, p0, Lcom/inject/FitTextView;->minSp:F

    .line 11
    const/high16 p1, 0x41400000    # 12.0f

    iput p1, p0, Lcom/inject/FitTextView;->preferSp:F

    .line 15
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 5

    .line 28
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 29
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 30
    invoke-virtual {p0}, Lcom/inject/FitTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    .line 31
    iget v3, p0, Lcom/inject/FitTextView;->preferSp:F

    .line 32
    if-eqz v0, :cond_0

    if-lez v1, :cond_0

    invoke-virtual {p0}, Lcom/inject/FitTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {p0}, Lcom/inject/FitTextView;->getCompoundPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/inject/FitTextView;->getCompoundPaddingRight()I

    move-result v4

    add-int/2addr v0, v4

    .line 34
    const/4 v4, 0x1

    sub-int/2addr v1, v0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 35
    :goto_0
    iget v1, p0, Lcom/inject/FitTextView;->minSp:F

    cmpl-float v1, v3, v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Lcom/inject/FitTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, v0

    if-lez v1, :cond_0

    .line 36
    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v3, v1

    .line 37
    const/4 v1, 0x2

    invoke-virtual {p0, v1, v3}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 38
    invoke-virtual {p0}, Lcom/inject/FitTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    goto :goto_0

    .line 41
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 42
    return-void
.end method

.method setMinSp(F)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/inject/FitTextView;->minSp:F

    .line 24
    return-void
.end method

.method setPreferSp(F)V
    .locals 1

    .line 18
    iput p1, p0, Lcom/inject/FitTextView;->preferSp:F

    .line 19
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/inject/FitTextView;->setTextSize(IF)V

    .line 20
    return-void
.end method
