.class public abstract Lcom/reandroid/arsc/pool/StringPool;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "StringPool.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/arsc/item/StringItem;",
        ">",
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/StringPoolHeader;",
        ">;",
        "Ljava/lang/Iterable<",
        "TT;>;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/list/StringItemList<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final mArrayStyles:Lcom/reandroid/arsc/list/StyleItemList;

.field private final mLock:Ljava/lang/Object;

.field private final poolMap:Lcom/reandroid/utils/collection/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/MultiMap<",
            "Ljava/lang/String;",
            "TT;>;"
        }
    .end annotation
.end field

.field private stringLinkLocked:Z


# direct methods
.method constructor <init>(ZLcom/reandroid/arsc/item/StringCreator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/reandroid/arsc/item/StringCreator<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 104
    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/arsc/pool/StringPool;-><init>(ZZLcom/reandroid/arsc/item/StringCreator;)V

    return-void
.end method

.method constructor <init>(ZZLcom/reandroid/arsc/item/StringCreator;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lcom/reandroid/arsc/item/StringCreator<",
            "TT;>;)V"
        }
    .end annotation

    .line 57
    new-instance v0, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-direct {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;-><init>()V

    const/4 v1, 0x6

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 49
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/pool/StringPool;->mLock:Ljava/lang/Object;

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/header/StringPoolHeader;

    const/4 v1, 0x0

    .line 60
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setEncodingChangedListener(Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;)V

    .line 61
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setUtf8(Z)V

    .line 63
    new-instance p1, Lcom/reandroid/arsc/list/OffsetReferenceList;

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getCountStrings()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v1

    sget-object v2, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p1, v1, v2}, Lcom/reandroid/arsc/list/OffsetReferenceList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    .line 67
    new-instance v1, Lcom/reandroid/arsc/list/OffsetReferenceList;

    .line 68
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getCountStyles()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v2

    sget-object v3, Lcom/reandroid/arsc/item/OffsetItem;->CREATOR_OFFSET32:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/list/OffsetReferenceList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    .line 71
    new-instance v2, Lcom/reandroid/arsc/item/AlignItem;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/reandroid/arsc/item/AlignItem;-><init>(Z)V

    .line 73
    new-instance v3, Lcom/reandroid/arsc/list/StringItemList;

    invoke-direct {v3, v2, v0, p1, p3}, Lcom/reandroid/arsc/list/StringItemList;-><init>(Lcom/reandroid/arsc/item/AlignItem;Lcom/reandroid/arsc/header/StringPoolHeader;Lcom/reandroid/arsc/list/OffsetReferenceList;Lcom/reandroid/arsc/item/StringCreator;)V

    iput-object v3, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    .line 79
    new-instance p3, Lcom/reandroid/arsc/list/StyleItemList;

    .line 80
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getStartStyles()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v4

    invoke-direct {p3, v4, v1}, Lcom/reandroid/arsc/list/StyleItemList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/list/OffsetReferenceList;)V

    iput-object p3, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStyles:Lcom/reandroid/arsc/list/StyleItemList;

    .line 83
    new-instance v4, Lcom/reandroid/arsc/list/StyleItemListEnd;

    invoke-virtual {v0}, Lcom/reandroid/arsc/header/StringPoolHeader;->getCountStyles()Lcom/reandroid/arsc/item/IntegerItem;

    move-result-object v0

    invoke-direct {v4, v0}, Lcom/reandroid/arsc/list/StyleItemListEnd;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 85
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 86
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/pool/StringPool;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 87
    invoke-virtual {p0, v3}, Lcom/reandroid/arsc/pool/StringPool;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 88
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/pool/StringPool;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 89
    invoke-virtual {p0, p3}, Lcom/reandroid/arsc/pool/StringPool;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 90
    invoke-virtual {p0, v4}, Lcom/reandroid/arsc/pool/StringPool;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 92
    iput-boolean p2, p0, Lcom/reandroid/arsc/pool/StringPool;->stringLinkLocked:Z

    .line 94
    new-instance p1, Lcom/reandroid/utils/collection/MultiMap;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/MultiMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    .line 95
    new-instance p0, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p0}, Lcom/reandroid/utils/collection/MultiMap;->setFavouriteObjectsSorter(Ljava/util/Comparator;)V

    return-void
.end method

.method private containsInternal(Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 372
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda6;-><init>(Lcom/reandroid/arsc/item/StringItem;)V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/MultiMap;->containsValue(Ljava/lang/Object;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private getUnusedStringsFilter()Ljava/util/function/Predicate;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    .line 197
    new-instance p0, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda2;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$compressDuplicates$1(Ljava/util/List;)V
    .locals 3

    const/4 v0, 0x0

    .line 180
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/StringItem;

    const/4 v1, 0x1

    .line 181
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 182
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/StringItem;

    .line 183
    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/item/StringItem;->transferReferences(Lcom/reandroid/arsc/item/StringItem;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$containsInternal$4(Lcom/reandroid/arsc/item/StringItem;Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 0

    .line 373
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/StringItem;->compareTo(Lcom/reandroid/arsc/item/StringItem;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getOrCreate$3(Ljava/lang/String;Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 0

    .line 260
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/item/StringItem;->equalsValue(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getUnusedStringsFilter$2(Lcom/reandroid/arsc/item/StringItem;)Z
    .locals 0

    .line 197
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->hasReference()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$new$0(Lcom/reandroid/arsc/item/StringItem;Lcom/reandroid/arsc/item/StringItem;)I
    .locals 1

    .line 96
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->compareTo(Lcom/reandroid/arsc/item/StringItem;)I

    move-result v0

    if-nez v0, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compareUnsigned(II)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method private reloadPoolMap()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 172
    iget-object v0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    .line 173
    iget-object v0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/MultiMap;->setInitialSize(I)V

    .line 174
    iget-object v0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    new-instance v1, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/utils/collection/MultiMap;->putAll(Ljava/util/function/Function;Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addStrings(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 163
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 166
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 167
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/StringPool;->createNewString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StyleItemList;->clear()V

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StringItemList;->clear()V

    .line 123
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/MultiMap;->clear()V

    return-void
.end method

.method public compressDuplicates()V
    .locals 2

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 179
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/utils/collection/MultiMap;->findDuplicates(Ljava/util/Comparator;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 0

    .line 217
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final countStyles()I
    .locals 0

    .line 309
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStyles:Lcom/reandroid/arsc/list/StyleItemList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->size()I

    move-result p0

    return p0
.end method

.method public countUnused()I
    .locals 1

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool;->getUnusedStringsFilter()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/list/StringItemList;->countIf(Ljava/util/function/Predicate;)I

    move-result p0

    return p0
.end method

.method public createNewString()Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 305
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->createNext()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StringItem;

    return-object p0
.end method

.method public createNewString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->createNewString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    .line 301
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->set(Ljava/lang/String;)V

    return-object p0
.end method

.method public ensureStringLinkUnlockedInternal()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/reandroid/arsc/pool/StringPool;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 134
    :try_start_0
    iget-boolean v1, p0, Lcom/reandroid/arsc/pool/StringPool;->stringLinkLocked:Z

    if-nez v1, :cond_0

    .line 135
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 137
    iput-boolean v1, p0, Lcom/reandroid/arsc/pool/StringPool;->stringLinkLocked:Z

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->linkStrings()V

    .line 139
    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool;->reloadPoolMap()V

    .line 140
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 367
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/list/StringItemList;->fromJson(Lcom/reandroid/json/JSONArray;)V

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->refresh()V

    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 46
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public final get(I)Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 112
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StringItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StringItem;

    return-object p0
.end method

.method public final get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)TT;"
        }
    .end annotation

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    if-nez p1, :cond_0

    .line 251
    sget-object p1, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    .line 253
    :cond_0
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/MultiMap;->get(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StringItem;

    return-object p0
.end method

.method public final getAll(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 246
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    if-nez p1, :cond_0

    .line 243
    sget-object p1, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->getAll(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    new-instance p1, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 246
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->getAll(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getBytes()[B
    .locals 2

    .line 349
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    .line 350
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/StringPoolHeader;->getChunkSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    .line 352
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/pool/StringPool;->writeBytes(Ljava/io/OutputStream;)I

    .line 353
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 356
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 0

    .line 318
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->isUtf8()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 319
    const-string p0, "utf-8"

    return-object p0

    .line 321
    :cond_0
    const-string p0, "utf-16"

    return-object p0
.end method

.method public final getLast()Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 230
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->getLast()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StringItem;

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/arsc/item/StringItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/json/JSONObject;",
            ")TT;"
        }
    .end annotation

    .line 278
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 279
    sget-object v0, Lcom/reandroid/arsc/item/StringItem;->NAME_style:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lcom/reandroid/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 281
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->createNewString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    .line 282
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->set(Lcom/reandroid/json/JSONObject;)V

    .line 283
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StringItem;->getStyleDocument()Lcom/reandroid/xml/StyleDocument;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 285
    invoke-virtual {v1}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 287
    invoke-virtual {v0}, Lcom/reandroid/arsc/item/StringItem;->hasReference()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 288
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->set(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 289
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/StringItem;->setNull(Z)V

    :cond_0
    return-object p0

    :cond_1
    return-object v0

    .line 296
    :cond_2
    sget-object v0, Lcom/reandroid/arsc/item/StringItem;->NAME_string:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Lcom/reandroid/xml/StyleDocument;)Lcom/reandroid/arsc/item/StringItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/xml/StyleDocument;",
            ")TT;"
        }
    .end annotation

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 268
    invoke-virtual {p1}, Lcom/reandroid/xml/StyleDocument;->getXml()Ljava/lang/String;

    move-result-object v0

    .line 269
    new-instance v1, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/pool/StringPool;->get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 273
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->createNewString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    .line 274
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->set(Lcom/reandroid/xml/StyleDocument;)V

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 259
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 260
    new-instance v0, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/arsc/pool/StringPool;->get(Ljava/lang/String;Ljava/util/function/Predicate;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 262
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->createNewString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public final getString(Ljava/lang/String;)Lcom/reandroid/arsc/item/StringItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 256
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/item/StringItem;

    return-object p0
.end method

.method public getStrings()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/reandroid/arsc/pool/StringPool$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getStringsArray()Lcom/reandroid/arsc/list/StringItemList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/list/StringItemList<",
            "TT;>;"
        }
    .end annotation

    .line 203
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    return-object p0
.end method

.method public getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;
    .locals 0

    .line 200
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStyles:Lcom/reandroid/arsc/list/StyleItemList;

    return-object p0
.end method

.method public getUsers(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Lcom/reandroid/arsc/base/Block;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 233
    new-instance v0, Lcom/reandroid/arsc/pool/StringPool$1;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/pool/StringPool;->getAll(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p2

    invoke-direct {v0, p0, p2, p1}, Lcom/reandroid/arsc/pool/StringPool$1;-><init>(Lcom/reandroid/arsc/pool/StringPool;Ljava/util/Iterator;Ljava/lang/Class;)V

    return-object v0
.end method

.method public isEmpty()Z
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isStringLinkLocked()Z
    .locals 0

    .line 130
    iget-boolean p0, p0, Lcom/reandroid/arsc/pool/StringPool;->stringLinkLocked:Z

    return p0
.end method

.method public isUtf8()Z
    .locals 0

    .line 312
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p0}, Lcom/reandroid/arsc/header/StringPoolHeader;->isUtf8()Z

    move-result p0

    return p0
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

    .line 109
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method linkStrings()V
    .locals 0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->linkStyleStringsInternal()V

    return-void
.end method

.method public linkStylesInternal()V
    .locals 6

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object v0

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v1

    .line 148
    invoke-virtual {v1}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result v2

    invoke-virtual {v0}, Lcom/reandroid/arsc/list/StyleItemList;->size()I

    move-result v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 150
    invoke-virtual {v0, v3}, Lcom/reandroid/arsc/list/StyleItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v4

    check-cast v4, Lcom/reandroid/arsc/item/StyleItem;

    .line 151
    invoke-virtual {v1, v3}, Lcom/reandroid/arsc/list/StringItemList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v5

    check-cast v5, Lcom/reandroid/arsc/item/StringItem;

    .line 152
    invoke-virtual {v5, v4}, Lcom/reandroid/arsc/item/StringItem;->linkStyleItemInternal(Lcom/reandroid/arsc/item/StyleItem;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->linkStyleStringsInternal()V

    return-void
.end method

.method public listUnused()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool;->getUnusedStringsFilter()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/list/StringItemList;->subListIf(Ljava/util/function/Predicate;)Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/reandroid/arsc/pool/StringPool;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/pool/StringPool<",
            "TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 376
    invoke-virtual {p1}, Lcom/reandroid/arsc/pool/StringPool;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 379
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 380
    invoke-virtual {p1}, Lcom/reandroid/arsc/pool/StringPool;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/StringItem;

    .line 381
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/pool/StringPool;->containsInternal(Lcom/reandroid/arsc/item/StringItem;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 382
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->createNewString()Lcom/reandroid/arsc/item/StringItem;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/item/StringItem;->merge(Lcom/reandroid/arsc/item/StringItem;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onChunkLoaded()V
    .locals 0

    .line 338
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->linkStylesInternal()V

    .line 339
    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool;->reloadPoolMap()V

    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method public onPreAddInternal(ILcom/reandroid/arsc/item/StringItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    return-void
.end method

.method protected onPreRefresh()V
    .locals 0

    .line 329
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onPreRefresh()V

    .line 330
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    return-void
.end method

.method public onSortedInternal()V
    .locals 0

    .line 345
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStyleArray()Lcom/reandroid/arsc/list/StyleItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StyleItemList;->sort()Z

    return-void
.end method

.method public onStringChanged(Ljava/lang/String;Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    .line 220
    iget-boolean v0, p0, Lcom/reandroid/arsc/pool/StringPool;->stringLinkLocked:Z

    if-nez v0, :cond_0

    .line 221
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p2}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/reandroid/utils/collection/MultiMap;->updateKey(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public onStringRemoved(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 225
    iget-boolean v0, p0, Lcom/reandroid/arsc/pool/StringPool;->stringLinkLocked:Z

    if-nez v0, :cond_0

    .line 226
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->poolMap:Lcom/reandroid/utils/collection/MultiMap;

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/StringItem;->getXml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/utils/collection/MultiMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/item/StringItem;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/ReferenceItem;",
            ")TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 209
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/arsc/item/ReferenceItem;->get()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/pool/StringPool;->get(I)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 211
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/StringItem;->removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V

    return-object p0

    :cond_1
    return-object v0
.end method

.method public removeString(Lcom/reandroid/arsc/item/StringItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StringItemList;->remove(Lcom/reandroid/arsc/base/Block;)Z

    return-void
.end method

.method public removeUnusedStrings()Z
    .locals 1

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object v0

    invoke-direct {p0}, Lcom/reandroid/arsc/pool/StringPool;->getUnusedStringsFilter()Ljava/util/function/Predicate;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/list/StringItemList;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 324
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "utf-16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/pool/StringPool;->setUtf8(Z)V

    return-void
.end method

.method public setUtf8(Z)V
    .locals 0

    .line 315
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/header/StringPoolHeader;->setUtf8(Z)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/reandroid/arsc/pool/StringPool;->mArrayStrings:Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->size()I

    move-result p0

    return p0
.end method

.method public sort()V
    .locals 0

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->ensureStringLinkUnlockedInternal()V

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->sort()V

    return-void
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 0

    .line 360
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->getStringsArray()Lcom/reandroid/arsc/list/StringItemList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/list/StringItemList;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/pool/StringPool;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method
