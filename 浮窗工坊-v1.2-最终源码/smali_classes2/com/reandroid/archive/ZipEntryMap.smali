.class public Lcom/reandroid/archive/ZipEntryMap;
.super Ljava/lang/Object;
.source "ZipEntryMap.java"

# interfaces
.implements Ljava/util/Comparator;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/archive/InputSource;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/archive/InputSource;",
        ">;"
    }
.end annotation


# instance fields
.field private archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

.field private final mLock:Ljava/lang/Object;

.field private final mSourceMap:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation
.end field

.field private moduleName:Ljava/lang/String;

.field private sourcesArray:[Lcom/reandroid/archive/InputSource;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;-><init>(Ljava/util/LinkedHashMap;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/LinkedHashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    .line 35
    iput-object p1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->moduleName:Ljava/lang/String;

    .line 37
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/archive/ArchiveInfo;->build(Ljava/util/Iterator;)Lcom/reandroid/archive/ArchiveInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/archive/ZipEntryMap;->archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

    return-void
.end method

.method static synthetic lambda$iteratorWithPath$0(Ljava/util/function/Predicate;Lcom/reandroid/archive/InputSource;)Z
    .locals 0

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$withinDirectory$1(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)Z
    .locals 0

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$withinDirectory$2(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)Z
    .locals 0

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getParentPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private onChanged(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 115
    iput-object p1, p0, Lcom/reandroid/archive/ZipEntryMap;->sourcesArray:[Lcom/reandroid/archive/InputSource;

    :cond_0
    return-void
.end method

.method private set([Lcom/reandroid/archive/InputSource;)V
    .locals 0

    .line 269
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->clear()V

    .line 270
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->addAll([Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/archive/InputSource;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 226
    :try_start_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    .line 227
    iget-object v2, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    .line 228
    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    invoke-virtual {v2, v1, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 231
    invoke-direct {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 232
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

.method public addAll(Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    .line 214
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->addAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public addAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    .line 217
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->add(Lcom/reandroid/archive/InputSource;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addAll([Lcom/reandroid/archive/InputSource;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 192
    :try_start_0
    array-length v1, p1

    .line 193
    iget-object v2, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_3

    .line 196
    aget-object v5, p1, v3

    if-eqz v5, :cond_2

    .line 200
    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v6

    .line 201
    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    invoke-virtual {v5}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v6

    .line 203
    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    invoke-virtual {v2, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 206
    invoke-direct {p0, v5}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    :cond_1
    move v4, v5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 210
    :cond_3
    invoke-direct {p0, v4}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 211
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

.method public autoSortApkFiles()V
    .locals 6

    .line 252
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object v0

    .line 253
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    .line 256
    aget-object v4, v0, v3

    const/4 v5, -0x1

    .line 257
    invoke-virtual {v4, v5}, Lcom/reandroid/archive/InputSource;->setSort(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 260
    :cond_0
    sget-object v3, Lcom/reandroid/archive/InputSource;->ALIAS_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v3}, Lcom/reandroid/utils/collection/ArraySort;->sort([Ljava/lang/Object;Ljava/util/Comparator;)Z

    :goto_1
    if-ge v2, v1, :cond_1

    .line 263
    aget-object v3, v0, v2

    .line 264
    invoke-virtual {v3, v2}, Lcom/reandroid/archive/InputSource;->setSort(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 266
    :cond_1
    invoke-direct {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->set([Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public clear()V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 163
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    const/4 v1, 0x1

    .line 164
    invoke-direct {p0, v1}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 165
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

.method public compare(Lcom/reandroid/archive/InputSource;Lcom/reandroid/archive/InputSource;)I
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    if-nez p2, :cond_2

    const/4 p0, -0x1

    return p0

    .line 302
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result p0

    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 26
    check-cast p1, Lcom/reandroid/archive/InputSource;

    check-cast p2, Lcom/reandroid/archive/InputSource;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/ZipEntryMap;->compare(Lcom/reandroid/archive/InputSource;Lcom/reandroid/archive/InputSource;)I

    move-result p0

    return p0
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 244
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 245
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;
    .locals 0

    .line 274
    iget-object p0, p0, Lcom/reandroid/archive/ZipEntryMap;->archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

    return-object p0
.end method

.method public getInputSource(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 239
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/InputSource;

    monitor-exit v0

    return-object p0

    .line 240
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getModuleName()Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/archive/ZipEntryMap;->moduleName:Ljava/lang/String;

    return-object p0
.end method

.method public getOrCreateArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;
    .locals 1

    .line 280
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->getArchiveInfo()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    if-nez v0, :cond_1

    .line 282
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/archive/ArchiveInfo;->build(Ljava/util/Iterator;)Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    if-nez v0, :cond_0

    .line 284
    invoke-static {}, Lcom/reandroid/archive/ArchiveInfo;->apk()Lcom/reandroid/archive/ArchiveInfo;

    move-result-object v0

    .line 286
    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V

    :cond_1
    return-object v0
.end method

.method public getPathTree()Lcom/reandroid/archive/PathTree;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/archive/PathTree<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/archive/Archive;->buildPathTree([Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/archive/InputSource;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iteratorWithPath(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/reandroid/archive/ZipEntryMap$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/ZipEntryMap$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Predicate;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public listInputSources()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 235
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public refresh()V
    .locals 1

    const/4 v0, 0x1

    .line 248
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->toArray(Z)[Lcom/reandroid/archive/InputSource;

    move-result-object v0

    .line 249
    invoke-direct {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->set([Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public remove(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/InputSource;
    .locals 3

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 172
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/archive/InputSource;

    if-nez v1, :cond_1

    .line 174
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/reandroid/archive/InputSource;

    :cond_1
    if-eqz v1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 176
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 177
    monitor-exit v0

    return-object v1

    .line 178
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public remove(Ljava/lang/String;)Lcom/reandroid/archive/InputSource;
    .locals 2

    .line 181
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 182
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/archive/InputSource;

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 183
    :goto_0
    invoke-direct {p0, v1}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 184
    monitor-exit v0

    return-object p1

    .line 185
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public removeDir(Ljava/lang/String;)V
    .locals 8

    .line 124
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 129
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v6, v1, v4

    .line 130
    invoke-virtual {v6}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 131
    iget-object v7, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v6}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/reandroid/archive/InputSource;

    if-nez v5, :cond_2

    if-eqz v6, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v3

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 137
    :cond_3
    invoke-direct {p0, v5}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 138
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_2
.end method

.method public removeIf(Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/archive/InputSource;",
            ">;)V"
        }
    .end annotation

    .line 141
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    .line 142
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 143
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/archive/InputSource;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/ZipEntryMap;->remove(Lcom/reandroid/archive/InputSource;)Lcom/reandroid/archive/InputSource;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeIf(Ljava/util/regex/Pattern;)V
    .locals 8

    .line 147
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 149
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v6, v2, v4

    .line 151
    invoke-virtual {v6}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v6

    .line 152
    invoke-virtual {p1, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 153
    invoke-virtual {v1, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_0

    const/4 v5, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 158
    :cond_1
    invoke-direct {p0, v5}, Lcom/reandroid/archive/ZipEntryMap;->onChanged(Z)V

    .line 159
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

.method public setArchiveInfo(Lcom/reandroid/archive/ArchiveInfo;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/reandroid/archive/ZipEntryMap;->archiveInfo:Lcom/reandroid/archive/ArchiveInfo;

    return-void
.end method

.method public setModuleName(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/reandroid/archive/ZipEntryMap;->moduleName:Ljava/lang/String;

    return-void
.end method

.method public size()I
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 120
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    monitor-exit v0

    return p0

    .line 121
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public toAliasMap()Ljava/util/LinkedHashMap;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p0

    .line 79
    array-length v0, p0

    .line 80
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 82
    aget-object v3, p0, v2

    .line 83
    invoke-virtual {v3}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public toArray()[Lcom/reandroid/archive/InputSource;
    .locals 5

    .line 95
    iget-object v0, p0, Lcom/reandroid/archive/ZipEntryMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 96
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->sourcesArray:[Lcom/reandroid/archive/InputSource;

    if-eqz v1, :cond_0

    .line 97
    monitor-exit v0

    return-object v1

    .line 99
    :cond_0
    iget-object v1, p0, Lcom/reandroid/archive/ZipEntryMap;->mSourceMap:Ljava/util/LinkedHashMap;

    .line 100
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v2

    new-array v2, v2, [Lcom/reandroid/archive/InputSource;

    .line 102
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/reandroid/archive/InputSource;

    .line 103
    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 106
    :cond_1
    iput-object v2, p0, Lcom/reandroid/archive/ZipEntryMap;->sourcesArray:[Lcom/reandroid/archive/InputSource;

    .line 107
    monitor-exit v0

    return-object v2

    .line 108
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1
.end method

.method public toArray(Ljava/util/function/Predicate;)[Lcom/reandroid/archive/InputSource;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/archive/InputSource;",
            ">;)[",
            "Lcom/reandroid/archive/InputSource;"
        }
    .end annotation

    .line 111
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/ZipEntryMap;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Lcom/reandroid/archive/InputSource;

    invoke-interface {p0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/archive/InputSource;

    return-object p0
.end method

.method public toArray(Z)[Lcom/reandroid/archive/InputSource;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 90
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/ArraySort;->sort([Ljava/lang/Object;Ljava/util/Comparator;)Z

    :cond_0
    return-object v0
.end method

.method public withinDirectory(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 57
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/archive/ZipEntryMap;->withinDirectory(Ljava/lang/String;Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public withinDirectory(Ljava/lang/String;Z)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/InputSource;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    if-eqz p2, :cond_1

    .line 65
    new-instance p2, Lcom/reandroid/archive/ZipEntryMap$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/reandroid/archive/ZipEntryMap$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/reandroid/archive/ZipEntryMap;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 67
    :cond_1
    new-instance p2, Lcom/reandroid/archive/ZipEntryMap$$ExternalSyntheticLambda1;

    invoke-direct {p2, p1}, Lcom/reandroid/archive/ZipEntryMap$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/reandroid/archive/ZipEntryMap;->iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
