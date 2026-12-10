.class public Lcom/reandroid/arsc/list/StyleItemList;
.super Lcom/reandroid/arsc/list/OffsetBlockList;
.source "StyleItemList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/list/OffsetBlockList<",
        "Lcom/reandroid/arsc/item/StyleItem;",
        ">;"
    }
.end annotation


# instance fields
.field private stringsLinked:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            "Lcom/reandroid/arsc/list/OffsetReferenceList<",
            "*>;)V"
        }
    .end annotation

    .line 32
    sget-object v0, Lcom/reandroid/arsc/item/StyleItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/arsc/list/OffsetBlockList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private adjustIndexes()Z
    .locals 5

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->clonedIterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 85
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 86
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/StyleItem;

    .line 87
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/StyleItem;->getStringItemInternal()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 89
    invoke-virtual {v3}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result v3

    .line 90
    invoke-virtual {v2}, Lcom/reandroid/arsc/item/StyleItem;->getIndex()I

    move-result v4

    if-eq v3, v4, :cond_0

    .line 91
    invoke-virtual {p0, v2, v3}, Lcom/reandroid/arsc/list/StyleItemList;->moveTo(Lcom/reandroid/arsc/base/Block;I)V

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 97
    const-class v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StyleItemList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->linkStylesInternal()V

    :cond_2
    return v1
.end method

.method private isSortingAllowed()Z
    .locals 1

    .line 75
    const-class v0, Lcom/reandroid/arsc/pool/StringPool;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StyleItemList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/pool/StringPool;

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->isSortRequired()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public linkStyleStringsInternal()V
    .locals 3

    .line 66
    iget-boolean v0, p0, Lcom/reandroid/arsc/list/StyleItemList;->stringsLinked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/reandroid/arsc/list/StyleItemList;->stringsLinked:Z

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 70
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/StyleItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/StyleItem;

    invoke-virtual {v2}, Lcom/reandroid/arsc/item/StyleItem;->linkStringsInternal()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic onPreRemove(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/arsc/item/StyleItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StyleItemList;->onPreRemove(Lcom/reandroid/arsc/item/StyleItem;)V

    return-void
.end method

.method public onPreRemove(Lcom/reandroid/arsc/item/StyleItem;)V
    .locals 0

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StyleItem;->onRemoved()V

    .line 62
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->onPreRemove(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 55
    invoke-super {p0}, Lcom/reandroid/arsc/list/OffsetBlockList;->onRefreshed()V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->sort()Z

    return-void
.end method

.method public sort()Z
    .locals 1

    .line 36
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/list/StyleItemList;->sort(Ljava/util/Comparator;)Z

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
            "Lcom/reandroid/arsc/item/StyleItem;",
            ">;)Z"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StyleItemList;->isSortingAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_0
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->sort(Ljava/util/Comparator;)Z

    move-result v0

    .line 44
    invoke-direct {p0}, Lcom/reandroid/arsc/list/StyleItemList;->adjustIndexes()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 45
    invoke-super {p0, p1}, Lcom/reandroid/arsc/list/OffsetBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    .line 49
    :cond_1
    new-instance p1, Lcom/reandroid/arsc/list/StyleItemList$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/reandroid/arsc/list/StyleItemList$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StyleItemList;->trimLastIf(Ljava/util/function/Predicate;)V

    return v0
.end method
