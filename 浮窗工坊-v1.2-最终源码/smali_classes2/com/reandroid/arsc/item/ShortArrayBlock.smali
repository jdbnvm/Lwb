.class public Lcom/reandroid/arsc/item/ShortArrayBlock;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ShortArrayBlock.java"

# interfaces
.implements Lcom/reandroid/common/IntegerArray;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public add(I)V
    .locals 2

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 38
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    .line 39
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->put(II)V

    return-void
.end method

.method public add(Lcom/reandroid/common/IntegerArray;)V
    .locals 5

    .line 42
    invoke-static {p1}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    .line 46
    invoke-interface {p1}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v1

    add-int/2addr v1, v0

    .line 47
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 49
    invoke-interface {p1, v2}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lcom/reandroid/arsc/item/ShortArrayBlock;->put(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public add([I)V
    .locals 5

    .line 53
    invoke-static {p1}, Lcom/reandroid/common/IntegerArray;->isEmpty([I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    .line 57
    array-length v1, p1

    add-int/2addr v1, v0

    .line 58
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    add-int v3, v0, v2

    .line 60
    aget v4, p1, v2

    invoke-virtual {p0, v3, v4}, Lcom/reandroid/arsc/item/ShortArrayBlock;->put(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    return-void
.end method

.method public contains(I)Z
    .locals 4

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 27
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/item/ShortArrayBlock;->get(I)I

    move-result v3

    if-ne p1, v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public ensureArraySize(I)V
    .locals 1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    if-lt v0, p1, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    return-void
.end method

.method public fill(I)V
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 80
    invoke-virtual {p0, v1, p1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->put(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)I
    .locals 1

    if-ltz p1, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->getBytesInternal()[B

    move-result-object p0

    shl-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->getShortUnsigned([BI)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public put(II)V
    .locals 0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->getBytesInternal()[B

    move-result-object p0

    shl-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1, p2}, Lcom/reandroid/arsc/item/ShortArrayBlock;->putShort([BII)V

    return-void
.end method

.method public set([I)V
    .locals 3

    .line 64
    invoke-static {p1}, Lcom/reandroid/common/IntegerArray;->isEmpty([I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    return-void

    .line 68
    :cond_0
    array-length v0, p1

    .line 69
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setSize(I)V

    :goto_0
    if-ge v1, v0, :cond_1

    .line 71
    aget v2, p1, v1

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/arsc/item/ShortArrayBlock;->put(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setSize(I)V
    .locals 0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    shl-int/lit8 p1, p1, 0x1

    .line 94
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ShortArrayBlock;->setBytesLength(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ShortArrayBlock;->getBytesLength()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public toArray()[I
    .locals 0

    .line 75
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->toArray(Lcom/reandroid/common/IntegerArray;)[I

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 112
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->toString(Lcom/reandroid/common/IntegerArray;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
