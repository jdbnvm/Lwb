.class Lcom/reandroid/arsc/item/OffsetItem$Sparse;
.super Lcom/reandroid/arsc/item/OffsetItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/item/OffsetItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Sparse"
.end annotation


# instance fields
.field private mIdx:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/item/OffsetItem;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->compareOffset(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p0

    return p0
.end method

.method public getIdx()I
    .locals 0

    iget p0, p0, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->mIdx:I

    return p0
.end method

.method public isNoEntry()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected onBytesChanged()V
    .locals 2

    invoke-super {p0}, Lcom/reandroid/arsc/item/OffsetItem;->onBytesChanged()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->getShortUnsigned([BI)I

    move-result v0

    iput v0, p0, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->mIdx:I

    return-void
.end method

.method protected readOffset()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->getShortUnsigned([BI)I

    move-result p0

    shl-int/2addr p0, v0

    return p0
.end method

.method public setIdx(I)V
    .locals 1

    iget v0, p0, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->mIdx:I

    if-eq p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->validateValueRange(I)V

    iput p1, p0, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->mIdx:I

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->putShort([BII)V

    :cond_0
    return-void
.end method

.method protected writeOffset(I)V
    .locals 1

    div-int/lit8 p1, p1, 0x4

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->validateValueRange(I)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->getBytesInternal()[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Sparse;->putShort([BII)V

    return-void
.end method
