.class public Lcom/reandroid/dex/ins/TryBlock;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;
.source "TryBlock.java"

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

    .line 53
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    .line 54
    iput-object p1, p0, Lcom/reandroid/dex/ins/TryBlock;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    return-void
.end method

.method private add(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 88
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

    .line 195
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 197
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setIndex(I)V

    .line 198
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    if-eqz v0, :cond_1

    .line 201
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/base/Ule128Item;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 202
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/Ule128Item;->setIndex(I)V

    .line 203
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    .line 205
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_2

    .line 206
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    .line 207
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/container/BlockList;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 208
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->setIndex(I)V

    .line 209
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    .line 211
    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    if-eqz v0, :cond_3

    .line 212
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/base/DexPositionAlign;->setParent(Lcom/reandroid/arsc/base/Block;)V

    .line 213
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/DexPositionAlign;->setIndex(I)V

    .line 214
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    :cond_3
    const/4 v0, 0x0

    .line 216
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 217
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 218
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 219
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x4

    .line 220
    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private getCodeItem()Lcom/reandroid/dex/data/CodeItem;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->codeItem:Lcom/reandroid/dex/data/CodeItem;

    return-object p0
.end method

.method private initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    if-nez v0, :cond_0

    .line 153
    new-instance v0, Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->getCodeItem()Lcom/reandroid/dex/data/CodeItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/CodeItem;->getTryCountReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    const/4 v1, 0x0

    .line 154
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 156
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    return-object p0
.end method

.method private initTryItemArray()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    return-void

    .line 162
    :cond_0
    new-instance v0, Lcom/reandroid/dex/base/Ule128Item;

    invoke-direct {v0}, Lcom/reandroid/dex/base/Ule128Item;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    const/4 v1, 0x1

    .line 163
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 164
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x3

    .line 165
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private initialize()V
    .locals 2

    .line 187
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    .line 188
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initTryItemArray()V

    .line 189
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    if-nez v0, :cond_0

    .line 190
    new-instance v0, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {v0}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 v1, 0x4

    .line 191
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$getTriesForAddress$0(ILcom/reandroid/dex/ins/TryItem;)Z
    .locals 0

    .line 99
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

    .line 296
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getMinStart()I

    move-result v0

    .line 297
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/Ule128Item;->countBytes()I

    move-result v1

    sub-int/2addr v0, v1

    .line 298
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setUnknownBytes(I)V

    .line 299
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    if-eqz p0, :cond_0

    .line 301
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_0
    return-void
.end method

.method private setUnknownBytes(I)V
    .locals 2

    if-lez p1, :cond_1

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    .line 285
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    if-nez v0, :cond_0

    .line 287
    new-instance v0, Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/item/ByteArray;-><init>(I)V

    .line 288
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    .line 289
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/ByteArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x2

    .line 290
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/ins/TryBlock;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void

    .line 292
    :cond_0
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    return-void

    .line 276
    :cond_1
    iget-object p1, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    .line 278
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/item/ByteArray;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v1, -0x1

    .line 279
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/item/ByteArray;->setIndex(I)V

    const/4 v1, 0x0

    .line 280
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/item/ByteArray;->setSize(I)V

    .line 281
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->unknownBytes:Lcom/reandroid/arsc/item/ByteArray;

    :cond_2
    return-void
.end method

.method private updateHandlerOffsets()V
    .locals 7

    .line 124
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    .line 125
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    .line 129
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_1

    .line 132
    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v6

    check-cast v6, Lcom/reandroid/dex/ins/TryItem;

    .line 133
    invoke-virtual {v6}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v6

    if-nez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 138
    :cond_1
    invoke-virtual {v0, v5}, Lcom/reandroid/dex/base/Ule128Item;->set(I)V

    .line 140
    invoke-virtual {v0}, Lcom/reandroid/dex/base/Ule128Item;->countBytes()I

    move-result v0

    .line 141
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    .line 142
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setSize(I)V

    :goto_1
    if-ge v3, v2, :cond_2

    .line 144
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/TryItem;

    .line 145
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/HandlerOffset;

    .line 146
    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/container/BlockList;->countUpTo(Lcom/reandroid/arsc/base/Block;)I

    move-result v4

    add-int/2addr v4, v0

    .line 148
    invoke-virtual {v5, v4}, Lcom/reandroid/dex/ins/HandlerOffset;->setOffset(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method


# virtual methods
.method public combineTries()Z
    .locals 7

    .line 394
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v2, v1

    .line 399
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 400
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/TryItem;

    .line 401
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v4

    if-nez v4, :cond_2

    add-int/lit8 v4, v1, 0x1

    .line 402
    :goto_1
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 403
    invoke-virtual {v0, v4}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/TryItem;

    .line 404
    invoke-virtual {v3, v5}, Lcom/reandroid/dex/ins/TryItem;->combineWith(Lcom/reandroid/dex/ins/TryItem;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 405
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

    .line 412
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_4
    return v2
.end method

.method public compactSimilarCatches()Z
    .locals 7

    .line 336
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 341
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_3

    .line 343
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/TryItem;

    .line 344
    invoke-virtual {v4}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v5

    if-nez v5, :cond_2

    add-int/lit8 v5, v1, 0x1

    :goto_1
    if-ge v5, v2, :cond_2

    .line 346
    invoke-virtual {v0, v5}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v6

    check-cast v6, Lcom/reandroid/dex/ins/TryItem;

    .line 347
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

    .line 354
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_4
    return v3
.end method

.method public createNext()Lcom/reandroid/dex/ins/TryItem;
    .locals 1

    .line 75
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initialize()V

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->newInstance()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    .line 77
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->add(Lcom/reandroid/dex/ins/TryItem;)V

    return-object v0
.end method

.method public createNextCopy(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    .line 81
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p1

    .line 82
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

    .line 468
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 471
    check-cast p1, Lcom/reandroid/dex/ins/TryBlock;

    .line 472
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 473
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result p0

    return p0

    .line 475
    :cond_1
    iget-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    iget-object v3, p1, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    iget-object p1, p1, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    .line 476
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public flattenCompactCatches()Z
    .locals 5

    .line 359
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 364
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    .line 366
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

    .line 371
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_3
    return v3
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;)V
    .locals 1

    .line 438
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->createNext()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/TryItem;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;)V

    .line 439
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->updateHandlerOffsets()V

    return-void
.end method

.method public get(I)Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 93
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

    .line 58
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

    .line 71
    new-instance v0, Lcom/reandroid/utils/collection/ExpandIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ExpandIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 0

    .line 306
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

    .line 98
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

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCount()I

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 482
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    const/16 v1, 0x1f

    if-eqz v0, :cond_0

    .line 485
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 487
    :goto_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    mul-int/2addr v0, v1

    if-eqz p0, :cond_1

    .line 490
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_1
    return v0
.end method

.method public isEmpty()Z
    .locals 0

    .line 168
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 169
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

    .line 173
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

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 106
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/ins/TryBlock;)V
    .locals 4

    .line 417
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    .line 418
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setNull(Z)V

    if-eqz v0, :cond_0

    return-void

    .line 422
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryBlock;->getTryItemCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 424
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/ins/TryBlock;->get(I)Lcom/reandroid/dex/ins/TryItem;

    move-result-object v2

    .line 425
    invoke-virtual {v2}, Lcom/reandroid/dex/ins/TryItem;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    if-eq v2, v3, :cond_1

    .line 428
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/TryBlock;->get(I)Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    goto :goto_1

    .line 430
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->newInstance()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v3

    .line 432
    :goto_1
    invoke-direct {p0, v3}, Lcom/reandroid/dex/ins/TryBlock;->add(Lcom/reandroid/dex/ins/TryItem;)V

    .line 433
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/ins/TryItem;->merge(Lcom/reandroid/dex/ins/TryItem;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 435
    :cond_2
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->updateHandlerOffsets()V

    return-void
.end method

.method public moveTo(Lcom/reandroid/dex/ins/TryItem;I)V
    .locals 2

    .line 232
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_0

    .line 233
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v1

    if-eq v1, p2, :cond_0

    .line 234
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    .line 235
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->newInstance()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/ins/TryItem;
    .locals 1

    .line 311
    new-instance v0, Lcom/reandroid/dex/ins/TryItem;

    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/TryItem;-><init>(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V

    return-object v0
.end method

.method public bridge synthetic newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 42
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryBlock;->newInstanceAt(I)Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    return-object p0
.end method

.method public newInstanceAt(I)Lcom/reandroid/dex/ins/TryItem;
    .locals 3

    .line 316
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    .line 317
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initHandlersOffset()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object p0

    .line 318
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    .line 319
    new-instance p1, Lcom/reandroid/dex/ins/TryItem;

    invoke-direct {p1, p0}, Lcom/reandroid/dex/ins/TryItem;-><init>(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V

    return-object p1

    .line 321
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getOffset(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    if-ge v1, p1, :cond_1

    .line 324
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/ins/TryItem;

    if-eqz p1, :cond_2

    .line 326
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :cond_2
    :goto_0
    if-nez p1, :cond_3

    .line 330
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

    .line 262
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

    .line 263
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setNull(Z)V

    if-eqz v0, :cond_1

    return-void

    .line 267
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 268
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemsCount:Lcom/reandroid/dex/base/Ule128Item;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/base/Ule128Item;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 269
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/TryBlock;->readUnknownBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 270
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    iget-object v1, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    .line 271
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->readChildes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 272
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/DexPositionAlign;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 2

    .line 110
    invoke-super {p0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->onRefreshed()V

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    .line 115
    new-instance v1, Lcom/reandroid/dex/ins/TryBlock$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/TryBlock$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 116
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->updateHandlerOffsets()V

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 118
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->setNull(Z)V

    return-void

    .line 120
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/base/DexPositionAlign;->align(Lcom/reandroid/arsc/base/Block;)I

    return-void
.end method

.method public onRemove()V
    .locals 6

    .line 239
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 241
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    .line 242
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->getCount()I

    move-result v3

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_0

    .line 244
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/TryItem;

    .line 245
    invoke-virtual {v5}, Lcom/reandroid/dex/ins/TryItem;->onRemove()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 247
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    if-eqz v0, :cond_2

    .line 251
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->setSize(I)V

    .line 252
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    .line 254
    :cond_2
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    if-eqz v0, :cond_3

    .line 256
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryBlock;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    :cond_3
    return-void
.end method

.method public remove(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 0

    .line 224
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    if-eqz p0, :cond_0

    .line 226
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 227
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->onRemove()V

    :cond_0
    return-void
.end method

.method public setNull(Z)V
    .locals 1

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 181
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->clear()V

    return-void

    .line 183
    :cond_1
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryBlock;->initialize()V

    return-void
.end method

.method public splitTryHandlers()Z
    .locals 4

    .line 376
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryBlock;->tryItemArray:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 380
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->flattenCompactCatches()Z

    move v2, v1

    .line 382
    :goto_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 383
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/ins/TryItem;

    .line 384
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/TryItem;->splitHandlers()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v2, :cond_3

    .line 389
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->refresh()V

    :cond_3
    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 497
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 498
    const-string p0, "NULL"

    return-object p0

    .line 500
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

    .line 455
    new-instance v0, Lcom/reandroid/dex/ins/TryBlock$1;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/ins/TryBlock$1;-><init>(Lcom/reandroid/dex/ins/TryBlock;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 444
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 445
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 446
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
