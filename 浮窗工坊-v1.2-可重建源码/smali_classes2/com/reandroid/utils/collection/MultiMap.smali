.class public Lcom/reandroid/utils/collection/MultiMap;
.super Ljava/lang/Object;
.source "MultiMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/collection/MultiMap$EntryList;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private favouriteObjectsSorter:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-TV;>;"
        }
    .end annotation
.end field

.field private initialSize:I

.field private final mLock:Ljava/lang/Object;

.field private map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    return-void
.end method

.method private combine(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    if-eq p1, p2, :cond_1

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    if-nez p2, :cond_2

    :cond_1
    return-object p1

    .line 275
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_3

    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v3

    .line 276
    :goto_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-ne v4, v1, :cond_4

    move v1, v2

    goto :goto_1

    :cond_4
    move v1, v3

    :goto_1
    if-nez v0, :cond_7

    if-nez v1, :cond_5

    .line 278
    new-instance v0, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 279
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/MultiMap;->sortFavourites(Ljava/util/List;)Z

    return-object v0

    .line 291
    :cond_5
    check-cast p2, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 292
    invoke-virtual {p2, p1}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 293
    invoke-virtual {p2, p1}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->add(Ljava/lang/Object;)Z

    .line 294
    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/MultiMap;->sortFavourites(Ljava/util/List;)Z

    :cond_6
    return-object p2

    :cond_7
    if-nez v1, :cond_9

    .line 283
    check-cast p1, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 284
    invoke-virtual {p1, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 285
    invoke-virtual {p1, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->add(Ljava/lang/Object;)Z

    .line 286
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->sortFavourites(Ljava/util/List;)Z

    :cond_8
    return-object p1

    .line 298
    :cond_9
    check-cast p1, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 299
    check-cast p2, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 301
    invoke-virtual {p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_a
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 302
    invoke-virtual {p1, v0}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->containsExact(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 303
    invoke-virtual {p1, v0}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->add(Ljava/lang/Object;)Z

    move v3, v2

    goto :goto_2

    :cond_b
    if-eqz v3, :cond_c

    .line 308
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/MultiMap;->sortFavourites(Ljava/util/List;)Z

    :cond_c
    return-object p1
.end method

.method private getFromEntryList(Ljava/lang/Object;Lcom/reandroid/utils/collection/MultiMap$EntryList;Ljava/util/function/Predicate;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Lcom/reandroid/utils/collection/MultiMap$EntryList<",
            "*>;",
            "Ljava/util/function/Predicate<",
            "-TV;>;)TV;"
        }
    .end annotation

    .line 419
    invoke-virtual {p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 420
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p3, :cond_1

    .line 425
    invoke-virtual {p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->getFirst()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 427
    :cond_1
    invoke-virtual {p2, p3}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private getInitializedMap()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "TK;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez v0, :cond_1

    .line 381
    iget v0, p0, Lcom/reandroid/utils/collection/MultiMap;->initialSize:I

    if-nez v0, :cond_0

    .line 383
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    goto :goto_0

    .line 385
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    move-object v0, v1

    .line 387
    :goto_0
    iput-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    :cond_1
    return-object v0
.end method

.method private processDuplicateValues(Ljava/util/Comparator;Ljava/util/function/Consumer;Lcom/reandroid/utils/collection/MultiMap$EntryList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TV;>;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "TV;>;>;",
            "Lcom/reandroid/utils/collection/MultiMap$EntryList<",
            "TV;>;)V"
        }
    .end annotation

    .line 58
    invoke-virtual {p3}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_5

    .line 63
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0, p3}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    .line 64
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p3

    .line 65
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/MultiMap;->sortFavourites(Ljava/util/List;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 66
    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->sort(Ljava/util/Comparator;)V

    :cond_0
    const/4 p0, 0x0

    .line 69
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    add-int/lit8 v1, p3, -0x1

    .line 70
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, p0, v1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-nez v1, :cond_1

    .line 71
    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 75
    :cond_1
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1, p3}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 76
    invoke-virtual {v1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-ge v3, p3, :cond_4

    .line 78
    invoke-virtual {v0, v3}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 79
    invoke-interface {p1, p0, v4}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    if-eqz p0, :cond_3

    .line 81
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    if-le p0, v2, :cond_2

    .line 82
    invoke-interface {p2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 84
    :cond_2
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->clearTemporarily()V

    .line 86
    :cond_3
    invoke-virtual {v1, v4}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move-object p0, v4

    goto :goto_0

    .line 89
    :cond_4
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    if-le p0, v2, :cond_5

    .line 90
    invoke-interface {p2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method private putUnlocked(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 115
    invoke-direct {p0}, Lcom/reandroid/utils/collection/MultiMap;->getInitializedMap()Ljava/util/Map;

    move-result-object v0

    .line 116
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 118
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 121
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne v2, v3, :cond_1

    .line 122
    check-cast v1, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 123
    invoke-virtual {v1, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->containsExact(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 124
    invoke-virtual {v1, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->add(Ljava/lang/Object;)Z

    .line 125
    invoke-direct {p0, v1}, Lcom/reandroid/utils/collection/MultiMap;->sortFavourites(Ljava/util/List;)Z

    return-void

    .line 128
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 129
    invoke-direct {p0, v1, p2}, Lcom/reandroid/utils/collection/MultiMap;->combine(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 130
    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method private sortFavourites(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 393
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->favouriteObjectsSorter:Ljava/util/Comparator;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_1

    .line 397
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    .line 400
    invoke-interface {p1, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method


# virtual methods
.method public clear()V
    .locals 3

    .line 358
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 359
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-eqz v1, :cond_1

    .line 361
    iget v2, p0, Lcom/reandroid/utils/collection/MultiMap;->initialSize:I

    if-nez v2, :cond_0

    .line 362
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    iput v2, p0, Lcom/reandroid/utils/collection/MultiMap;->initialSize:I

    :cond_0
    const/4 v2, 0x0

    .line 364
    iput-object v2, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    .line 365
    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 367
    :cond_1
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

.method public containsKey(Ljava/lang/Object;)Z
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 222
    :try_start_0
    monitor-exit v0

    return v1

    .line 224
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_1

    .line 226
    monitor-exit v0

    return v1

    .line 228
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 229
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public containsValue(Ljava/lang/Object;Ljava/util/function/Predicate;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/function/Predicate<",
            "-TV;>;)Z"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 235
    :try_start_0
    monitor-exit v0

    return v1

    .line 237
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_1

    .line 239
    monitor-exit v0

    return v1

    .line 241
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    .line 243
    monitor-exit v0

    return v1

    .line 245
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v1, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne p1, v1, :cond_3

    .line 246
    check-cast p0, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 247
    invoke-virtual {p0, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->containsIf(Ljava/util/function/Predicate;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 249
    :cond_3
    invoke-interface {p2, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 250
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public findDuplicates(Ljava/util/Comparator;Ljava/util/function/Consumer;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TV;>;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "TV;>;>;)V"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 36
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-eqz v1, :cond_3

    .line 37
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 40
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    .line 41
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 42
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 46
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-class v5, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne v4, v5, :cond_0

    .line 47
    check-cast v3, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 48
    invoke-virtual {v3}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    const/4 v4, 0x0

    .line 49
    invoke-virtual {v3, v4}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 51
    :cond_1
    invoke-direct {p0, p1, p2, v3}, Lcom/reandroid/utils/collection/MultiMap;->processDuplicateValues(Ljava/util/Comparator;Ljava/util/function/Consumer;Lcom/reandroid/utils/collection/MultiMap$EntryList;)V

    goto :goto_0

    .line 55
    :cond_2
    monitor-exit v0

    return-void

    .line 38
    :cond_3
    monitor-exit v0

    return-void

    .line 55
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 332
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/utils/collection/MultiMap;->get(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Ljava/util/function/Predicate<",
            "-TV;>;)TV;"
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 337
    :try_start_0
    monitor-exit v0

    return-object v1

    .line 339
    :cond_0
    iget-object v2, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez v2, :cond_1

    .line 341
    monitor-exit v0

    return-object v1

    .line 343
    :cond_1
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    .line 345
    monitor-exit v0

    return-object v1

    .line 347
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-class v4, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne v3, v4, :cond_3

    .line 348
    check-cast v2, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    invoke-direct {p0, p1, v2, p2}, Lcom/reandroid/utils/collection/MultiMap;->getFromEntryList(Ljava/lang/Object;Lcom/reandroid/utils/collection/MultiMap$EntryList;Ljava/util/function/Predicate;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :cond_3
    if-eqz p2, :cond_4

    .line 351
    invoke-interface {p2, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    move-object v1, v2

    .line 354
    :cond_5
    monitor-exit v0

    return-object v1

    .line 355
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getAll(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .line 313
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_0

    .line 315
    :try_start_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 317
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_1

    .line 319
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 321
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    .line 323
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 325
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v1, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne p1, v1, :cond_3

    .line 326
    check-cast p0, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 328
    :cond_3
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 329
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public keySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 103
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 104
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 108
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/collection/MultiMap;->putUnlocked(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 109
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

.method public putAll(Ljava/util/function/Function;Ljava/util/Iterator;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "-TV;TK;>;",
            "Ljava/util/Iterator<",
            "+TV;>;)V"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 95
    :goto_0
    :try_start_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 96
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 97
    invoke-interface {p1, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v2, v1}, Lcom/reandroid/utils/collection/MultiMap;->putUnlocked(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 99
    :cond_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 173
    :try_start_0
    monitor-exit v0

    return-object v1

    .line 175
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_1

    .line 177
    monitor-exit v0

    return-object v1

    .line 179
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 180
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 137
    :try_start_0
    monitor-exit v0

    return-object v1

    .line 139
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_1

    .line 141
    monitor-exit v0

    return-object v1

    .line 143
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    .line 145
    monitor-exit v0

    return-object v1

    .line 147
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-class v4, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne v3, v4, :cond_6

    .line 148
    check-cast v2, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 149
    invoke-virtual {v2, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->indexOfExact(Ljava/lang/Object;)I

    move-result p2

    if-gez p2, :cond_3

    .line 151
    monitor-exit v0

    return-object v1

    .line 153
    :cond_3
    invoke-virtual {v2, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->remove(I)Ljava/lang/Object;

    move-result-object p2

    .line 154
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 155
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 156
    :cond_4
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_5

    const/4 p2, 0x0

    .line 157
    invoke-virtual {v2, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 158
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    :cond_5
    :goto_0
    monitor-exit v0

    return-object p2

    :cond_6
    if-ne v2, p2, :cond_7

    .line 164
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 166
    :cond_7
    monitor-exit v0

    return-object v1

    .line 167
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public removeIf(Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/function/Predicate<",
            "-TV;>;)TV;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 186
    :try_start_0
    monitor-exit v0

    return-object v1

    .line 188
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_1

    .line 190
    monitor-exit v0

    return-object v1

    .line 192
    :cond_1
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    .line 194
    monitor-exit v0

    return-object v1

    .line 196
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-class v4, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    if-ne v3, v4, :cond_6

    .line 197
    check-cast v2, Lcom/reandroid/utils/collection/MultiMap$EntryList;

    .line 198
    invoke-virtual {v2, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->indexOfIf(Ljava/util/function/Predicate;)I

    move-result p2

    if-gez p2, :cond_3

    .line 200
    monitor-exit v0

    return-object v1

    .line 202
    :cond_3
    invoke-virtual {v2, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->remove(I)Ljava/lang/Object;

    move-result-object p2

    .line 203
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 204
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 205
    :cond_4
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_5

    const/4 p2, 0x0

    .line 206
    invoke-virtual {v2, p2}, Lcom/reandroid/utils/collection/MultiMap$EntryList;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 207
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    :cond_5
    :goto_0
    monitor-exit v0

    return-object p2

    .line 212
    :cond_6
    invoke-interface {p2, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 213
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 215
    :cond_7
    monitor-exit v0

    return-object v1

    .line 216
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public setFavouriteObjectsSorter(Ljava/util/Comparator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TV;>;)V"
        }
    .end annotation

    .line 404
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 405
    :try_start_0
    iput-object p1, p0, Lcom/reandroid/utils/collection/MultiMap;->favouriteObjectsSorter:Ljava/util/Comparator;

    .line 406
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

.method public setInitialSize(I)V
    .locals 1

    .line 410
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 411
    :try_start_0
    iput p1, p0, Lcom/reandroid/utils/collection/MultiMap;->initialSize:I

    .line 412
    iget-object p1, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-eqz p1, :cond_0

    .line 413
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 414
    iput-object p1, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    .line 416
    :cond_0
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

.method public size()I
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 371
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/MultiMap;->map:Ljava/util/Map;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    .line 373
    monitor-exit v0

    return p0

    .line 375
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    monitor-exit v0

    return p0

    .line 376
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/MultiMap;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateKey(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TK;TV;)Z"
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lcom/reandroid/utils/collection/MultiMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    const/4 p0, 0x0

    .line 256
    :try_start_0
    monitor-exit v0

    return p0

    .line 258
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/utils/collection/MultiMap;->getInitializedMap()Ljava/util/Map;

    move-result-object v1

    .line 259
    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/reandroid/utils/collection/MultiMap;->combine(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 260
    invoke-direct {p0, p1, p3}, Lcom/reandroid/utils/collection/MultiMap;->combine(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 261
    invoke-interface {v1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 262
    monitor-exit v0

    return p0

    .line 263
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method
