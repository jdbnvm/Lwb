.class Lcom/reandroid/dex/ins/TryItem$Compact;
.super Lcom/reandroid/dex/ins/TryItem;
.source "TryItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/TryItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Compact"
.end annotation


# instance fields
.field private final tryItem:Lcom/reandroid/dex/ins/TryItem;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 1

    const/4 v0, 0x0

    .line 523
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/TryItem;-><init>(Lcom/reandroid/dex/ins/TryItem$1;)V

    .line 524
    iput-object p1, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    return-void
.end method

.method static synthetic lambda$getCatchTypedHandlers$0(Lcom/reandroid/dex/ins/TryItem;Lcom/reandroid/dex/ins/CatchTypedHandler;)Lcom/reandroid/dex/ins/CatchTypedHandler;
    .locals 0

    .line 569
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->newCompact(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public compactWith(Lcom/reandroid/dex/ins/TryItem;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public countBytes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public flatten()Z
    .locals 3

    .line 547
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem$Compact;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 550
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getIndex()I

    move-result v1

    .line 551
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryBlock;->createNext()Lcom/reandroid/dex/ins/TryItem;

    move-result-object v2

    .line 552
    invoke-virtual {v2, p0}, Lcom/reandroid/dex/ins/TryItem;->merge(Lcom/reandroid/dex/ins/TryItem;)V

    .line 553
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/TryBlock;->remove(Lcom/reandroid/dex/ins/TryItem;)V

    .line 554
    invoke-virtual {v0, v2, v1}, Lcom/reandroid/dex/ins/TryBlock;->moveTo(Lcom/reandroid/dex/ins/TryItem;I)V

    .line 555
    invoke-virtual {v2}, Lcom/reandroid/dex/ins/TryItem;->refresh()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getBytes()[B
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;
    .locals 1

    .line 586
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 588
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/CatchAllHandler;->newCompact(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public getCatchTypedHandler(I)Lcom/reandroid/dex/ins/CatchTypedHandler;
    .locals 0

    .line 573
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandler(I)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->newCompact(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/CatchTypedHandler;

    move-result-object p0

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

    .line 578
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object p0

    return-object p0
.end method

.method getCatchTypedHandlers()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/CatchTypedHandler;",
            ">;"
        }
    .end annotation

    .line 566
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem$Compact;->getCatchTypedHandlerBlockList()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    .line 567
    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 569
    new-instance v1, Lcom/reandroid/dex/ins/TryItem$Compact$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/ins/TryItem$Compact$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/ins/TryItem;)V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method getHandlerOffsetArray()Lcom/reandroid/dex/ins/HandlerOffsetArray;
    .locals 0

    .line 562
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getHandlerOffsetArray()Lcom/reandroid/dex/ins/HandlerOffsetArray;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateCatchAll()Lcom/reandroid/dex/ins/CatchAllHandler;
    .locals 1

    .line 595
    iget-object v0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/TryItem;->getOrCreateCatchAll()Lcom/reandroid/dex/ins/CatchAllHandler;

    .line 596
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem$Compact;->getCatchAllHandler()Lcom/reandroid/dex/ins/CatchAllHandler;

    move-result-object p0

    return-object p0
.end method

.method getTryBlock()Lcom/reandroid/dex/ins/TryBlock;
    .locals 0

    .line 533
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryBlock()Lcom/reandroid/dex/ins/TryBlock;

    move-result-object p0

    return-object p0
.end method

.method getTryItem()Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    .line 582
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->getTryItem()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 632
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-super {p0}, Lcom/reandroid/dex/ins/TryItem;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isCompact()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method mergeHandler(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    return-void
.end method

.method mergeHandlers(Lcom/reandroid/dex/ins/TryItem;)V
    .locals 0

    return-void
.end method

.method newCompact()Lcom/reandroid/dex/ins/TryItem;
    .locals 0

    .line 538
    iget-object p0, p0, Lcom/reandroid/dex/ins/TryItem$Compact;->tryItem:Lcom/reandroid/dex/ins/TryItem;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem;->newCompact()Lcom/reandroid/dex/ins/TryItem;

    move-result-object p0

    return-object p0
.end method

.method protected onPreRefresh()V
    .locals 0

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 637
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/TryItem$Compact;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-nez v0, :cond_0

    .line 638
    const-string p0, "NULL"

    return-object p0

    .line 640
    :cond_0
    invoke-super {p0}, Lcom/reandroid/dex/ins/TryItem;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateCount()V
    .locals 0

    return-void
.end method
