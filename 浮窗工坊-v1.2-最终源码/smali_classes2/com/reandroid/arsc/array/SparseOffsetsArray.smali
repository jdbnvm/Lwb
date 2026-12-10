.class public Lcom/reandroid/arsc/array/SparseOffsetsArray;
.super Lcom/reandroid/arsc/array/IntegerOffsetArray;
.source "SparseOffsetsArray.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/arsc/array/IntegerOffsetArray;-><init>()V

    return-void
.end method


# virtual methods
.method public getHighestId()I
    .locals 6

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->size()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v4, v1

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 26
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->getIdx(I)I

    move-result v5

    if-le v5, v4, :cond_0

    move v4, v5

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-ne v4, v1, :cond_2

    return v2

    :cond_2
    return v4
.end method

.method public getIdx(I)I
    .locals 0

    .line 46
    invoke-super {p0, p1}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->get(I)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_0

    const p1, 0xffff

    and-int/2addr p0, p1

    :cond_0
    return p0
.end method

.method public getOffset(I)I
    .locals 0

    .line 65
    invoke-super {p0, p1}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->get(I)I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_0

    return p0

    :cond_0
    ushr-int/lit8 p0, p0, 0x10

    const p1, 0xffff

    and-int/2addr p0, p1

    shl-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public indexOf(I)I
    .locals 3

    .line 37
    invoke-super {p0}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 39
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->getIdx(I)I

    move-result v2

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public setIdx(II)V
    .locals 2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->get(I)I

    move-result v0

    const/high16 v1, -0x10000

    and-int/2addr v0, v1

    const v1, 0xffff

    and-int/2addr p2, v1

    or-int/2addr p2, v0

    .line 61
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->put(II)V

    return-void
.end method

.method public setOffset(II)V
    .locals 2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/SparseOffsetsArray;->get(I)I

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    and-int/2addr p2, v1

    .line 81
    div-int/lit8 p2, p2, 0x4

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p2, v0

    .line 85
    :goto_0
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->put(II)V

    return-void
.end method
