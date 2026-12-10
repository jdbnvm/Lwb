.class public Lcom/reandroid/arsc/chunk/LibraryBlock;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "LibraryBlock.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/LibraryHeader;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/value/LibraryInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private final mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    new-instance v0, Lcom/reandroid/arsc/header/LibraryHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/LibraryHeader;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/LibraryHeader;

    .line 29
    new-instance v1, Lcom/reandroid/arsc/array/LibraryInfoArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/LibraryHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/array/LibraryInfoArray;-><init>(Lcom/reandroid/arsc/item/IntegerItem;)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    .line 31
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public addLibraryInfo(Lcom/reandroid/arsc/chunk/LibraryBlock;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->listItems()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/LibraryInfo;

    .line 48
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->addLibraryInfo(Lcom/reandroid/arsc/value/LibraryInfo;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addLibraryInfo(Lcom/reandroid/arsc/value/LibraryInfo;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/header/LibraryHeader;

    invoke-virtual {p1}, Lcom/reandroid/arsc/header/LibraryHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object p1

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public containsLibraryInfo(Ljava/lang/String;)Z
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 38
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->containsLibraryInfo(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/LibraryInfo;",
            ">;"
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/LibraryBlock;)V
    .locals 0

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getLibraryInfoArray()Lcom/reandroid/arsc/array/LibraryInfoArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->merge(Lcom/reandroid/arsc/array/LibraryInfoArray;)V

    :cond_0
    return-void
.end method

.method public newLibraryInfo()Lcom/reandroid/arsc/value/LibraryInfo;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/LibraryInfo;

    return-object p0
.end method

.method protected onChunkRefreshed()V
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/LibraryHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/LibraryHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public setLibraryCount(I)V
    .locals 1

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/LibraryBlock;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/LibraryHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/LibraryHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    .line 77
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/LibraryInfoArray;->setSize(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/LibraryBlock;->mLibraryInfoArray:Lcom/reandroid/arsc/array/LibraryInfoArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/LibraryInfoArray;->size()I

    move-result p0

    return p0
.end method
