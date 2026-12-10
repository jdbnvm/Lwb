.class public Lcom/reandroid/arsc/chunk/StagedAlias;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "StagedAlias.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/StagedAliasHeader;",
        ">;"
    }
.end annotation


# instance fields
.field private final stagedAliasEntryArray:Lcom/reandroid/arsc/array/StagedAliasEntryArray;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    new-instance v0, Lcom/reandroid/arsc/header/StagedAliasHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/StagedAliasHeader;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/StagedAliasHeader;

    .line 30
    new-instance v1, Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StagedAliasHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;-><init>(Lcom/reandroid/arsc/item/IntegerItem;)V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/StagedAlias;->stagedAliasEntryArray:Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    .line 31
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/StagedAlias;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public static mergeAll(Ljava/util/Collection;)Lcom/reandroid/arsc/chunk/StagedAlias;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/arsc/chunk/StagedAlias;",
            ">;)",
            "Lcom/reandroid/arsc/chunk/StagedAlias;"
        }
    .end annotation

    .line 70
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 73
    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/StagedAlias;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/StagedAlias;-><init>()V

    .line 74
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/StagedAlias;

    .line 75
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/StagedAlias;->isNull()Z

    move-result v3

    if-nez v3, :cond_1

    .line 78
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/StagedAlias;->merge(Lcom/reandroid/arsc/chunk/StagedAlias;)V

    goto :goto_0

    .line 80
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/StagedAlias;->isNull()Z

    move-result p0

    if-nez p0, :cond_3

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/StagedAlias;->refresh()V

    return-object v0

    :cond_3
    return-object v1
.end method


# virtual methods
.method public getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/StagedAlias;->stagedAliasEntryArray:Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    return-object p0
.end method

.method public getStagedAliasEntryCount()I
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->size()I

    move-result p0

    return p0
.end method

.method public isNull()Z
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryCount()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public listStagedAliasEntry()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/reandroid/arsc/value/StagedAliasEntry;",
            ">;"
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->listItems()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/chunk/StagedAlias;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object p0

    .line 41
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/StagedAlias;->listStagedAliasEntry()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/StagedAliasEntry;

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->contains(Lcom/reandroid/arsc/value/StagedAliasEntry;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 43
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->add(Lcom/reandroid/arsc/base/Block;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/StagedAliasHeader;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StagedAliasHeader;->getCountItem()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryCount()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/item/IntegerItem;->set(I)V

    return-void
.end method

.method public searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryArray()Lcom/reandroid/arsc/array/StagedAliasEntryArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/array/StagedAliasEntryArray;->searchByStagedResId(I)Lcom/reandroid/arsc/value/StagedAliasEntry;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/StagedAlias;->getStagedAliasEntryCount()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
