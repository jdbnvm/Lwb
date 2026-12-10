.class public abstract Lorg/jf/util/ImmutableConverter;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ImmutableItem:",
        "Ljava/lang/Object;",
        "Item:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract isImmutable(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TItem;)Z"
        }
    .end annotation
.end method

.method protected abstract makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TItem;)TImmutableItem;"
        }
    .end annotation
.end method

.method public toList(Ljava/lang/Iterable;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TItem;>;)",
            "Ljava/util/List<",
            "TImmutableItem;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lorg/jf/util/collection/ListUtil;->of()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/util/ImmutableConverter;->isImmutable(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_2
    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lorg/jf/util/ImmutableConverter$1;

    invoke-direct {v0, p0, p1}, Lorg/jf/util/ImmutableConverter$1;-><init>(Lorg/jf/util/ImmutableConverter;Ljava/util/Iterator;)V

    invoke-static {v0}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public toSet(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TItem;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TImmutableItem;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lorg/jf/util/collection/ArraySet;->of()Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p1, Lorg/jf/util/collection/ArraySet;

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/util/ImmutableConverter;->isImmutable(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_2
    check-cast p1, Lorg/jf/util/collection/ArraySet;

    return-object p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lorg/jf/util/ImmutableConverter$2;

    invoke-direct {v0, p0, p1}, Lorg/jf/util/ImmutableConverter$2;-><init>(Lorg/jf/util/ImmutableConverter;Ljava/util/Iterator;)V

    invoke-static {v0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/util/Iterator;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public toSortedSet(Ljava/util/Comparator;Ljava/util/SortedSet;)Ljava/util/SortedSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TImmutableItem;>;",
            "Ljava/util/SortedSet<",
            "+TItem;>;)",
            "Ljava/util/SortedSet<",
            "TImmutableItem;>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/util/SortedSet;->size()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/SortedSet;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, v2}, Lorg/jf/util/ImmutableConverter;->makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v1, v0

    move v0, v3

    goto :goto_0

    :cond_0
    invoke-static {p1, v1}, Lorg/jf/util/ArraySortedSet;->of(Ljava/util/Comparator;[Ljava/lang/Object;)Lorg/jf/util/ArraySortedSet;

    move-result-object p0

    return-object p0

    :cond_1
    new-array p0, v0, [Ljava/lang/Object;

    invoke-static {p1, p0}, Lorg/jf/util/ArraySortedSet;->of(Ljava/util/Comparator;[Ljava/lang/Object;)Lorg/jf/util/ArraySortedSet;

    move-result-object p0

    return-object p0
.end method

.method public toSortedSet(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TItem;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TImmutableItem;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lorg/jf/util/collection/ArraySet;->of()Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p1, Lorg/jf/util/collection/ArraySet;

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/jf/util/ImmutableConverter;->isImmutable(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_2
    check-cast p1, Lorg/jf/util/collection/ArraySet;

    return-object p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Lorg/jf/util/ImmutableConverter$3;

    invoke-direct {v0, p0, p1}, Lorg/jf/util/ImmutableConverter$3;-><init>(Lorg/jf/util/ImmutableConverter;Ljava/util/Iterator;)V

    invoke-static {v0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/util/Iterator;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method
