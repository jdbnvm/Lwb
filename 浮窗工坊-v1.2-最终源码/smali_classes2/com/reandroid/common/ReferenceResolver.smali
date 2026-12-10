.class public Lcom/reandroid/common/ReferenceResolver;
.super Ljava/lang/Object;
.source "ReferenceResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/common/ReferenceResolver$ConfigFilter;
    }
.end annotation


# instance fields
.field private final entryStore:Lcom/reandroid/arsc/chunk/TableBlock;

.field private limit:I

.field private final resolvedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/common/ReferenceResolver;->entryStore:Lcom/reandroid/arsc/chunk/TableBlock;

    .line 36
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object p1, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    .line 37
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/reandroid/common/ReferenceResolver;->resolvedIds:Ljava/util/Set;

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Lcom/reandroid/common/ReferenceResolver;->limit:I

    return-void
.end method

.method private addResult(Ljava/util/function/Predicate;Lcom/reandroid/arsc/value/Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;",
            "Lcom/reandroid/arsc/value/Entry;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 103
    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 104
    :cond_0
    iget-object p0, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private isFinished()Z
    .locals 1

    .line 100
    iget v0, p0, Lcom/reandroid/common/ReferenceResolver;->limit:I

    iget-object p0, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lt v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private listNonNullEntries(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 108
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 109
    iget-object p0, p0, Lcom/reandroid/common/ReferenceResolver;->entryStore:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    .line 113
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->iterator(Z)Ljava/util/Iterator;

    move-result-object p0

    .line 114
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 115
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private reset()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 96
    iget-object v0, p0, Lcom/reandroid/common/ReferenceResolver;->resolvedIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, -0x1

    .line 97
    iput v0, p0, Lcom/reandroid/common/ReferenceResolver;->limit:I

    return-void
.end method

.method private resolveReference(ILjava/util/function/Predicate;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 69
    invoke-direct {p0}, Lcom/reandroid/common/ReferenceResolver;->isFinished()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/reandroid/common/ReferenceResolver;->resolvedIds:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 72
    iget-object v0, p0, Lcom/reandroid/common/ReferenceResolver;->resolvedIds:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 73
    invoke-direct {p0, p1}, Lcom/reandroid/common/ReferenceResolver;->listNonNullEntries(I)Ljava/util/List;

    move-result-object p1

    .line 74
    iget-object v0, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    .line 75
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/Entry;

    .line 76
    invoke-direct {p0}, Lcom/reandroid/common/ReferenceResolver;->isFinished()Z

    move-result v2

    if-nez v2, :cond_3

    .line 79
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 82
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isComplex()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 83
    invoke-direct {p0, p2, v1}, Lcom/reandroid/common/ReferenceResolver;->addResult(Ljava/util/function/Predicate;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 86
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object v2

    .line 87
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValue;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v3

    sget-object v4, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-eq v3, v4, :cond_2

    .line 88
    invoke-direct {p0, p2, v1}, Lcom/reandroid/common/ReferenceResolver;->addResult(Ljava/util/function/Predicate;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    .line 91
    :cond_2
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValue;->getData()I

    move-result v1

    invoke-direct {p0, v1, p2}, Lcom/reandroid/common/ReferenceResolver;->resolveReference(ILjava/util/function/Predicate;)V

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method public resolve(I)Lcom/reandroid/arsc/value/Entry;
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/common/ReferenceResolver;->resolve(ILjava/util/function/Predicate;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized resolve(ILjava/util/function/Predicate;)Lcom/reandroid/arsc/value/Entry;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Lcom/reandroid/arsc/value/Entry;"
        }
    .end annotation

    monitor-enter p0

    .line 44
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/common/ReferenceResolver;->resolveReference(ILjava/util/function/Predicate;)V

    .line 45
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    iget-object p2, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    invoke-direct {p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    .line 46
    invoke-direct {p0}, Lcom/reandroid/common/ReferenceResolver;->reset()V

    .line 47
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_0

    const/4 p2, 0x0

    .line 48
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/arsc/value/Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 50
    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public resolveAll(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    move-object v1, v0

    check-cast v1, Ljava/util/function/Predicate;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/common/ReferenceResolver;->resolveAll(ILjava/util/function/Predicate;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized resolveAll(ILjava/util/function/Predicate;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 63
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/reandroid/common/ReferenceResolver;->resolveReference(ILjava/util/function/Predicate;)V

    .line 64
    new-instance p1, Lcom/reandroid/utils/collection/ArrayCollection;

    iget-object p2, p0, Lcom/reandroid/common/ReferenceResolver;->results:Ljava/util/List;

    invoke-direct {p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    .line 65
    invoke-direct {p0}, Lcom/reandroid/common/ReferenceResolver;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit p0

    return-object p1

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method

.method public resolveWithConfig(ILcom/reandroid/arsc/value/ResConfig;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/arsc/value/ResConfig;",
            ")",
            "Ljava/util/List<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;

    invoke-direct {v0, p2}, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;-><init>(Lcom/reandroid/arsc/value/ResConfig;)V

    .line 55
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/common/ReferenceResolver;->resolveAll(ILjava/util/function/Predicate;)Ljava/util/List;

    move-result-object p0

    .line 56
    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method
