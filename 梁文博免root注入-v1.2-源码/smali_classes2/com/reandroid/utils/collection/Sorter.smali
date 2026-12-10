.class public abstract Lcom/reandroid/utils/collection/Sorter;
.super Ljava/lang/Object;


# instance fields
.field private sorted:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private runSort(II)V
    .locals 5

    if-le p2, p1, :cond_8

    sub-int v0, p2, p1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/Sorter;->setMid(I)V

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/utils/collection/Sorter;->compareToMid(I)I

    move-result v0

    if-gez v0, :cond_8

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/Sorter;->onSwap(II)V

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/Sorter;->sorted:Z

    return-void

    :cond_0
    move v0, p1

    move v2, p2

    :cond_1
    :goto_0
    if-gt v0, v2, :cond_6

    :goto_1
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/Sorter;->compareToMid(I)I

    move-result v3

    if-gez v3, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    invoke-virtual {p0, v2}, Lcom/reandroid/utils/collection/Sorter;->compareToMid(I)I

    move-result v4

    if-lez v4, :cond_3

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_3
    if-gt v0, v2, :cond_1

    if-eq v0, v2, :cond_5

    if-gtz v3, :cond_4

    if-gez v4, :cond_5

    :cond_4
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/utils/collection/Sorter;->onSwap(II)V

    iput-boolean v1, p0, Lcom/reandroid/utils/collection/Sorter;->sorted:Z

    :cond_5
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_6
    if-ge p1, v2, :cond_7

    invoke-direct {p0, p1, v2}, Lcom/reandroid/utils/collection/Sorter;->runSort(II)V

    :cond_7
    if-ge v0, p2, :cond_8

    invoke-direct {p0, v0, p2}, Lcom/reandroid/utils/collection/Sorter;->runSort(II)V

    :cond_8
    return-void
.end method


# virtual methods
.method public abstract compareToMid(I)I
.end method

.method public abstract onSwap(II)V
.end method

.method public abstract setMid(I)V
.end method

.method public sort(II)Z
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reandroid/utils/collection/Sorter;->sorted:Z

    add-int/lit8 p2, p2, -0x1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/collection/Sorter;->runSort(II)V

    iget-boolean p0, p0, Lcom/reandroid/utils/collection/Sorter;->sorted:Z

    return p0
.end method
