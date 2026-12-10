.class public Lcom/reandroid/dex/sections/MapList;
.super Lcom/reandroid/dex/sections/SpecialItem;
.source "MapList.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/base/PositionAlignedItem;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/sections/MapList$FileSizeReference;,
        Lcom/reandroid/dex/sections/MapList$DataSizeReference;,
        Lcom/reandroid/dex/sections/MapList$DataStartReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/SpecialItem;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/sections/MapItem;",
        ">;",
        "Lcom/reandroid/dex/base/PositionAlignedItem;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/sections/MapItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final dataSize:Lcom/reandroid/dex/base/ParallelReference;

.field private final dataStart:Lcom/reandroid/dex/base/ParallelReference;

.field private final fileSize:Lcom/reandroid/dex/base/ParallelReference;

.field private final itemArray:Lcom/reandroid/arsc/container/CountedBlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/CountedBlockList<",
            "Lcom/reandroid/dex/sections/MapItem;",
            ">;"
        }
    .end annotation
.end field

.field private final positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 205
    new-instance v0, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/reandroid/dex/sections/MapList;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 4

    const/4 v0, 0x3

    .line 44
    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/SpecialItem;-><init>(I)V

    .line 45
    new-instance v0, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    .line 46
    new-instance v1, Lcom/reandroid/arsc/container/CountedBlockList;

    sget-object v2, Lcom/reandroid/dex/sections/MapList;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v1, v2, v0}, Lcom/reandroid/arsc/container/CountedBlockList;-><init>(Lcom/reandroid/arsc/base/Creator;Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v1, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    .line 47
    new-instance v2, Lcom/reandroid/dex/base/DexPositionAlign;

    invoke-direct {v2}, Lcom/reandroid/dex/base/DexPositionAlign;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/sections/MapList;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    const/4 v3, 0x0

    .line 49
    invoke-virtual {p0, v3, v2}, Lcom/reandroid/dex/sections/MapList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v2, 0x1

    .line 50
    invoke-virtual {p0, v2, v0}, Lcom/reandroid/dex/sections/MapList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 51
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/sections/MapList;->addChildBlock(ILcom/reandroid/arsc/base/Block;)V

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapList;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 55
    new-instance p1, Lcom/reandroid/dex/base/ParallelReference;

    new-instance v0, Lcom/reandroid/dex/sections/MapList$FileSizeReference;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/sections/MapList$FileSizeReference;-><init>(Lcom/reandroid/dex/sections/MapList;Lcom/reandroid/dex/sections/MapList$1;)V

    invoke-direct {p1, v0}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p1, p0, Lcom/reandroid/dex/sections/MapList;->fileSize:Lcom/reandroid/dex/base/ParallelReference;

    .line 56
    new-instance p1, Lcom/reandroid/dex/base/ParallelReference;

    new-instance v0, Lcom/reandroid/dex/sections/MapList$DataStartReference;

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/sections/MapList$DataStartReference;-><init>(Lcom/reandroid/dex/sections/MapList;Lcom/reandroid/dex/sections/MapList$1;)V

    invoke-direct {p1, v0}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p1, p0, Lcom/reandroid/dex/sections/MapList;->dataStart:Lcom/reandroid/dex/base/ParallelReference;

    .line 57
    new-instance p1, Lcom/reandroid/dex/base/ParallelReference;

    new-instance v0, Lcom/reandroid/dex/sections/MapList$DataSizeReference;

    invoke-direct {v0, p0, v1}, Lcom/reandroid/dex/sections/MapList$DataSizeReference;-><init>(Lcom/reandroid/dex/sections/MapList;Lcom/reandroid/dex/sections/MapList$1;)V

    invoke-direct {p1, v0}, Lcom/reandroid/dex/base/ParallelReference;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object p1, p0, Lcom/reandroid/dex/sections/MapList;->dataSize:Lcom/reandroid/dex/base/ParallelReference;

    return-void
.end method

.method private linkIdTypesHeader(Lcom/reandroid/dex/header/DexHeader;)V
    .locals 2

    .line 93
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->getIdSectionTypes()Ljava/util/Iterator;

    move-result-object v0

    .line 94
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 95
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/SectionType;

    .line 96
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 100
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/sections/MapItem;->link(Lcom/reandroid/dex/header/DexHeader;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private linkSpecialReference(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 88
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object v0

    .line 89
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 90
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->addCountAndOffset(Lcom/reandroid/dex/base/IntegerPair;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)",
            "Lcom/reandroid/dex/sections/MapItem;"
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/MapItem;

    .line 137
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    if-ne p1, v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method getBodyReaderSorted()[Lcom/reandroid/dex/sections/MapItem;
    .locals 1

    .line 159
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v0, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 160
    new-instance v0, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lcom/reandroid/dex/sections/SectionType;->getReadComparator(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 161
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/reandroid/dex/sections/MapItem;

    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/sections/MapItem;

    return-object p0
.end method

.method public getDataSize()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->dataSize:Lcom/reandroid/dex/base/ParallelReference;

    return-object p0
.end method

.method public getDataStart()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->dataStart:Lcom/reandroid/dex/base/ParallelReference;

    return-object p0
.end method

.method public getDataStartItem()Lcom/reandroid/dex/sections/MapItem;
    .locals 4

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/sections/MapItem;

    .line 106
    invoke-virtual {v2}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v3

    if-nez v1, :cond_2

    .line 108
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    if-ne v3, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    .line 111
    :cond_2
    invoke-virtual {v3}, Lcom/reandroid/dex/sections/SectionType;->isDataSection()Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public getFileSize()Lcom/reandroid/dex/base/ParallelReference;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->fileSize:Lcom/reandroid/dex/base/ParallelReference;

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)",
            "Lcom/reandroid/dex/sections/MapItem;"
        }
    .end annotation

    .line 144
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 148
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/MapItem;

    .line 149
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapItem;->setType(Lcom/reandroid/dex/sections/SectionType;)V

    return-object p0
.end method

.method public getPositionAlign()Lcom/reandroid/dex/base/DexPositionAlign;
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->positionAlign:Lcom/reandroid/dex/base/DexPositionAlign;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/sections/MapList;",
            ">;"
        }
    .end annotation

    .line 62
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method hasMultiLayoutVersion()Z
    .locals 1

    .line 118
    const-class v0, Lcom/reandroid/dex/sections/DexContainerBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/MapList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexContainerBlock;

    if-eqz p0, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->hasMultiLayoutVersion()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/MapItem;",
            ">;"
        }
    .end annotation

    .line 154
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public linkHeader(Lcom/reandroid/dex/header/DexHeader;)V
    .locals 2

    .line 80
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/MapList;->linkSpecialReference(Lcom/reandroid/dex/sections/SectionType;)V

    .line 81
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/MapList;->linkSpecialReference(Lcom/reandroid/dex/sections/SectionType;)V

    .line 82
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/MapList;->linkIdTypesHeader(Lcom/reandroid/dex/header/DexHeader;)V

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getFileSize()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    iget-object v1, p1, Lcom/reandroid/dex/header/DexHeader;->fileSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/ParallelReference;->add(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getDataSize()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    iget-object v1, p1, Lcom/reandroid/dex/header/DexHeader;->data:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {v1}, Lcom/reandroid/dex/header/CountAndOffset;->getFirst()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/base/ParallelReference;->add(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getDataStart()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    iget-object p1, p1, Lcom/reandroid/dex/header/DexHeader;->data:Lcom/reandroid/dex/header/CountAndOffset;

    invoke-virtual {p1}, Lcom/reandroid/dex/header/CountAndOffset;->getSecond()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/base/ParallelReference;->add(Lcom/reandroid/arsc/item/IntegerReference;)V

    return-void
.end method

.method protected onPreRefresh()V
    .locals 2

    .line 166
    invoke-super {p0}, Lcom/reandroid/dex/sections/SpecialItem;->onPreRefresh()V

    .line 167
    iget-object v0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    new-instance v1, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/reandroid/dex/sections/MapList$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->sort()V

    return-void
.end method

.method protected onRefreshed()V
    .locals 1

    .line 173
    invoke-super {p0}, Lcom/reandroid/dex/sections/SpecialItem;->onRefreshed()V

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getFileSize()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelReference;->refresh()V

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getDataStart()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelReference;->refresh()V

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->getDataSize()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/base/ParallelReference;->refresh()V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/sections/MapItem;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 128
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getFirst()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/base/ParallelReference;->set(I)V

    .line 130
    invoke-virtual {v0}, Lcom/reandroid/dex/base/ParallelIntegerPair;->getSecond()Lcom/reandroid/dex/base/ParallelReference;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/base/ParallelReference;->set(I)V

    .line 131
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    const/4 p0, 0x0

    .line 132
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/MapItem;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, -0x1

    .line 133
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/MapItem;->setIndex(I)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 122
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/MapList;->remove(Lcom/reandroid/dex/sections/MapItem;)V

    return-void
.end method

.method public sort()V
    .locals 1

    .line 76
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/CountedBlockList;->sort(Ljava/util/Comparator;)Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 181
    iget-object p0, p0, Lcom/reandroid/dex/sections/MapList;->itemArray:Lcom/reandroid/arsc/container/CountedBlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/CountedBlockList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 184
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 185
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/sections/MapItem;

    if-eqz v1, :cond_0

    const/16 v3, 0xa

    .line 187
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    const/16 v3, 0x9

    if-ge v1, v3, :cond_1

    const/16 v3, 0x20

    .line 190
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 192
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 193
    const-string v3, ") "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 197
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
