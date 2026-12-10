.class public Lcom/reandroid/arsc/list/EntryItemOffsetList;
.super Lcom/reandroid/arsc/list/OffsetReferenceList;
.source "EntryItemOffsetList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/list/OffsetReferenceList<",
        "Lcom/reandroid/arsc/item/OffsetItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 30
    sget-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/list/OffsetReferenceList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method

.method private changeFromSparse(Lcom/reandroid/arsc/list/EntryItemList;Lcom/reandroid/arsc/base/Creator;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/list/EntryItemList;",
            "Lcom/reandroid/arsc/base/Creator<",
            "+",
            "Lcom/reandroid/arsc/item/OffsetItem;",
            ">;)V"
        }
    .end annotation

    .line 101
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/EntryItemList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    return-void

    .line 104
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/EntryItemList;->sort()V

    .line 105
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->listIds(Lcom/reandroid/arsc/list/EntryItemList;)Ljava/util/List;

    move-result-object v0

    .line 106
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    .line 107
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->clear()V

    .line 109
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    const/4 p2, 0x0

    move v3, p2

    :goto_0
    if-ge p2, v1, :cond_2

    .line 112
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_1
    add-int/lit8 v3, v3, 0x1

    if-ge v3, v4, :cond_1

    .line 114
    invoke-virtual {p1, v3}, Lcom/reandroid/arsc/list/EntryItemList;->createAt(I)Lcom/reandroid/arsc/base/Block;

    goto :goto_1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    move v3, v4

    goto :goto_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 118
    invoke-virtual {p1, v2}, Lcom/reandroid/arsc/list/EntryItemList;->setSize(I)V

    .line 119
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setSize(I)V

    return-void
.end method

.method private changeToSparse(Lcom/reandroid/arsc/list/EntryItemList;)V
    .locals 5

    .line 123
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/EntryItemList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 124
    sget-object p1, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_SPARSE:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    return-void

    .line 126
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->listIds(Lcom/reandroid/arsc/list/EntryItemList;)Ljava/util/List;

    move-result-object v0

    .line 127
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->clear()V

    .line 129
    sget-object v2, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_SPARSE:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    .line 130
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 132
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 133
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/item/OffsetItem;

    .line 134
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/reandroid/arsc/item/OffsetItem;->setIdx(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 136
    :cond_1
    new-instance p0, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/reandroid/arsc/list/EntryItemList$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/list/EntryItemList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private listIds(Lcom/reandroid/arsc/list/EntryItemList;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/list/EntryItemList;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/arsc/list/EntryItemList;->size()I

    move-result p0

    .line 141
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_1

    .line 143
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/list/EntryItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/value/Entry;

    .line 144
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->isNull()Z

    move-result v3

    if-nez v3, :cond_0

    .line 145
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public findSortPoint(I)I
    .locals 3

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 57
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {v2}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result v2

    if-le v2, p1, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getHighestIdx()I
    .locals 4

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->size()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 37
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {v3}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result v3

    if-le v3, v1, :cond_0

    move v1, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getOffsetType()I
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object p0

    .line 68
    sget-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET16:Lcom/reandroid/arsc/base/Creator;

    if-ne p0, v0, :cond_0

    .line 69
    sget p0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    return p0

    .line 71
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_SPARSE:Lcom/reandroid/arsc/base/Creator;

    if-ne p0, v0, :cond_1

    .line 72
    sget p0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_SPARSE:I

    return p0

    .line 74
    :cond_1
    sget p0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_32:I

    return p0
.end method

.method public indexOfIdx(I)I
    .locals 3

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 48
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {v2}, Lcom/reandroid/arsc/item/OffsetItem;->getIdx()I

    move-result v2

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public isSparse()Z
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->getCreator()Lcom/reandroid/arsc/base/Creator;

    move-result-object p0

    sget-object v0, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_SPARSE:Lcom/reandroid/arsc/base/Creator;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setOffsetType(ILcom/reandroid/arsc/list/EntryItemList;)Z
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->getOffsetType()I

    move-result v0

    if-eq p1, v0, :cond_5

    .line 78
    sget v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_SPARSE:I

    if-ne p1, v0, :cond_0

    .line 79
    invoke-direct {p0, p2}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->changeToSparse(Lcom/reandroid/arsc/list/EntryItemList;)V

    goto :goto_1

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->isSparse()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 81
    sget v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    if-ne p1, v0, :cond_1

    .line 82
    sget-object p1, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET16:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, p2, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->changeFromSparse(Lcom/reandroid/arsc/list/EntryItemList;Lcom/reandroid/arsc/base/Creator;)V

    goto :goto_1

    .line 84
    :cond_1
    sget-object p1, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, p2, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->changeFromSparse(Lcom/reandroid/arsc/list/EntryItemList;Lcom/reandroid/arsc/base/Creator;)V

    goto :goto_1

    .line 87
    :cond_2
    sget v0, Lcom/reandroid/arsc/header/TypeHeader;->OFFSET_16:I

    if-ne p1, v0, :cond_3

    .line 88
    sget-object p1, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET16:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    goto :goto_0

    .line 90
    :cond_3
    sget-object p1, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->setCreator(Lcom/reandroid/arsc/base/Creator;)V

    .line 92
    :goto_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/list/EntryItemList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/arsc/list/EntryItemOffsetList;->clear()V

    .line 96
    :cond_4
    :goto_1
    invoke-virtual {p2}, Lcom/reandroid/arsc/list/EntryItemList;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method
