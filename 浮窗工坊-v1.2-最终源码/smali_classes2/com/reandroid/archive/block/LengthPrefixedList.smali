.class public abstract Lcom/reandroid/archive/block/LengthPrefixedList;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "LengthPrefixedList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockCreator;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/arsc/base/BlockCreator<",
        "TT;>;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final bottomContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/SingleBlockContainer<",
            "Lcom/reandroid/arsc/base/Block;",
            ">;"
        }
    .end annotation
.end field

.field private final elements:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final numberBlock:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(Z)V
    .locals 3

    const/4 v0, 0x3

    .line 38
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    if-eqz p1, :cond_0

    .line 41
    new-instance p1, Lcom/reandroid/arsc/item/LongItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/LongItem;-><init>()V

    goto :goto_0

    .line 43
    :cond_0
    new-instance p1, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {p1}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 45
    :goto_0
    iput-object p1, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 46
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    .line 47
    new-instance v1, Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-direct {v1}, Lcom/reandroid/arsc/container/SingleBlockContainer;-><init>()V

    iput-object v1, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->bottomContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    const/4 v2, 0x0

    .line 48
    invoke-virtual {p0, v2, p1}, Lcom/reandroid/archive/block/LengthPrefixedList;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/archive/block/LengthPrefixedList;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x2

    .line 50
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/archive/block/LengthPrefixedList;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private readElements(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->bottomContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->countBytes()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    .line 104
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v1

    if-le v1, v0, :cond_1

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v1

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedList;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    .line 107
    invoke-virtual {p0, v2}, Lcom/reandroid/archive/block/LengthPrefixedList;->add(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    .line 108
    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 109
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v2

    if-ne v1, v2, :cond_0

    :cond_1
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/arsc/base/Block;)Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .line 78
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-object p1
.end method

.method public getBottomBlock()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->bottomContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SingleBlockContainer;->getItem()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method

.method public getDataSize()J
    .locals 2

    .line 53
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 54
    instance-of v0, p0, Lcom/reandroid/arsc/item/LongItem;

    if-eqz v0, :cond_0

    .line 55
    check-cast p0, Lcom/reandroid/arsc/item/LongItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/LongItem;->getLong()J

    move-result-wide v0

    return-wide v0

    .line 57
    :cond_0
    check-cast p0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/IntegerItem;->get()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getElements()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getChildes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 72
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->numberBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedList;->getDataSize()J

    move-result-wide v0

    long-to-int v0, v0

    if-gtz v0, :cond_1

    :cond_0
    return-void

    .line 97
    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v1

    .line 98
    invoke-direct {p0, v1}, Lcom/reandroid/archive/block/LengthPrefixedList;->readElements(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 99
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->bottomContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/SingleBlockContainer;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 100
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 2

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedList;->countBytes()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->numberBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v1}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-long v0, v0

    .line 117
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/LengthPrefixedList;->setDataSize(J)V

    return-void
.end method

.method public remove(Lcom/reandroid/arsc/base/Block;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 82
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0
.end method

.method public setBottomBlock(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->bottomContainer:Lcom/reandroid/arsc/container/SingleBlockContainer;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/SingleBlockContainer;->setItem(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public setDataSize(J)V
    .locals 1

    .line 60
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->numberBlock:Lcom/reandroid/arsc/base/Block;

    .line 61
    instance-of v0, p0, Lcom/reandroid/arsc/item/LongItem;

    if-eqz v0, :cond_0

    .line 62
    check-cast p0, Lcom/reandroid/arsc/item/LongItem;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/item/LongItem;->set(J)V

    return-void

    .line 64
    :cond_0
    check-cast p0, Lcom/reandroid/arsc/item/IntegerItem;

    long-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "TT;>;)V"
        }
    .end annotation

    .line 85
    iget-object p0, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->elements:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/archive/block/LengthPrefixedList;->numberBlock:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/LengthPrefixedList;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
