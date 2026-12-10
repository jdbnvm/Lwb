.class public Lcom/reandroid/dex/data/ShortIdList;
.super Lcom/reandroid/dex/data/DataItem;
.source "ShortIdList.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Lcom/reandroid/dex/data/DataItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/ShortIdList<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

.field private final referenceList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/reference/ShortIdReference<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)V"
        }
    .end annotation

    const/4 v0, 0x3

    .line 45
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 47
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 49
    new-instance v1, Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v2, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;

    invoke-direct {v2, p1, p2}, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    invoke-direct {v1, v2, v0}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v1, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 52
    new-instance p1, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {p1}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/ShortIdList;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 p2, 0x0

    .line 54
    invoke-virtual {p0, p2, v0}, Lcom/reandroid/dex/data/ShortIdList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 p2, 0x1

    .line 55
    invoke-virtual {p0, p2, v1}, Lcom/reandroid/dex/data/ShortIdList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 p2, 0x2

    .line 56
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/data/ShortIdList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private createNext()Lcom/reandroid/dex/reference/ShortIdReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/reference/ShortIdReference<",
            "TT;>;"
        }
    .end annotation

    .line 106
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/reference/ShortIdReference;

    return-object p0
.end method

.method private ensureSize(I)V
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->ensureSize(I)V

    return-void
.end method

.method private getOrCreateReference(I)Lcom/reandroid/dex/reference/ShortIdReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/reference/ShortIdReference<",
            "TT;>;"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    .line 112
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->ensureSize(I)V

    .line 113
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/reference/ShortIdReference;

    return-object p0
.end method

.method private getReference(I)Lcom/reandroid/dex/reference/ShortIdReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/reference/ShortIdReference<",
            "TT;>;"
        }
    .end annotation

    .line 109
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/reference/ShortIdReference;

    return-object p0
.end method

.method static synthetic lambda$remove$0(Lcom/reandroid/dex/id/IdItem;Lcom/reandroid/dex/id/IdItem;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$removeIf$1(Ljava/util/function/Predicate;Lcom/reandroid/dex/reference/ShortIdReference;)Z
    .locals 0

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$removeNulls$2(Lcom/reandroid/dex/id/IdItem;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$sort$3(Ljava/util/Comparator;Lcom/reandroid/dex/reference/ShortIdReference;Lcom/reandroid/dex/reference/ShortIdReference;)I
    .locals 0

    .line 176
    invoke-virtual {p1}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public addNewItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 116
    invoke-direct {p0}, Lcom/reandroid/dex/data/ShortIdList;->createNext()Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object p0

    .line 117
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/ShortIdReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public addNewItem(Lcom/reandroid/dex/id/IdItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 121
    invoke-direct {p0}, Lcom/reandroid/dex/data/ShortIdList;->createNext()Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object p0

    .line 122
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/ShortIdReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->setSize(I)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/data/ShortIdList;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/ShortIdList<",
            "TT;>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-ne p1, p0, :cond_0

    return v0

    .line 195
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v1

    .line 196
    invoke-virtual {p1}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v2

    .line 197
    invoke-static {v1, v2}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v3

    :goto_0
    if-ge v0, v3, :cond_2

    .line 199
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v4

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/data/ShortIdList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result v4

    if-eqz v4, :cond_1

    return v4

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 204
    :cond_2
    invoke-static {v1, v2}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 38
    check-cast p1, Lcom/reandroid/dex/data/ShortIdList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/ShortIdList;->compareTo(Lcom/reandroid/dex/data/ShortIdList;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 221
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_4

    .line 224
    check-cast p1, Lcom/reandroid/dex/data/ShortIdList;

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v2

    .line 226
    invoke-virtual {p1}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v3

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    .line 230
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/ShortIdList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/reandroid/dex/data/ShortIdList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    return v1
.end method

.method protected equalsKey(Lcom/reandroid/dex/key/KeyList;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyList<",
            "*>;)Z"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 79
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v0

    .line 83
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    move v1, v2

    :goto_0
    if-ge v1, v0, :cond_2

    .line 87
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/ShortIdList;->getItemKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    .line 80
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public getItem(I)Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 166
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/ShortIdList;->getReference(I)Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 125
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/ShortIdList;->getReference(I)Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getItemKeys([Lcom/reandroid/dex/key/Key;)V
    .locals 3

    .line 140
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 142
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/ShortIdList;->getItemKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->getKey()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/KeyList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyList<",
            "*>;"
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v0

    new-array v0, v0, [Lcom/reandroid/dex/key/Key;

    .line 62
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->getItemKeys([Lcom/reandroid/dex/key/Key;)V

    .line 63
    invoke-static {v0}, Lcom/reandroid/dex/key/ArrayKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v1, v1, 0x1f

    .line 211
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/data/ShortIdList;->getItem(I)Lcom/reandroid/dex/id/IdItem;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public isEmpty()Z
    .locals 0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 163
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 181
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onPreRefresh()V

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->removeNulls()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/id/IdItem;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 153
    new-instance v0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda2;-><init>(Lcom/reandroid/dex/id/IdItem;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 156
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method removeNulls()V
    .locals 1

    .line 159
    new-instance v0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public removeSelf()V
    .locals 0

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->clear()V

    .line 149
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->removeSelf()V

    return-void
.end method

.method public setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/id/IdItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 132
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/ShortIdList;->getReference(I)Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 134
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/reference/ShortIdReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/ShortIdReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 5

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList;->getKey()Lcom/reandroid/dex/key/KeyList;

    move-result-object v0

    .line 67
    check-cast p1, Lcom/reandroid/dex/key/KeyList;

    .line 68
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/KeyList;

    invoke-static {p1, v1}, Lcom/reandroid/dex/key/KeyList;->equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 71
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result v1

    .line 72
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/ShortIdList;->setSize(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 74
    invoke-direct {p0, v2}, Lcom/reandroid/dex/data/ShortIdList;->getReference(I)Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object v3

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/reference/ShortIdReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 76
    :cond_1
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/ShortIdList;->keyChanged(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result p0

    return p0
.end method

.method public sort(Ljava/util/Comparator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 176
    iget-object p0, p0, Lcom/reandroid/dex/data/ShortIdList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/ShortIdList$$ExternalSyntheticLambda4;-><init>(Ljava/util/Comparator;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method
