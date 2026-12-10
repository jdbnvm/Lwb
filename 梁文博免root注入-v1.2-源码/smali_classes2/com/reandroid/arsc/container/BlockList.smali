.class public Lcom/reandroid/arsc/container/BlockList;
.super Lcom/reandroid/arsc/base/Block;

# interfaces
.implements Lcom/reandroid/arsc/base/BlockRefresh;
.implements Lcom/reandroid/utils/collection/Swappable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/Block;",
        "Lcom/reandroid/arsc/base/BlockRefresh;",
        "Lcom/reandroid/utils/collection/Swappable;"
    }
.end annotation


# static fields
.field private static final empty_list:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private mCreator:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private mItems:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/container/BlockList$2;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList$2;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/container/BlockList;->empty_list:Lcom/reandroid/arsc/container/BlockList;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/BlockList;-><init>(Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/base/Creator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    iput-object p1, p0, Lcom/reandroid/arsc/container/BlockList;->mCreator:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public static empty()Lcom/reandroid/arsc/container/BlockList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/arsc/base/Block;",
            ">()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "TT1;>;"
        }
    .end annotation

    sget-object v0, Lcom/reandroid/arsc/container/BlockList;->empty_list:Lcom/reandroid/arsc/container/BlockList;

    return-object v0
.end method

.method public static fromJsonArray(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/json/JSONArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/container/BlockList<",
            "+",
            "Lcom/reandroid/json/JSONConvert<",
            "*>;>;",
            "Lcom/reandroid/json/JSONArray;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    :goto_1
    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/json/JSONConvert;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/json/JSONItem;

    invoke-interface {v2, v3}, Lcom/reandroid/json/JSONConvert;->fromJson(Lcom/reandroid/json/JSONItem;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static isImmutableEmpty(Ljava/lang/Object;)Z
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/container/BlockList;->empty_list:Lcom/reandroid/arsc/container/BlockList;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private lockList()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->isImmutableEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/ArrayCollection;->empty()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private remove(IZ)Lcom/reandroid/arsc/base/Block;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/base/Block;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(I)Z

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-object v0
.end method

.method private skipIndividualCounting(Lcom/reandroid/arsc/base/BlockCounter;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    instance-of v0, p1, Lcom/reandroid/arsc/base/BlockLocator;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    iget-object p1, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-nez p1, :cond_2

    return v1

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->hasSimilarEntries()Z

    move-result v0

    if-nez v0, :cond_3

    return v2

    :cond_3
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    if-eq p0, p1, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method private toIndexArray(Ljava/util/Collection;)[I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)[I"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v1, v0, [I

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    check-cast v4, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v4}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v5

    if-ltz v5, :cond_0

    if-ge v5, v2, :cond_0

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    if-ne v4, v6, :cond_0

    aput v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ge v3, v0, :cond_2

    const/4 p0, -0x1

    aput p0, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-object v1
.end method

.method public static toJsonArray(Lcom/reandroid/arsc/container/BlockList;)Lcom/reandroid/json/JSONArray;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/container/BlockList<",
            "+",
            "Lcom/reandroid/json/JSONConvert<",
            "*>;>;)",
            "Lcom/reandroid/json/JSONArray;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1, v0}, Lcom/reandroid/json/JSONArray;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/json/JSONConvert;

    invoke-interface {v3}, Lcom/reandroid/json/JSONConvert;->toJson()Lcom/reandroid/json/JSONItem;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/reandroid/json/JSONArray;->put(ILjava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private unlockList()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->isImmutableEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->updateCreator()V

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->setMonitor(Lcom/reandroid/utils/collection/ArrayCollection$Monitor;)V

    return-void
.end method

.method private updateCreator()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->setInitializer(Lcom/reandroid/utils/collection/ArrayCollection$Initializer;)V

    return-void

    :cond_0
    new-instance v1, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/arsc/base/Creator;)V

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->setInitializer(Lcom/reandroid/utils/collection/ArrayCollection$Initializer;)V

    return-void
.end method

.method private updateIndex()Z
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(I)Z

    move-result p0

    return p0
.end method

.method private updateIndex(I)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(II)Z

    move-result p0

    return p0
.end method

.method private updateIndex(II)Z
    .locals 5

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, v0

    :cond_0
    if-le p1, p2, :cond_1

    move v4, p2

    move p2, p1

    move p1, v4

    :cond_1
    const/4 v1, 0x1

    add-int/2addr p2, v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    if-le p2, v2, :cond_2

    move p2, v2

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getChildes()Ljava/util/List;

    move-result-object p0

    :goto_0
    if-ge p1, p2, :cond_4

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v2}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v3

    if-eq v3, p1, :cond_3

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    move v0, v1

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method


# virtual methods
.method public add(ILcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->add(ILjava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(I)Z

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method public add(Lcom/reandroid/arsc/base/Block;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return p1
.end method

.method public addAll(I[Lcom/reandroid/arsc/base/Block;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[TT;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    array-length v0, p2

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(I[Ljava/lang/Object;)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p2, v1

    if-eqz v2, :cond_2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {v2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 p1, p1, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(I)Z

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method public arrayIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public clearChildes()V
    .locals 5

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-direct {p0, v4, v2}, Lcom/reandroid/arsc/container/BlockList;->remove(IZ)Lcom/reandroid/arsc/base/Block;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->lockList()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return-void
.end method

.method public clonedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public clonedIterator(I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/container/BlockList;->clonedIterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public clonedIterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsExact(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public countBytes()I
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->hasSimilarEntries()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    mul-int/2addr v0, p0

    return v0

    :cond_0
    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    return v1
.end method

.method public countFromLast(Ljava/util/function/Predicate;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->countFromLast(Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public countIf(Ljava/util/function/Predicate;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)I"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->count(Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public createAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->ensureSize(I)V

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/base/Creator;->newInstanceAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/container/BlockList;->add(ILcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public createNext()Lcom/reandroid/arsc/base/Block;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/base/Creator;->newInstanceAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    return-object v0
.end method

.method public destroy()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->lockList()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method public ensureCapacity(I)V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->ensureCapacity(I)V

    return-void
.end method

.method public ensureSize(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->setSize(I)V

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    check-cast p1, Lcom/reandroid/arsc/container/BlockList;

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    iget-object p1, p1, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public get(I)Lcom/reandroid/arsc/base/Block;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    if-ltz p1, :cond_0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/base/Block;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getBytes()[B
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v1}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/arsc/container/BlockList;->addBytes([B[B)[B

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getChildes()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    return-object p0
.end method

.method public getCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public getCreator()Lcom/reandroid/arsc/base/Creator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mCreator:Lcom/reandroid/arsc/base/Creator;

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/arsc/base/Block;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLast()Lcom/reandroid/arsc/base/Block;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/utils/collection/ArrayCollection$Monitor<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/arsc/container/BlockList$1;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/container/BlockList$1;-><init>(Lcom/reandroid/arsc/container/BlockList;)V

    return-object v0
.end method

.method protected hasSimilarEntries()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->hashCode()I

    move-result p0

    return p0
.end method

.method public indexOf(Lcom/reandroid/arsc/base/Block;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;I)I

    move-result v0

    if-gez v0, :cond_1

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_1
    return v0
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

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(II)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method synthetic lambda$sort$0$com-reandroid-arsc-container-BlockList(II)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    :cond_1
    return-void
.end method

.method synthetic lambda$updateCreator$1$com-reandroid-arsc-container-BlockList(Lcom/reandroid/arsc/base/Creator;I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    invoke-interface {p1, p2}, Lcom/reandroid/arsc/base/Creator;->newInstanceAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/reandroid/arsc/container/BlockList;->onItemCreated(ILcom/reandroid/arsc/base/Block;)V

    return-object p1
.end method

.method public lastIndexOf(Lcom/reandroid/arsc/base/Block;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->lastIndexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public moveTo(Lcom/reandroid/arsc/base/Block;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    if-gez p2, :cond_0

    const/4 p2, 0x0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;I)I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v2, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->move(Ljava/lang/Object;I)V

    invoke-direct {p0, v0, p2}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(II)Z

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return-void
.end method

.method public needsSort(Ljava/util/Comparator;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    const/4 v3, 0x1

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_3

    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    invoke-interface {p1, v2, v5}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_2

    return v3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    move-object v2, v5

    goto :goto_0

    :cond_3
    return v0
.end method

.method protected notifyPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-ne v0, p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, -0x1

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    :cond_0
    return-void
.end method

.method public onChanged()V
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->onChanged()V

    return-void
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 3

    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v0, :cond_3

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->skipIndividualCounting(Lcom/reandroid/arsc/base/BlockCounter;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->countBytes()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->addCount(I)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    iget-boolean v2, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v2, :cond_3

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method onItemCreated(ILcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method protected onRemoveRequestCompleted(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method protected onRemoveRequestStarted()Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public readChildes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method public final refresh()V
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->trimToSize()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onPreRefresh()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->refreshChildes()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRefreshed()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method protected refreshChildes()V
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/reandroid/arsc/base/BlockRefresh;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/reandroid/arsc/base/BlockRefresh;

    invoke-interface {v0}, Lcom/reandroid/arsc/base/BlockRefresh;->refresh()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public remove(I)Lcom/reandroid/arsc/base/Block;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/reandroid/arsc/container/BlockList;->remove(IZ)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return-object p1
.end method

.method public remove(Lcom/reandroid/arsc/base/Block;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;I)I

    move-result v1

    if-gez v1, :cond_1

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result v1

    :cond_1
    if-gez v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v3, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    const/4 v0, 0x1

    :cond_3
    if-eqz v0, :cond_4

    invoke-direct {p0, v1}, Lcom/reandroid/arsc/container/BlockList;->updateIndex(I)Z

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return v0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->toIndexArray(Ljava/util/Collection;)[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->removeAllIndexes([I)Z

    move-result p0

    return p0
.end method

.method public removeAllIndexes([I)Z
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeAllIndexes([I)Z

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->updateIndex()Z

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->updateIndex()Z

    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return p1
.end method

.method public reversedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->reversedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void
.end method

.method public setCreator(Lcom/reandroid/arsc/base/Creator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/base/Creator<",
            "+TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/reandroid/arsc/container/BlockList;->mCreator:Lcom/reandroid/arsc/base/Creator;

    iget-object p1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->isImmutableEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->updateCreator()V

    return-void
.end method

.method public setElements([Lcom/reandroid/arsc/base/Block;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    array-length v0, p1

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object v0

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    if-nez v3, :cond_0

    if-eqz v0, :cond_0

    invoke-interface {v0, v2}, Lcom/reandroid/arsc/base/Creator;->newInstanceAt(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    aput-object v3, p1, v2

    :cond_0
    invoke-virtual {p0, v2, v3}, Lcom/reandroid/arsc/container/BlockList;->onItemCreated(ILcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->setElements([Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onChanged()V

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->lockList()V

    return-void
.end method

.method public setSize(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/container/BlockList;->setSize(IZ)V

    return-void
.end method

.method public setSize(IZ)V
    .locals 1

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->lockList()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mCreator:Lcom/reandroid/arsc/base/Creator;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    :cond_1
    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->unlockList()V

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->setSize(IZ)V

    if-nez p1, :cond_2

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->lockList()V

    :cond_2
    return-void
.end method

.method public size()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    new-instance v1, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/arsc/container/BlockList;)V

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/SwapListener;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->updateIndex()Z

    :cond_1
    return p1
.end method

.method public sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;",
            "Lcom/reandroid/utils/collection/Swappable;",
            ")Z"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;Lcom/reandroid/utils/collection/Swappable;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->updateIndex()Z

    move-result p0

    return p0

    :cond_1
    return v2
.end method

.method public subListIf(Ljava/util/function/Predicate;)Lcom/reandroid/utils/collection/ArrayCollection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->subListIf(Ljava/util/function/Predicate;)Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    return-object p0
.end method

.method public swap(II)Z
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->swap(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z

    move-result p0

    return p0
.end method

.method public swap(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation

    if-eq p1, p2, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v0

    invoke-virtual {p2}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v1

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->swap(II)Z

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([TT1;)[TT1;"
        }
    .end annotation

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transferTo(ILcom/reandroid/arsc/container/BlockList;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/arsc/container/BlockList<",
            "-TT;>;)Z"
        }
    .end annotation

    if-ltz p1, :cond_0

    if-eqz p2, :cond_0

    if-eq p2, p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeSilent(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-result p1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public transferTo(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/container/BlockList;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/reandroid/arsc/container/BlockList<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-eq p2, p0, :cond_1

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getIndex()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;I)I

    move-result v1

    if-gez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestStarted()Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v2, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeSilent(I)Ljava/lang/Object;

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    move-result p1

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->onRemoveRequestCompleted(Ljava/lang/Object;)V

    return p1

    :cond_1
    return v0
.end method

.method public trimLastIf(ILjava/util/function/Predicate;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->countFromLast(ILjava/util/function/Predicate;)I

    move-result p1

    sub-int p1, v0, p1

    :goto_0
    if-le v0, p1, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->remove(I)Lcom/reandroid/arsc/base/Block;

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public trimLastIf(Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/arsc/container/BlockList;->trimLastIf(ILjava/util/function/Predicate;)V

    return-void
.end method

.method public trimToSize()V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList;->mItems:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/reandroid/arsc/container/BlockList;->lockList()V

    :cond_0
    return-void
.end method
