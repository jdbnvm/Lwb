.class public Lcom/reandroid/arsc/array/IntegerOffsetArray;
.super Lcom/reandroid/arsc/item/IntegerArrayBlock;
.source "IntegerOffsetArray.java"

# interfaces
.implements Lcom/reandroid/arsc/array/OffsetArray;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-super {p0, v0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->setSize(I)V

    return-void
.end method

.method public getOffset(I)I
    .locals 0

    .line 26
    invoke-super {p0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->get(I)I

    move-result p0

    return p0
.end method

.method public getOffsets()[I
    .locals 4

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->size()I

    move-result v0

    .line 36
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 38
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/array/IntegerOffsetArray;->getOffset(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public setOffset(II)V
    .locals 0

    .line 31
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->put(II)V

    return-void
.end method
