.class public Lcom/reandroid/archive/block/LengthPrefixedBlock;
.super Lcom/reandroid/arsc/container/ExpandableBlockContainer;
.source "LengthPrefixedBlock.java"


# instance fields
.field private final numberBlock:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(IZ)V
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 29
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/ExpandableBlockContainer;-><init>(I)V

    if-eqz p2, :cond_0

    .line 32
    new-instance p1, Lcom/reandroid/arsc/item/LongItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/LongItem;-><init>()V

    goto :goto_0

    .line 34
    :cond_0
    new-instance p1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 36
    :goto_0
    iput-object p1, p0, Lcom/reandroid/archive/block/LengthPrefixedBlock;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 37
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public getDataSize()J
    .locals 2

    .line 40
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedBlock;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 41
    instance-of v0, p0, Lcom/reandroid/arsc/item/LongItem;

    if-eqz v0, :cond_0

    .line 42
    check-cast p0, Lcom/reandroid/arsc/item/LongItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getLong()J

    move-result-wide v0

    return-wide v0

    .line 44
    :cond_0
    check-cast p0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/reandroid/archive/block/LengthPrefixedBlock;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 60
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->getDataSize()J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_1

    .line 63
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->onSizeLoaded(I)V

    return-void

    .line 66
    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->onSizeLoaded(I)V

    .line 67
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v3

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    .line 69
    :goto_0
    array-length v4, p0

    if-ge v2, v4, :cond_3

    .line 70
    aget-object v4, p0, v2

    if-eq v4, v0, :cond_2

    .line 74
    invoke-virtual {v4, v3}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 76
    :cond_3
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 2

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->countBytes()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/archive/block/LengthPrefixedBlock;->numberBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v1}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-long v0, v0

    .line 83
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LengthPrefixedBlock;->setDataSize(J)V

    return-void
.end method

.method protected onSizeLoaded(I)V
    .locals 0

    return-void
.end method

.method public setDataSize(J)V
    .locals 1

    .line 47
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedBlock;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 48
    instance-of v0, p0, Lcom/reandroid/arsc/item/LongItem;

    if-eqz v0, :cond_0

    .line 49
    check-cast p0, Lcom/reandroid/arsc/item/LongItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/item/LongItem;->set(J)V

    return-void

    .line 51
    :cond_0
    check-cast p0, Lcom/reandroid/arsc/item/IntegerItem;

    long-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedBlock;->numberBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
