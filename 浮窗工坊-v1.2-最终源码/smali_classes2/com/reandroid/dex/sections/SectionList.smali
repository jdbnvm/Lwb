.class public Lcom/reandroid/dex/sections/SectionList;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "SectionList.java"

# interfaces
.implements Lcom/reandroid/dex/common/SectionTool;
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/common/ArraySupplier;
.implements Lcom/reandroid/dex/common/FullRefresh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/common/SectionTool;",
        "Lcom/reandroid/arsc/base/OffsetSupplier;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/sections/Section<",
        "*>;>;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/sections/Section<",
        "*>;>;",
        "Lcom/reandroid/dex/common/FullRefresh;"
    }
.end annotation


# instance fields
.field private final baseOffset:Lcom/reandroid/arsc/item/IntegerReference;

.field private final dexHeader:Lcom/reandroid/dex/header/DexHeader;

.field private final mapList:Lcom/reandroid/dex/sections/MapList;

.field private final sectionArray:Lcom/reandroid/arsc/container/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final typeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v0, 0x1

    .line 59
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 61
    new-instance v0, Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {v0}, Lcom/reandroid/arsc/container/BlockList;-><init>()V

    .line 62
    iput-object v0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    .line 64
    new-instance v1, Lcom/reandroid/dex/header/DexHeader;

    invoke-direct {v1}, Lcom/reandroid/dex/header/DexHeader;-><init>()V

    .line 65
    invoke-virtual {v1}, Lcom/reandroid/dex/header/DexHeader;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v2

    iput-object v2, p0, Lcom/reandroid/dex/sections/SectionList;->baseOffset:Lcom/reandroid/arsc/item/IntegerReference;

    .line 67
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    .line 68
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/sections/SectionType;->createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/Section;

    move-result-object v2

    .line 69
    invoke-virtual {v2, v1}, Lcom/reandroid/dex/sections/Section;->add(Lcom/reandroid/dex/common/SectionItem;)V

    .line 71
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    iget-object v4, v1, Lcom/reandroid/dex/header/DexHeader;->map:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v3, v4}, Lcom/reandroid/dex/sections/SectionType;->createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/Section;

    move-result-object v3

    .line 72
    new-instance v4, Lcom/reandroid/dex/sections/MapList;

    iget-object v5, v1, Lcom/reandroid/dex/header/DexHeader;->map:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {v4, v5}, Lcom/reandroid/dex/sections/MapList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 73
    invoke-virtual {v3, v4}, Lcom/reandroid/dex/sections/Section;->add(Lcom/reandroid/dex/common/SectionItem;)V

    .line 75
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 76
    invoke-virtual {v0, v3}, Lcom/reandroid/arsc/container/BlockList;->add(Lcom/reandroid/arsc/base/Block;)Z

    .line 78
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iput-object v5, p0, Lcom/reandroid/dex/sections/SectionList;->typeMap:Ljava/util/Map;

    const/4 v6, 0x0

    .line 80
    invoke-virtual {p0, v6, v0}, Lcom/reandroid/dex/sections/SectionList;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 82
    iput-object v1, p0, Lcom/reandroid/dex/sections/SectionList;->dexHeader:Lcom/reandroid/dex/header/DexHeader;

    .line 83
    iput-object v4, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    .line 85
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {v5, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {v5, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private canAddAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;)Z"
        }
    .end annotation

    .line 511
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getIdSections()Ljava/util/Iterator;

    move-result-object p0

    .line 512
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 513
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/IdSection;

    const/16 v1, 0xc8

    .line 514
    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/sections/IdSection;->canAddAll(Ljava/util/Collection;I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Lcom/reandroid/dex/key/Key;",
            ")Z"
        }
    .end annotation

    .line 449
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 451
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private cut(Lcom/reandroid/dex/sections/Section;)Lcom/reandroid/dex/sections/Section;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;"
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 268
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->typeMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private ensureMapList(Lcom/reandroid/dex/sections/Section;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)V"
        }
    .end annotation

    .line 419
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    .line 420
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object v1

    .line 422
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->isReading()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 423
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    goto :goto_0

    .line 425
    :cond_0
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/sections/MapList;->getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    .line 427
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/Section;->addCountAndOffset(Lcom/reandroid/dex/base/IntegerPair;)V

    return-void
.end method

.method private getForeignSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 363
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 365
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/DexContainerBlock;->getSectionLists()Ljava/util/Iterator;

    move-result-object v0

    .line 366
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 367
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/SectionList;

    if-eq v1, p0, :cond_0

    .line 369
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/sections/SectionList;->getOwnedSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getOffsetComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;>()",
            "Ljava/util/Comparator<",
            "TT1;>;"
        }
    .end annotation

    .line 615
    new-instance v0, Lcom/reandroid/dex/sections/SectionList$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/SectionList$$ExternalSyntheticLambda0;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$getOffsetComparator$1(Lcom/reandroid/dex/sections/Section;Lcom/reandroid/dex/sections/Section;)I
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 622
    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->compareOffset(Lcom/reandroid/dex/sections/Section;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$getSharedSections$0(Lcom/reandroid/dex/sections/Section;)Z
    .locals 0

    .line 483
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->isSharedSection()Z

    move-result p0

    return p0
.end method

.method private loadSection(Lcom/reandroid/dex/sections/MapItem;Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-nez v0, :cond_0

    .line 179
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/MapItem;->createNewSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 180
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->add(Lcom/reandroid/dex/sections/Section;)Lcom/reandroid/dex/sections/Section;

    .line 182
    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->ownsSection(Lcom/reandroid/dex/sections/Section;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 183
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/sections/Section;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void

    .line 185
    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->ensureMapList(Lcom/reandroid/dex/sections/Section;)V

    return-void
.end method

.method private ownsSection(Lcom/reandroid/dex/sections/Section;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 382
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/sections/Section;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private readBody(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {v0}, Lcom/reandroid/dex/sections/MapList;->getBodyReaderSorted()[Lcom/reandroid/dex/sections/MapItem;

    move-result-object v0

    .line 165
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 167
    aget-object v3, v0, v2

    .line 168
    invoke-virtual {v3}, Lcom/reandroid/dex/sections/MapItem;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v4

    if-eqz p2, :cond_0

    .line 169
    invoke-interface {p2, v4}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 170
    :cond_0
    invoke-direct {p0, v3, p1}, Lcom/reandroid/dex/sections/SectionList;->loadSection(Lcom/reandroid/dex/sections/MapItem;Lcom/reandroid/arsc/io/BlockReader;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 173
    :cond_2
    iget-object p1, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-static {}, Lcom/reandroid/dex/sections/SectionList;->getOffsetComparator()Ljava/util/Comparator;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/container/BlockList;->sort(Ljava/util/Comparator;)Z

    .line 174
    iget-object p1, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->dexHeader:Lcom/reandroid/dex/header/DexHeader;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/MapList;->linkHeader(Lcom/reandroid/dex/header/DexHeader;)V

    return-void
.end method

.method private readSpecialSections(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/Section;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 159
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/Section;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 160
    sget-object p1, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->ensureMapList(Lcom/reandroid/dex/sections/Section;)V

    .line 161
    sget-object p1, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->ensureMapList(Lcom/reandroid/dex/sections/Section;)V

    return-void
.end method

.method private sortItems(Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)Z"
        }
    .end annotation

    .line 338
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 340
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->sort()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private transferSharedSection(Lcom/reandroid/dex/sections/SectionList;Lcom/reandroid/dex/sections/Section;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionList;",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)V"
        }
    .end annotation

    .line 502
    invoke-direct {p1, p2}, Lcom/reandroid/dex/sections/SectionList;->cut(Lcom/reandroid/dex/sections/Section;)Lcom/reandroid/dex/sections/Section;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 504
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->add(Lcom/reandroid/dex/sections/Section;)Lcom/reandroid/dex/sections/Section;

    .line 505
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/MapList;->get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapItem;->getCountAndOffset()Lcom/reandroid/dex/base/ParallelIntegerPair;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/Section;->addCountAndOffset(Lcom/reandroid/dex/base/IntegerPair;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/sections/Section;)Lcom/reandroid/dex/sections/Section;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 208
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    .line 209
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    if-ne v1, p1, :cond_0

    return-object v1

    :cond_0
    if-nez v1, :cond_9

    .line 218
    iget-object v1, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    .line 219
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v2

    .line 221
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    if-ne v0, v3, :cond_1

    const/4 v0, 0x0

    goto :goto_2

    .line 223
    :cond_1
    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    if-ne v0, v3, :cond_2

    .line 224
    invoke-virtual {v1}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result v0

    goto :goto_2

    .line 225
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_6

    move v3, v4

    :goto_0
    if-ge v3, v2, :cond_8

    .line 228
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/sections/Section;

    invoke-virtual {v5}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v5

    .line 229
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->isIdSection()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Lcom/reandroid/dex/sections/SectionType;->isIdSection()Z

    move-result v6

    if-nez v6, :cond_4

    .line 230
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/SectionType;->isDataSection()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v5}, Lcom/reandroid/dex/sections/SectionType;->isDataSection()Z

    move-result v5

    if-eqz v5, :cond_5

    :cond_4
    add-int/lit8 v4, v4, 0x1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 236
    :cond_6
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result v0

    move v3, v4

    :goto_1
    if-ge v3, v2, :cond_8

    .line 238
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/sections/Section;

    invoke-virtual {v5}, Lcom/reandroid/dex/sections/Section;->getOffset()I

    move-result v5

    if-le v0, v5, :cond_7

    add-int/lit8 v4, v4, 0x1

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_8
    move v0, v4

    .line 244
    :goto_2
    invoke-virtual {v1, v0, p1}, Lcom/reandroid/arsc/container/BlockList;->add(ILcom/reandroid/arsc/base/Block;)V

    .line 245
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->typeMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 214
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Already contains section type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", existing = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", section = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clear()V
    .locals 2

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getSections()Ljava/util/Iterator;

    move-result-object v0

    .line 275
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 276
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/Section;

    .line 277
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/sections/Section;->onRemove(Lcom/reandroid/dex/sections/SectionList;)V

    goto :goto_0

    .line 279
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->clearChildes()V

    .line 280
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->typeMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearDuplicateData()I
    .locals 5

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->refresh()V

    .line 104
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->getRemoveOrderList()[Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    .line 105
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 106
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 108
    invoke-virtual {v4}, Lcom/reandroid/dex/sections/Section;->clearDuplicates()I

    move-result v4

    add-int/2addr v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->refresh()V

    :cond_2
    return v3
.end method

.method public clearEmptySections()I
    .locals 4

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getSections()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v0

    .line 130
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/sections/Section;

    .line 131
    invoke-virtual {v2}, Lcom/reandroid/dex/sections/Section;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 132
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/sections/SectionList;->remove(Lcom/reandroid/dex/sections/Section;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public clearPoolMap()V
    .locals 1

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/Section;

    .line 290
    invoke-virtual {v0}, Lcom/reandroid/dex/sections/Section;->clearPoolMap()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clearPoolMap(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 283
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/Section;->clearPoolMap()V

    :cond_0
    return-void
.end method

.method public clearUnused()I
    .locals 5

    .line 118
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->getRemoveOrderList()[Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    .line 119
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 120
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 122
    invoke-virtual {v4}, Lcom/reandroid/dex/sections/Section;->clearUnused()I

    move-result v4

    add-int/2addr v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method public contains(Lcom/reandroid/dex/key/Key;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 442
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/sections/SectionType;->getSectionType(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 444
    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/sections/SectionList;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0

    .line 446
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown key type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method varargs ensureInitialized([Lcom/reandroid/dex/sections/SectionType;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 408
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->isReading()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    array-length v0, p1

    if-eqz v0, :cond_2

    .line 411
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    .line 413
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/dex/sections/SectionList;->ensureMapList(Lcom/reandroid/dex/sections/Section;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 416
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/MapList;->linkHeader(Lcom/reandroid/dex/header/DexHeader;)V

    :cond_2
    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)Lcom/reandroid/dex/id/ClassId;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSectionItem(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    .line 611
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/ClassId;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliClass;)V

    return-object p0
.end method

.method public get(I)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;"
        }
    .end annotation

    .line 435
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/Section;

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 48
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->get(I)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 479
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->size()I

    move-result p0

    return p0
.end method

.method public getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;
    .locals 0

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    return-object p0

    .line 201
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexContainerBlock;

    return-object p0
.end method

.method public getHeader()Lcom/reandroid/dex/header/DexHeader;
    .locals 0

    .line 249
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->dexHeader:Lcom/reandroid/dex/header/DexHeader;

    return-object p0
.end method

.method public getIdSections()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/IdSection<",
            "*>;>;"
        }
    .end annotation

    .line 475
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    const-class v0, Lcom/reandroid/dex/sections/IdSection;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public getLayoutBlock()Lcom/reandroid/dex/sections/DexLayoutBlock;
    .locals 1

    .line 204
    const-class v0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    return-object p0
.end method

.method public getLoaded(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;",
            "Lcom/reandroid/dex/key/Key;",
            ")TT1;"
        }
    .end annotation

    .line 345
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 347
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/Section;->getSectionItem(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMapList()Lcom/reandroid/dex/sections/MapList;
    .locals 0

    .line 252
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    return-object p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 491
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->baseOffset:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 390
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 394
    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    if-eq p1, v0, :cond_2

    .line 397
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getMapList()Lcom/reandroid/dex/sections/MapList;

    move-result-object v0

    .line 398
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/sections/MapList;->getOrCreate(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/MapItem;

    move-result-object p1

    .line 399
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/MapItem;->createNewSection()Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    .line 400
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->add(Lcom/reandroid/dex/sections/Section;)Lcom/reandroid/dex/sections/Section;

    .line 401
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->isReading()Z

    move-result v1

    if-nez v1, :cond_1

    .line 402
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->getR8Order()[Lcom/reandroid/dex/sections/SectionType;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortSection([Lcom/reandroid/dex/sections/SectionType;)V

    .line 403
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/MapItem;->link(Lcom/reandroid/dex/header/DexHeader;)V

    :cond_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method getOwnedSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    .line 379
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->typeMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/Section;

    return-object p0
.end method

.method public getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/sections/Section<",
            "TT1;>;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 354
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getOwnedSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-nez v0, :cond_0

    .line 355
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/SectionType;->isSharedSection()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 356
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->getForeignSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSectionList()Lcom/reandroid/dex/sections/SectionList;
    .locals 0

    return-object p0
.end method

.method public getSections()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;>;"
        }
    .end annotation

    .line 472
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/container/BlockList;->arrayIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSharedSections()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;>;"
        }
    .end annotation

    .line 482
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    new-instance v0, Lcom/reandroid/dex/sections/SectionList$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/sections/SectionList$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/container/BlockList;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public indexOf(Lcom/reandroid/dex/sections/Section;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)I"
        }
    .end annotation

    .line 431
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->indexOf(Lcom/reandroid/arsc/base/Block;)I

    move-result p0

    return p0
.end method

.method public isReading()Z
    .locals 0

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getDexContainerBlock()Lcom/reandroid/dex/sections/DexContainerBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/DexContainerBlock;->isReading()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;>;"
        }
    .end annotation

    .line 487
    invoke-static {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public keyChangedInternal(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/common/SectionItem;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Lcom/reandroid/dex/key/Key;",
            ")V"
        }
    .end annotation

    .line 457
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 461
    invoke-virtual {v0, p1, p3}, Lcom/reandroid/dex/sections/Section;->keyChanged(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/key/Key;)Z

    .line 462
    sget-object p1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p2, p1, :cond_0

    .line 463
    sget-object p1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, p1, p3}, Lcom/reandroid/dex/sections/SectionList;->getLoaded(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    if-eqz p0, :cond_0

    .line 466
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    :cond_0
    return-void
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/id/ClassId;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 522
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const-string v1, "Null class id"

    invoke-interface {p1, p0, p2, v1}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;Ljava/lang/String;)V

    return v0

    .line 525
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-nez v1, :cond_1

    .line 526
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const-string v1, "Destroyed class id"

    invoke-interface {p1, p0, p2, v1}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;Ljava/lang/String;)V

    return v0

    .line 529
    :cond_1
    const-class v1, Lcom/reandroid/dex/sections/SectionList;

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/id/ClassId;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_2

    .line 530
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const-string v1, "Class id is on same section"

    invoke-interface {p1, p0, p2, v1}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;Ljava/lang/String;)V

    return v0

    .line 533
    :cond_2
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Lcom/reandroid/dex/sections/MergeOptions;->skipMerging(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    .line 536
    :cond_3
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/reandroid/dex/sections/SectionList;->contains(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 537
    invoke-interface {p1, p2}, Lcom/reandroid/dex/sections/MergeOptions;->onDuplicate(Lcom/reandroid/dex/id/ClassId;)V

    return v0

    .line 540
    :cond_4
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->listUsedIds()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v1

    .line 541
    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->canAddAll(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 542
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-interface {p1, p0, p2}, Lcom/reandroid/dex/sections/MergeOptions;->onDexFull(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;)V

    return v0

    .line 545
    :cond_5
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    .line 547
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    .line 548
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/id/ClassId;->merge(Lcom/reandroid/dex/id/ClassId;)V

    .line 549
    invoke-interface {p1}, Lcom/reandroid/dex/sections/MergeOptions;->relocateClass()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 550
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->removeSelf()V

    .line 552
    :cond_6
    invoke-virtual {p2}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeSuccess(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)V

    const/4 p0, 0x1

    return p0
.end method

.method public merge(Lcom/reandroid/dex/sections/MergeOptions;Lcom/reandroid/dex/sections/SectionList;)Z
    .locals 9

    const/4 v0, 0x0

    if-ne p2, p0, :cond_0

    .line 557
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const-string v1, "Can not merge with self"

    invoke-interface {p1, p0, p2, v1}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/sections/SectionList;Ljava/lang/String;)V

    return v0

    .line 560
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/SectionList;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    if-nez v1, :cond_1

    .line 561
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/DexLayoutBlock;

    const-string v1, "Destroyed section list"

    invoke-interface {p1, p0, p2, v1}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeError(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/sections/SectionList;Ljava/lang/String;)V

    return v0

    .line 564
    :cond_1
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p2, v1}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object p2

    if-eqz p2, :cond_8

    .line 565
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result v1

    if-eqz v1, :cond_8

    .line 570
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getOrCreateSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v1

    .line 571
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/Section;->getItemArray()Lcom/reandroid/dex/sections/SectionArray;

    move-result-object v2

    .line 572
    invoke-virtual {v2}, Lcom/reandroid/dex/base/BlockListArray;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    move v5, v0

    :goto_0
    if-ltz v3, :cond_6

    .line 574
    invoke-virtual {v2, v3}, Lcom/reandroid/dex/base/BlockListArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v6

    check-cast v6, Lcom/reandroid/dex/id/ClassId;

    .line 575
    invoke-virtual {v6}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v7

    .line 576
    invoke-interface {p1, v6, v7}, Lcom/reandroid/dex/sections/MergeOptions;->skipMerging(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 579
    invoke-virtual {v1, v7}, Lcom/reandroid/dex/sections/Section;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 580
    invoke-interface {p1, v6}, Lcom/reandroid/dex/sections/MergeOptions;->onDuplicate(Lcom/reandroid/dex/id/ClassId;)V

    goto :goto_1

    .line 583
    :cond_2
    invoke-virtual {v6}, Lcom/reandroid/dex/id/ClassId;->listUsedIds()Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object v8

    .line 584
    invoke-direct {p0, v8}, Lcom/reandroid/dex/sections/SectionList;->canAddAll(Ljava/util/Collection;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 586
    const-class v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-interface {p1, v1, v6}, Lcom/reandroid/dex/sections/MergeOptions;->onDexFull(Lcom/reandroid/dex/sections/DexLayoutBlock;Lcom/reandroid/dex/id/ClassId;)V

    goto :goto_2

    .line 589
    :cond_3
    invoke-virtual {v6}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/reandroid/dex/sections/Section;->getOrCreate(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/common/SectionItem;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/id/ClassId;

    .line 590
    invoke-virtual {v5, v6}, Lcom/reandroid/dex/id/ClassId;->merge(Lcom/reandroid/dex/id/ClassId;)V

    .line 591
    invoke-interface {p1, v6, v7}, Lcom/reandroid/dex/sections/MergeOptions;->onMergeSuccess(Lcom/reandroid/dex/id/ClassId;Lcom/reandroid/dex/key/TypeKey;)V

    .line 592
    invoke-interface {p1}, Lcom/reandroid/dex/sections/MergeOptions;->relocateClass()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 593
    invoke-virtual {v6}, Lcom/reandroid/dex/id/ClassId;->removeSelf()V

    :cond_4
    move v5, v4

    :cond_5
    :goto_1
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_6
    move v0, v4

    .line 597
    :goto_2
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/Section;->getCount()I

    move-result p1

    if-nez p1, :cond_7

    .line 598
    invoke-virtual {p2}, Lcom/reandroid/dex/sections/Section;->getSectionList()Lcom/reandroid/dex/sections/SectionList;

    move-result-object p1

    .line 599
    const-class p2, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 600
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/sections/SectionList;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/sections/DexLayoutBlock;

    .line 601
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->clear()V

    :cond_7
    if-eqz v5, :cond_8

    .line 604
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->sortStrings()Z

    .line 605
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->refresh()V

    :cond_8
    return v0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/sections/SectionList;->readSections(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 141
    invoke-super {p0}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onRefreshed()V

    .line 142
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->refresh()V

    return-void
.end method

.method readSections(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->getHeader()Lcom/reandroid/dex/header/DexHeader;

    move-result-object v1

    .line 152
    invoke-virtual {v1}, Lcom/reandroid/dex/header/DexHeader;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    .line 153
    invoke-direct {p0, p1}, Lcom/reandroid/dex/sections/SectionList;->readSpecialSections(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 154
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionList;->readBody(Lcom/reandroid/arsc/io/BlockReader;Ljava/util/function/Predicate;)V

    .line 155
    invoke-virtual {v1}, Lcom/reandroid/dex/header/DexHeader;->getFileSize()I

    move-result p0

    add-int/2addr v0, p0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    return-void
.end method

.method public refreshFull()V
    .locals 4

    .line 300
    invoke-static {}, Lcom/reandroid/dex/sections/SectionType;->getSortSectionsOrder()[Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    .line 301
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 302
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/sections/SectionList;->getSection(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/sections/Section;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 304
    invoke-virtual {v3}, Lcom/reandroid/dex/sections/Section;->refreshFull()V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 307
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearDuplicateData()I

    .line 308
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearEmptySections()I

    move-result v0

    if-eqz v0, :cond_2

    .line 309
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->refresh()V

    :cond_2
    return-void
.end method

.method public remove(Lcom/reandroid/dex/sections/Section;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/Section<",
            "*>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 259
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Section;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    .line 260
    iget-object v1, p0, Lcom/reandroid/dex/sections/SectionList;->typeMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_1

    :cond_0
    return-void

    .line 263
    :cond_1
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/sections/Section;->onRemove(Lcom/reandroid/dex/sections/SectionList;)V

    .line 264
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/BlockList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public shrink()I
    .locals 2

    const/4 v0, 0x0

    .line 92
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearDuplicateData()I

    move-result v1

    if-nez v1, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionList;->clearEmptySections()I

    move-result p0

    add-int/2addr v0, p0

    return v0

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public sortSection([Lcom/reandroid/dex/sections/SectionType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)V"
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lcom/reandroid/dex/sections/SectionList;->sectionArray:Lcom/reandroid/arsc/container/BlockList;

    new-instance v1, Lcom/reandroid/dex/sections/SectionList$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/reandroid/dex/sections/SectionList$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, v1}, Lcom/reandroid/dex/sections/SectionType;->comparator([Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/container/BlockList;->sort(Ljava/util/Comparator;)Z

    .line 296
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionList;->mapList:Lcom/reandroid/dex/sections/MapList;

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/MapList;->sort()V

    return-void
.end method

.method public sortStrings()Z
    .locals 3

    .line 313
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_DATA:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v0

    .line 314
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v0, v2

    .line 317
    :cond_0
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v0, v2

    .line 320
    :cond_1
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v0, v2

    .line 323
    :cond_2
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v0, v2

    .line 326
    :cond_3
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v0, v2

    .line 329
    :cond_4
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result v1

    if-eqz v1, :cond_5

    move v0, v2

    .line 332
    :cond_5
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/sections/SectionList;->sortItems(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method transferSharedSectionsFrom(Lcom/reandroid/dex/sections/SectionList;)V
    .locals 2

    if-eq p1, p0, :cond_0

    .line 495
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/SectionList;->getSharedSections()Ljava/util/Iterator;

    move-result-object v0

    .line 496
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 497
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/Section;

    invoke-direct {p0, p1, v1}, Lcom/reandroid/dex/sections/SectionList;->transferSharedSection(Lcom/reandroid/dex/sections/SectionList;Lcom/reandroid/dex/sections/Section;)V

    goto :goto_0

    :cond_0
    return-void
.end method
