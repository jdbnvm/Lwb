.class public Lcom/reandroid/utils/collection/ArraySort$IntSort;
.super Lcom/reandroid/utils/collection/Sorter;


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

    invoke-direct {p0}, Lcom/reandroid/utils/collection/Sorter;-><init>()V

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    iput p2, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->start:I

    iput p3, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->length:I

    return-void
.end method


# virtual methods
.method public compareToMid(I)I
    .locals 1

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    aget p1, v0, p1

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

    iget-object p0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    aget v0, p0, p1

    aget v1, p0, p2

    aput v1, p0, p1

    aput v0, p0, p2

    return-void
.end method

.method public setMid(I)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->elementData:[I

    aget p1, v0, p1

    iput p1, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->mid:I

    return-void
.end method

.method public sort()Z
    .locals 2

    iget v0, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->start:I

    iget v1, p0, Lcom/reandroid/utils/collection/ArraySort$IntSort;->length:I

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/ArraySort$IntSort;->sort(II)Z

    move-result p0

    return p0
.end method
