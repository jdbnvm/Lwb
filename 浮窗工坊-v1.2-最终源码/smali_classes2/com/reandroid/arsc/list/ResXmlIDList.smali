.class public Lcom/reandroid/arsc/list/ResXmlIDList;
.super Lcom/reandroid/arsc/container/CountedBlockList;
.source "ResXmlIDList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/CountedBlockList<",
        "Lcom/reandroid/arsc/item/ResXmlID;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 31
    sget-object v0, Lcom/reandroid/arsc/item/ResXmlID;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, v0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method private adjustIndexes()Z
    .locals 5

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 90
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 91
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/ResXmlID;

    .line 92
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/ResXmlID;->getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 94
    invoke-virtual {v3}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v3

    .line 95
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/ResXmlID;->getIndex()I

    move-result v4

    if-eq v3, v4, :cond_0

    .line 96
    invoke-virtual {p0, v2, v3}, Lcom/reandroid/arsc/list/ResXmlIDList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 102
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/ResXmlIDList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->linkResXmlIDMapInternal()V

    :cond_2
    return v1
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 65
    invoke-super {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->clearChildes()V

    return-void
.end method

.method public countBytes()I
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 60
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/ResXmlIDList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlID;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->countBytes()I

    move-result p0

    mul-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getId(I)Lcom/reandroid/arsc/item/ResXmlID;
    .locals 4

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 45
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/ResXmlIDList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/ResXmlID;

    .line 46
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/ResXmlID;->get()I

    move-result v3

    if-ne p1, v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOrCreate(I)Lcom/reandroid/arsc/item/ResXmlID;
    .locals 1

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/ResXmlIDList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ResXmlID;

    if-nez v0, :cond_0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/ResXmlID;

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlID;->set(I)V

    return-object p0

    :cond_0
    return-object v0
.end method

.method protected hasSimilarEntries()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setSize(IZ)V
    .locals 0

    const/4 p2, 0x1

    .line 54
    invoke-super {p0, p1, p2}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(IZ)V

    return-void
.end method

.method public sort()Z
    .locals 1

    .line 74
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/ResXmlIDList;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/arsc/item/ResXmlID;",
            ">;)Z"
        }
    .end annotation

    .line 78
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result v0

    .line 79
    invoke-direct {p0}, Lcom/reandroid/arsc/list/ResXmlIDList;->adjustIndexes()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 80
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 84
    :cond_0
    new-instance p1, Lcom/reandroid/arsc/list/ResXmlIDList$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/arsc/list/ResXmlIDList$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/ResXmlIDList;->trimLastIf(Ljava/util/function/Predicate;)V

    return v0
.end method
