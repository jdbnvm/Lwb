.class public Lcom/reandroid/dex/ins/TryItem;
.super Lcom/reandroid/dex/data/FixedDexContainerWithTool;
.source "TryItem.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/common/IdUsageIterator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/ins/TryItem$Compact;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/FixedDexContainerWithTool;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/program/InstructionLabel;",
        ">;",
        "Lcom/reandroid/dex/common/IdUsageIterator;"
    }
.end annotation


# instance fields
.field private catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

.field private final catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/ins/CatchTypedHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

.field final handlersCount:Lcom/reandroid/dex/base/Sle128Item;

.field private mHandlerOffset:Lcom/reandroid/dex/ins/HandlerOffset;


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    .line 66
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->handlersCount:Lcom/reandroid/dex/base/Sle128Item;

    .line 67
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/ins/HandlerOffsetArray;)V
    .locals 2

    const/4 v0, 0x3

    .line 53
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;-><init>(I)V

    .line 55
    iput-object p1, p0, Lcom/reandroid/dex/ins/TryItem;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    .line 56
    new-instance p1, Lcom/reandroid/dex/base/Sle128Item;

    invoke-direct {p1}, Lcom/reandroid/dex/base/Sle128Item;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/ins/TryItem;->handlersCount:Lcom/reandroid/dex/base/Sle128Item;

    .line 57
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    const/4 v1, 0x0

    .line 59
    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/ins/TryItem;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 60
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/ins/TryItem;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/reandroid/dex/ins/TryItem$1;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryItem;-><init>()V

    return-void
.end method

.method private equalsOffsetAndCodeUnit(Lcom/reandroid/dex/ins/TryItem;)Z
    .locals 3

    const/4 v0, 0x0

    if-eq p1, p0, :cond_1

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v1

    if-nez v1, :cond_1

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    if-eq v1, v2, :cond_0

    return v0

    .line 167
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    .line 168
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p1

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getStartAddress()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffset;->getStartAddress()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getCatchCodeUnit()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffset;->getCatchCodeUnit()I

    move-result p1

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private initCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;
    .locals 2

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    if-nez v0, :cond_0

    .line 301
    new-instance v0, Lcom/reandroid/dex/ins/CatchAllHandler;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/CatchAllHandler;-><init>()V

    const/4 v1, 0x2

    .line 302
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/TryItem;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 303
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    :cond_0
    return-object v0
.end method

.method private isSimilarTo(Lcom/reandroid/dex/ins/TryItem;)Z
    .locals 5

    const/4 v0, 0x0

    if-eq p1, p0, :cond_5

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->isCompact()Z

    move-result v1

    if-nez v1, :cond_5

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    if-eq v1, v2, :cond_0

    return v0

    .line 104
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v1

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v2

    .line 103
    invoke-static {v1, v2}, Lcom/reandroid/dex/ins/ExceptionHandler;->areSimilar(Lcom/reandroid/dex/ins/ExceptionHandler;Lcom/reandroid/dex/ins/ExceptionHandler;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 108
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlersCount()I

    move-result v1

    .line 109
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlersCount()I

    move-result v2

    if-eq v1, v2, :cond_2

    return v0

    :cond_2
    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_4

    .line 113
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandler(I)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object v3

    .line 114
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandler(I)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object v4

    .line 113
    invoke-static {v3, v4}, Lcom/reandroid/dex/ins/ExceptionHandler;->areSimilar(Lcom/reandroid/dex/ins/ExceptionHandler;Lcom/reandroid/dex/ins/ExceptionHandler;)Z

    move-result v3

    if-nez v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    return v0
.end method

.method static synthetic lambda$getExceptionHandlersForAddress$0(ILcom/reandroid/dex/ins/ExceptionHandler;)Z
    .locals 0

    .line 230
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isAddressBounded(I)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getExceptionHandlersForCatchAddress$1(ILcom/reandroid/dex/ins/ExceptionHandler;)Z
    .locals 0

    .line 234
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result p1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private transferHandlerToNewTryItem(Lcom/reandroid/dex/ins/ExceptionHandler;I)I
    .locals 2

    if-nez p1, :cond_0

    return p2

    .line 141
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryBlock;->createNext()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v1

    .line 143
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/ins/TryItem;->mergeOffset(Lcom/reandroid/dex/ins/TryItem;)V

    .line 144
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/TryItem;->mergeHandler(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    .line 145
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->remove(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    .line 146
    invoke-virtual {v0, v1, p2}, Lcom/reandroid/dex/ins/TryBlock;->moveTo(Lcom/reandroid/dex/ins/TryItem;I)V

    .line 147
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/TryItem;->refresh()V

    add-int/lit8 p2, p2, 0x1

    return p2
.end method


# virtual methods
.method public combineWith(Lcom/reandroid/dex/ins/TryItem;)Z
    .locals 1

    .line 151
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->equalsOffsetAndCodeUnit(Lcom/reandroid/dex/ins/TryItem;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p1

    .line 155
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 156
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/ExceptionHandler;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryItem;->mergeHandler(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public compactWith(Lcom/reandroid/dex/ins/TryItem;)Z
    .locals 2

    .line 85
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->isSimilarTo(Lcom/reandroid/dex/ins/TryItem;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 88
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v1

    .line 90
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/ins/TryBlock;->createNextCopy(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    .line 91
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->merge(Lcom/reandroid/dex/ins/TryItem;)V

    .line 92
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/TryBlock;->remove(Lcom/reandroid/dex/ins/TryItem;)V

    .line 93
    invoke-virtual {v1, p0, v0}, Lcom/reandroid/dex/ins/TryBlock;->moveTo(Lcom/reandroid/dex/ins/TryItem;I)V

    const/4 p0, 0x1

    return p0
.end method

.method public createNext()Lcom/reandroid/dex/ins/CatchTypedHandler;
    .locals 2

    .line 409
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    .line 410
    new-instance v1, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/CatchTypedHandler;-><init>()V

    .line 411
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 412
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->updateCount()V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 491
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 494
    check-cast p1, Lcom/reandroid/dex/ins/TryItem;

    .line 495
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v2

    .line 496
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v3

    .line 495
    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 497
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public flatten()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;)V
    .locals 6

    .line 449
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getStartAddress()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryItem;->setStartAddress(I)V

    .line 450
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchSet()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    .line 452
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v1

    .line 453
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 455
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;

    .line 456
    new-instance v5, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-direct {v5}, Lcom/reandroid/dex/ins/CatchTypedHandler;-><init>()V

    .line 457
    invoke-virtual {v1, v5}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 458
    invoke-virtual {v5, v4}, Lcom/reandroid/dex/ins/CatchTypedHandler;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 460
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliCodeTryItem;->getCatchAll()Lcom/reandroid/dex/smali/model/SmaliCodeCatchAll;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 462
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryItem;->initCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    .line 463
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/CatchAllHandler;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)V

    .line 465
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->updateCount()V

    return-void
.end method

.method public getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;
    .locals 0

    .line 288
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    return-object p0
.end method

.method public getCatchCodeUnit()I
    .locals 0

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getCatchCodeUnit()I

    move-result p0

    return p0
.end method

.method public getCatchTypedHandler(I)Lcom/reandroid/dex/ins/CatchTypedHandler;
    .locals 0

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/CatchTypedHandler;

    return-object p0
.end method

.method getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/ins/CatchTypedHandler;",
            ">;"
        }
    .end annotation

    .line 185
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    return-object p0
.end method

.method getCatchTypedHandlers()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/CatchTypedHandler;",
            ">;"
        }
    .end annotation

    .line 188
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getCatchTypedHandlersCount()I
    .locals 0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public getExceptionHandler(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 2

    .line 245
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    .line 246
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 247
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/ExceptionHandler;

    .line 248
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->traps(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getExceptionHandler(Lcom/reandroid/dex/key/TypeKey;I)Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 2

    .line 255
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    .line 256
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 257
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/ExceptionHandler;

    .line 258
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->traps(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/ins/ExceptionHandler;->isAddressBounded(I)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getExceptionHandlers()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/ExceptionHandler;",
            ">;"
        }
    .end annotation

    .line 237
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v0

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 240
    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 242
    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/CombiningIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlers()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    return-object v1
.end method

.method public getExceptionHandlersForAddress(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/ExceptionHandler;",
            ">;"
        }
    .end annotation

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getExceptionHandlersForCatchAddress(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/ExceptionHandler;",
            ">;"
        }
    .end annotation

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;
    .locals 2

    .line 173
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->mHandlerOffset:Lcom/reandroid/dex/ins/HandlerOffset;

    if-nez v0, :cond_0

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffsetArray()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getOrCreate(I)Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object v0

    .line 176
    iput-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->mHandlerOffset:Lcom/reandroid/dex/ins/HandlerOffset;

    .line 177
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/HandlerOffset;->setTryItem(Lcom/reandroid/dex/ins/TryItem;)V

    :cond_0
    return-object v0
.end method

.method getHandlerOffsetArray()Lcom/reandroid/dex/ins/HandlerOffsetArray;
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem;->handlerOffsetArray:Lcom/reandroid/dex/ins/HandlerOffsetArray;

    return-object p0
.end method

.method getInstructionList()Lcom/reandroid/dex/data/InstructionList;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->getInstructionList()Lcom/reandroid/dex/data/InstructionList;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateCatchAll()Lcom/reandroid/dex/ins/CatchAllHandler;
    .locals 1

    .line 291
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    if-nez v0, :cond_0

    .line 293
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryItem;->initCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    .line 294
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getStartAddress()I
    .locals 0

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/HandlerOffset;->getStartAddress()I

    move-result p0

    return p0
.end method

.method getTryBlock()Lcom/reandroid/dex/ins/TryBlock;
    .locals 1

    .line 77
    const-class v0, Lcom/reandroid/dex/ins/TryBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/TryItem;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/TryBlock;

    return-object p0
.end method

.method getTryItem()Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    return-object p0
.end method

.method public hasCatchAllHandler()Z
    .locals 0

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasExceptionHandlersForAddress(I)Z
    .locals 0

    .line 226
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlersForAddress(I)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public hasMultipleHandlers()Z
    .locals 3

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlersCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    if-eqz p0, :cond_0

    return v2

    :cond_0
    return v1

    :cond_1
    if-eqz v0, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public hashCode()I
    .locals 1

    .line 502
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    .line 503
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    .line 502
    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isCompact()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    if-nez v0, :cond_0

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlersCount()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isRemoved()Z
    .locals 2

    .line 365
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 368
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 369
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryBlock;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/program/InstructionLabel;",
            ">;"
        }
    .end annotation

    .line 207
    new-instance v0, Lcom/reandroid/utils/collection/ExpandIterator;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ExpandIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public merge(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 0

    .line 405
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->mergeOffset(Lcom/reandroid/dex/ins/TryItem;)V

    .line 406
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->mergeHandlers(Lcom/reandroid/dex/ins/TryItem;)V

    return-void
.end method

.method mergeHandler(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 1

    .line 433
    instance-of v0, p1, Lcom/reandroid/dex/ins/CatchTypedHandler;

    if-eqz v0, :cond_0

    .line 434
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->createNext()Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object p0

    goto :goto_0

    .line 436
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getOrCreateCatchAll()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    .line 438
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    return-void
.end method

.method mergeHandlers(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 6

    .line 416
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    .line 417
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    .line 418
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v2

    .line 419
    invoke-virtual {v2, v1}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 421
    invoke-virtual {v0, v3}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/ins/CatchTypedHandler;

    .line 422
    new-instance v5, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-direct {v5}, Lcom/reandroid/dex/ins/CatchTypedHandler;-><init>()V

    .line 423
    invoke-virtual {v2, v5}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 424
    invoke-virtual {v5, v4}, Lcom/reandroid/dex/ins/CatchTypedHandler;->merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 426
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->hasCatchAllHandler()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 427
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryItem;->initCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/CatchAllHandler;->merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    .line 429
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->updateCount()V

    return-void
.end method

.method mergeOffset(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 1

    .line 442
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p1

    .line 443
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    .line 445
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffset;->getCatchCodeUnit()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/HandlerOffset;->setCatchCodeUnit(I)V

    .line 446
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/HandlerOffset;->getStartAddress()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffset;->setStartAddress(I)V

    return-void
.end method

.method newCompact()Lcom/reandroid/dex/ins/TryItem;
    .locals 1

    .line 81
    new-instance v0, Lcom/reandroid/dex/ins/TryItem$Compact;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/TryItem$Compact;-><init>(Lcom/reandroid/dex/ins/TryItem;)V

    return-object v0
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 2

    .line 345
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 348
    :cond_0
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    .line 349
    instance-of v1, v0, Lcom/reandroid/dex/ins/TryItem$Compact;

    if-eqz v1, :cond_1

    .line 350
    check-cast v0, Lcom/reandroid/dex/ins/TryItem$Compact;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem$Compact;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v0

    if-ne v0, p0, :cond_1

    const/4 p0, 0x1

    .line 352
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 356
    :cond_1
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 318
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffsetArray()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/ins/HandlerOffsetArray;->getItemsStart()I

    move-result v1

    .line 319
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/ins/HandlerOffset;->getOffset()I

    move-result v2

    add-int/2addr v1, v2

    .line 320
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 321
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryItem;->handlersCount:Lcom/reandroid/dex/base/Sle128Item;

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/base/Sle128Item;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 322
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryItem;->handlersCount:Lcom/reandroid/dex/base/Sle128Item;

    invoke-virtual {v1}, Lcom/reandroid/dex/base/Sle128Item;->get()I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_0

    neg-int v1, v1

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 328
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v4

    .line 329
    invoke-virtual {v4, v1}, Lcom/reandroid/arsc/container/BlockList;->ensureCapacity(I)V

    :goto_1
    if-ge v2, v1, :cond_1

    .line 331
    new-instance v5, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-direct {v5}, Lcom/reandroid/dex/ins/CatchTypedHandler;-><init>()V

    .line 332
    invoke-virtual {v4, v5}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 333
    invoke-virtual {v5, p1}, Lcom/reandroid/dex/ins/CatchTypedHandler;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    if-eqz v3, :cond_2

    .line 336
    invoke-direct {p0}, Lcom/reandroid/dex/ins/TryItem;->initCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/CatchAllHandler;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 338
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p0

    if-le v0, p0, :cond_3

    .line 340
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    :cond_3
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 310
    invoke-super {p0}, Lcom/reandroid/dex/data/FixedDexContainerWithTool;->onRefreshed()V

    .line 311
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->updateCount()V

    return-void
.end method

.method public onRemove()V
    .locals 6

    .line 386
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->mHandlerOffset:Lcom/reandroid/dex/ins/HandlerOffset;

    .line 387
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 389
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    .line 391
    invoke-virtual {v1, v4}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/ins/CatchTypedHandler;

    .line 392
    invoke-virtual {v5}, Lcom/reandroid/dex/ins/CatchTypedHandler;->onRemove()V

    .line 393
    invoke-virtual {v5, v2}, Lcom/reandroid/dex/ins/CatchTypedHandler;->setParent(Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 395
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->destroy()V

    .line 397
    :cond_1
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryItem;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/TryItem;->remove(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    if-eqz v0, :cond_2

    .line 399
    iput-object v2, p0, Lcom/reandroid/dex/ins/TryItem;->mHandlerOffset:Lcom/reandroid/dex/ins/HandlerOffset;

    .line 400
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/HandlerOffset;->removeSelf()V

    .line 402
    :cond_2
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/TryItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 375
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    if-ne p1, v0, :cond_0

    .line 376
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->onRemove()V

    const/4 p1, 0x0

    .line 377
    iput-object p1, p0, Lcom/reandroid/dex/ins/TryItem;->catchAllHandler:Lcom/reandroid/dex/ins/CatchAllHandler;

    return-void

    .line 378
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/ins/CatchTypedHandler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    if-eqz v0, :cond_1

    .line 379
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 380
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    .line 381
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->onRemove()V

    :cond_1
    return-void
.end method

.method public removeSelf()V
    .locals 1

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 361
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/TryBlock;->remove(Lcom/reandroid/dex/ins/TryItem;)V

    :cond_0
    return-void
.end method

.method public setCatchCodeUnit(I)V
    .locals 0

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffset;->setCatchCodeUnit(I)V

    return-void
.end method

.method public setStartAddress(I)V
    .locals 0

    .line 268
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffset()Lcom/reandroid/dex/ins/HandlerOffset;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/HandlerOffset;->setStartAddress(I)V

    return-void
.end method

.method public splitHandlers()Z
    .locals 5

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->hasMultipleHandlers()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 127
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlersCount()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    .line 130
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandler(I)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object v4

    .line 131
    invoke-direct {p0, v4, v0}, Lcom/reandroid/dex/ins/TryItem;->transferHandlerToNewTryItem(Lcom/reandroid/dex/ins/ExceptionHandler;I)I

    move-result v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 133
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/reandroid/dex/ins/TryItem;->transferHandlerToNewTryItem(Lcom/reandroid/dex/ins/ExceptionHandler;I)I

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->refresh()V

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 509
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandlers()Ljava/util/Iterator;

    move-result-object p0

    .line 510
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 511
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    .line 512
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 514
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 516
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 220
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandler(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;I)Z
    .locals 0

    .line 223
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/ins/TryItem;->getExceptionHandler(Lcom/reandroid/dex/key/TypeKey;I)Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method updateCount()V
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem;->handlersCount:Lcom/reandroid/dex/base/Sle128Item;

    if-nez v0, :cond_0

    return-void

    .line 198
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/ins/TryItem;->catchTypedHandlerList:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->hasCatchAllHandler()Z

    move-result p0

    if-eqz p0, :cond_1

    neg-int v1, v1

    .line 202
    :cond_1
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/Sle128Item;->set(I)V

    return-void
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 482
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlers()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/TryItem$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 470
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlers()Ljava/util/Iterator;

    move-result-object p0

    .line 471
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 472
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 473
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
