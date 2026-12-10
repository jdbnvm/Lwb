.class public Lcom/reandroid/utils/collection/ArraySort$IntSort;
.super Lcom/reandroid/utils/collection/Sorter;
.source "ArraySort.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/collection/ArraySort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IntSort"
.end annotation


# instance fields
.field private final elementData:[I

.field private final length:I

.field private mid:I

.field private final start:I


# direct methods
.method public constructor <init>([III)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/reandroid/utils/collection/Sorter;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    .line 53
    iput p2, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->start:I

    .line 54
    iput p3, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->length:I

    return-void
.end method


# virtual methods
.method public compareToMid(I)I
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    aget p1, v0, p1

    .line 68
    iget p0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->mid:I

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ge p1, p0, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public onSwap(II)V
    .locals 2

    .line 79
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    .line 80
    aget v0, p0, p1

    .line 81
    aget v1, p0, p2

    aput v1, p0, p1

    .line 82
    aput v0, p0, p2

    return-void
.end method

.method public setMid(I)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    aget p1, v0, p1

    iput p1, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->mid:I

    return-void
.end method

.method public sort()Z
    .locals 2

    .line 58
    iget v0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->start:I

    iget v1, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->length:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/ArraySort$IntSort;->sort(II)Z

    move-result p0

    return p0
.end method
