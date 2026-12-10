.class public abstract Lcom/reandroid/dex/data/AnnotationsList;
.super Lcom/reandroid/dex/data/DataItem;
.source "AnnotationsList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Lcom/reandroid/dex/data/DataItem;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

.field private final referenceList:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/reference/IntegerDataReference<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/sections/SectionType;ILcom/reandroid/dex/base/DexPositionAlign;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I",
            "Lcom/reandroid/dex/base/DexPositionAlign;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x3

    .line 40
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/DataItem;-><init>(I)V

    .line 42
    iput-object p3, p0, Lcom/reandroid/dex/data/AnnotationsList;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    .line 44
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 45
    new-instance v1, Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v2, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;

    invoke-direct {v2, p1, p2}, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    invoke-direct {v1, v2, v0}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v1, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    const/4 p1, 0x0

    .line 48
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/data/AnnotationsList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/data/AnnotationsList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x2

    .line 50
    invoke-virtual {p0, p1, p3}, Lcom/reandroid/dex/data/AnnotationsList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private createNext()Lcom/reandroid/dex/reference/IntegerDataReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/reference/IntegerDataReference<",
            "TT;>;"
        }
    .end annotation

    .line 88
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/reference/IntegerDataReference;

    return-object p0
.end method

.method private ensureSize(I)V
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->ensureSize(I)V

    return-void
.end method

.method private getOrCreateReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/reference/IntegerDataReference<",
            "TT;>;"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    .line 94
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/AnnotationsList;->ensureSize(I)V

    .line 95
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/reference/IntegerDataReference;

    return-object p0
.end method

.method private getReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/reference/IntegerDataReference<",
            "TT;>;"
        }
    .end annotation

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/reference/IntegerDataReference;

    return-object p0
.end method

.method static synthetic lambda$remove$0(Lcom/reandroid/dex/data/DataItem;Lcom/reandroid/dex/data/DataItem;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$removeIf$1(Ljava/util/function/Predicate;Lcom/reandroid/dex/reference/IntegerDataReference;)Z
    .locals 0

    .line 143
    invoke-virtual {p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$removeNulls$2(Lcom/reandroid/dex/reference/IntegerDataReference;)Z
    .locals 0

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$sort$3(Ljava/util/Comparator;Lcom/reandroid/dex/reference/IntegerDataReference;Lcom/reandroid/dex/reference/IntegerDataReference;)I
    .locals 0

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    invoke-virtual {p2}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public addNewItem()Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationsList;->createNext()Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getOrCreate()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public addNewItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Lcom/reandroid/dex/data/AnnotationsList;->createNext()Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    .line 99
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationsList;->setSize(I)V

    return-void
.end method

.method public clearAt(I)V
    .locals 0

    .line 121
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    .line 123
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/IntegerDataReference;->setItem(Lcom/reandroid/dex/data/DataItem;)V

    :cond_0
    return-void
.end method

.method public editInternal(Lcom/reandroid/arsc/base/Block;)V
    .locals 2

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 177
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/AnnotationsList;->getReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->editInternal(Lcom/reandroid/arsc/base/Block;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected elementsAreEqual(Lcom/reandroid/dex/data/DataItem;Lcom/reandroid/dex/data/DataItem;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation

    .line 185
    invoke-static {p1, p2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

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

    .line 204
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_4

    .line 207
    check-cast p1, Lcom/reandroid/dex/data/AnnotationsList;

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->size()I

    move-result v2

    .line 209
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationsList;->size()I

    move-result v3

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    .line 213
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/AnnotationsList;->getItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/reandroid/dex/data/AnnotationsList;->getItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object v5

    invoke-static {v5}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, v4, v5}, Lcom/reandroid/dex/data/AnnotationsList;->elementsAreEqual(Lcom/reandroid/dex/data/DataItem;Lcom/reandroid/dex/data/DataItem;)Z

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

.method equalsKey(Lcom/reandroid/dex/key/AnnotationsKey;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "*>;)Z"
        }
    .end annotation

    .line 64
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationsKey;->size()I

    move-result v0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    move v1, v2

    :goto_0
    if-ge v1, v0, :cond_2

    .line 69
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/AnnotationsList;->getItemKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/AnnotationsKey;->get(I)Lcom/reandroid/dex/key/Key;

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
.end method

.method public getItem(I)Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 153
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemKey(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 109
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getItemKeys([Lcom/reandroid/dex/key/Key;)V
    .locals 3

    .line 127
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 129
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/data/AnnotationsList;->getItemKey(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/AnnotationsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/AnnotationsKey<",
            "*>;"
        }
    .end annotation
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->getKey()Lcom/reandroid/dex/key/AnnotationsKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateAt(I)Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 106
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getOrCreateReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getOrCreate()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    return-object p0
.end method

.method public hashCode()I
    .locals 5

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 192
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/data/AnnotationsList;->getItem(I)Lcom/reandroid/dex/data/DataItem;

    move-result-object v4

    if-nez v4, :cond_0

    move v4, v2

    goto :goto_1

    .line 193
    :cond_0
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    :goto_1
    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public isEmpty()Z
    .locals 0

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->iterator()Ljava/util/Iterator;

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

    .line 150
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 169
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->onPreRefresh()V

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->removeNulls()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/data/DataItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 140
    new-instance v0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda3;-><init>(Lcom/reandroid/dex/data/DataItem;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationsList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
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

    .line 143
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method removeNulls()V
    .locals 1

    .line 146
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public removeSelf()V
    .locals 0

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->clear()V

    .line 136
    invoke-super {p0}, Lcom/reandroid/dex/data/DataItem;->removeSelf()V

    return-void
.end method

.method public setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 116
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/AnnotationsList;->getOrCreateReference(I)Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    .line 117
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/reference/IntegerDataReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/IntegerDataReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    return-object p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 3

    .line 56
    check-cast p1, Lcom/reandroid/dex/key/AnnotationsKey;

    .line 57
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationsKey;->size()I

    move-result v0

    .line 58
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationsList;->setSize(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 60
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/key/AnnotationsKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/dex/data/AnnotationsList;->setItemKeyAt(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/data/DataItem;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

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

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList;->removeNulls()V

    .line 164
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationsList;->referenceList:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/data/AnnotationsList$$ExternalSyntheticLambda2;-><init>(Ljava/util/Comparator;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    move-result p0

    return p0
.end method
