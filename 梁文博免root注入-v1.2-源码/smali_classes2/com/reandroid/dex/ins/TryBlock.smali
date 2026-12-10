.class public Lcom/reandroid/dex/ins/TryBlock;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/program/InstructionLabelSet;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/FixedDexContainerWithTool;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/ins/TryItem;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/ins/TryItem;",
        ">;",
        "Lcom/reandroid/dex/program/InstructionLabelSet;",
        "Lcom/reandroid/dex/common/IdUsageIterator;"
    }
.end annotation


# static fields
.field private static final INDEX_itemArray:I = 0x3

.field private static final INDEX_itemsCount:I = 0x1

.field private static final INDEX_offsetArray:I = 0x0

.field private static final INDEX_positionAlign:I = 0x4

.field private static final INDEX_unknownBytes:I = 0x2


# instance fields
.field private final codeItem:Lcom/reandroid/dex/data/CodeItem;

.field private handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

.field private positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

.field private tryItemArray:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/ins/TryItem;",
            ">;"
        }
    .end annotation
.end field

.field private tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

.field private unknownBytes:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/data/CodeItem;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    iput-object p1, p0, Lcom/reandroid/dex/ins/TryBlock;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    return-void
.end method

.method private add(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    iget-object p1, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->ensureSize(I)V

    :cond_0
    return-void
.end method

.method private clear()V
    .locals 3

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setIndex(I)V

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/base/Ule128Item;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/Ule128Item;->setIndex(I)V

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/container/BlockList;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->setIndex(I)V

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/base/DexPositionAlign;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/DexPositionAlign;->setIndex(I)V

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getCodeItem()Lcom/reandroid/dex/data/CodeItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    return-object p0
.end method

.method private initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/CodeItem;->getTryCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    return-object p0
.end method

.method private initTryItemArray()V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private initialize()V
    .locals 2

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initTryItemArray()V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {v0}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$getTriesForAddress$0(ILcom/reandroid/dex/ins/TryItem;)Z
    .locals 0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/TryItem;->hasExceptionHandlersForAddress(I)Z

    move-result p0

    return p0
.end method

.method private readUnknownBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getMinStart()I

    move-result v0

    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->countBytes()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setUnknownBytes(I)V

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method private setUnknownBytes(I)V
    .locals 2

    if-lez p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/item/ByteArray;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/ByteArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/ByteArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/item/ByteArray;->setIndex(I)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    :cond_2
    return-void
.end method

.method private updateHandlerOffsets()V
    .locals 7

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_1

    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v6

    check-cast v6, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v6}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v6

    if-nez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v5}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->countBytes()I

    move-result v0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setSize(I)V

    :goto_1
    if-ge v3, v2, :cond_2

    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/HandlerOffset;

    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/container/BlockList;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v5, v4}, Lcom/reandroid/dex/ins/HandlerOffset;->setOffset(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method


# virtual methods
.method public combineTries()Z
    .locals 7

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v4

    if-nez v4, :cond_2

    add-int/lit8 v4, v1, 0x1

    :goto_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-virtual {v0, v4}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v3, v5}, Lcom/reandroid/dex/ins/TryItem;->combineWith(Lcom/reandroid/dex/ins/TryItem;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Lcom/reandroid/dex/ins/TryItem;->removeSelf()V

    const/4 v2, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_4
    return v2
.end method

.method public compactSimilarCatches()Z
    .locals 7

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_3

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v4}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v5

    if-nez v5, :cond_2

    add-int/lit8 v5, v1, 0x1

    :goto_1
    if-ge v5, v2, :cond_2

    invoke-virtual {v0, v5}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v6

    check-cast v6, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v4, v6}, Lcom/reandroid/dex/ins/TryItem;->compactWith(Lcom/reandroid/dex/ins/TryItem;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_4
    return v3
.end method

.method public createNext()Lcom/reandroid/dex/ins/TryItem;
    .locals 1

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initialize()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->newInstance()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->add(Lcom/reandroid/dex/ins/TryItem;)V

    return-object v0
.end method

.method public createNextCopy(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/TryBlock;->add(Lcom/reandroid/dex/ins/TryItem;)V

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_2

    check-cast p1, Lcom/reandroid/dex/ins/TryBlock;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result p0

    return p0

    :cond_1
    iget-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    iget-object v3, p1, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    iget-object p1, p1, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public flattenCompactCatches()Z
    .locals 5

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v4}, Lcom/reandroid/dex/ins/TryItem;->flatten()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_3
    return v3
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->createNext()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryItem;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;)V

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->updateHandlerOffsets()V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/TryItem;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/CodeItem;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    return-object p0
.end method

.method public getLabels()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/utils/collection/ExpandIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ExpandIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    return-object p0
.end method

.method public getTriesForAddress(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/TryItem;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/ins/TryBlock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/ins/TryBlock$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getTryItemCount()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCount()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    const/16 v1, 0x1f

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    mul-int/2addr v0, v1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_1
    return v0
.end method

.method public isEmpty()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isNull()Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/TryItem;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/TryBlock;)V
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setNull(Z)V

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryBlock;->getTryItemCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/TryBlock;->get(I)Lcom/reandroid/dex/ins/TryItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/TryItem;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    if-eq v2, v3, :cond_1

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/TryBlock;->get(I)Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->newInstance()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    :goto_1
    invoke-direct {p0, v3}, Lcom/reandroid/dex/ins/TryBlock;->add(Lcom/reandroid/dex/ins/TryItem;)V

    invoke-virtual {v3, v2}, Lcom/reandroid/dex/ins/TryItem;->merge(Lcom/reandroid/dex/ins/TryItem;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->updateHandlerOffsets()V

    return-void
.end method

.method public moveTo(Lcom/reandroid/dex/ins/TryItem;I)V
    .locals 2

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v1

    if-eq v1, p2, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->newInstance()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/ins/TryItem;
    .locals 1

    new-instance v0, Lcom/reandroid/dex/ins/TryItem;

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/TryItem;-><init>(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V

    return-object v0
.end method

.method public bridge synthetic newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryBlock;->newInstanceAt(I)Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    return-object p0
.end method

.method public newInstanceAt(I)Lcom/reandroid/dex/ins/TryItem;
    .locals 3

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object p0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    new-instance p1, Lcom/reandroid/dex/ins/TryItem;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/ins/TryItem;-><init>(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V

    return-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getOffset(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    if-ge v1, p1, :cond_1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/ins/TryItem;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :cond_2
    :goto_0
    if-nez p1, :cond_3

    new-instance p1, Lcom/reandroid/dex/ins/TryItem;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/ins/TryItem;-><init>(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V

    :cond_3
    return-object p1
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/CodeItem;->getTryCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setNull(Z)V

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/TryBlock;->readUnknownBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/DexPositionAlign;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 2

    invoke-super {p0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->onRefreshed()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    new-instance v1, Lcom/reandroid/dex/ins/TryBlock$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/TryBlock$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->updateHandlerOffsets()V

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setNull(Z)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/base/DexPositionAlign;->align(Lcom/reandroid/arsc/base/Block;)I

    return-void
.end method

.method public onRemove()V
    .locals 6

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->getCount()I

    move-result v3

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v5}, Lcom/reandroid/dex/ins/TryItem;->onRemove()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setSize(I)V

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    if-eqz v0, :cond_3

    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    :cond_3
    return-void
.end method

.method public remove(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->onRemove()V

    :cond_0
    return-void
.end method

.method public setNull(Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->clear()V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initialize()V

    return-void
.end method

.method public splitTryHandlers()Z
    .locals 4

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->flattenCompactCatches()Z

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->splitHandlers()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_3
    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "NULL"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tryItems = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->countBytes()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/dex/ins/TryBlock$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/ins/TryBlock$1;-><init>(Lcom/reandroid/dex/ins/TryBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryItem;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
