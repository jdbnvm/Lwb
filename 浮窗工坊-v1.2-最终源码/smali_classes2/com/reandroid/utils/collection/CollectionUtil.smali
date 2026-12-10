.class public Lcom/reandroid/utils/collection/CollectionUtil;
.super Ljava/lang/Object;
.source "CollectionUtil.java"


# static fields
.field private static final ACCEPT_ALL:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "*>;"
        }
    .end annotation
.end field

.field private static final COMPARABLE_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "+",
            "Ljava/lang/Comparable;",
            ">;"
        }
    .end annotation
.end field

.field private static final REJECT_ALL:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 358
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$1;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/CollectionUtil$1;-><init>()V

    sput-object v0, Lcom/reandroid/utils/collection/CollectionUtil;->COMPARABLE_COMPARATOR:Ljava/util/Comparator;

    .line 365
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/utils/collection/CollectionUtil;->ACCEPT_ALL:Ljava/util/function/Predicate;

    .line 366
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/reandroid/utils/collection/CollectionUtil;->REJECT_ALL:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static andFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Predicate<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "TT;>;)",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 335
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object v0

    if-eq p0, v0, :cond_1

    if-eqz p1, :cond_0

    .line 338
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 341
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    return-object v0

    :cond_0
    return-object p0

    :cond_1
    return-object p1
.end method

.method public static varargs asHashSet([Ljava/lang/Object;)Ljava/util/HashSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Ljava/util/HashSet<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 67
    new-instance v0, Ljava/util/HashSet;

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static varargs asList([Ljava/lang/Object;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 190
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static collect(ILjava/util/Iterator;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    if-gtz p0, :cond_0

    .line 212
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 214
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 216
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 218
    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 219
    invoke-static {p0, v0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->collect(ILjava/util/Collection;Ljava/util/Iterator;)V

    .line 220
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    const/16 p1, 0x3e8

    if-le p0, p1, :cond_2

    .line 221
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    :cond_2
    return-object v0
.end method

.method public static collect(Ljava/util/Iterator;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    const v0, 0x7fffffff

    .line 208
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->collect(ILjava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static collect(ILjava/util/Collection;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/util/Collection<",
            "-TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    if-lez p0, :cond_0

    :goto_0
    if-lez p0, :cond_0

    .line 232
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 233
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static collect(Ljava/util/Collection;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "-TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    const v0, 0x7fffffff

    .line 226
    invoke-static {v0, p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->collect(ILjava/util/Collection;Ljava/util/Iterator;)V

    return-void
.end method

.method public static collectAll(Ljava/util/Collection;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 30
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static contains(Ljava/util/Iterator;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 87
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 88
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public static copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 238
    instance-of v0, p0, Lcom/reandroid/utils/collection/SingleIterator;

    if-eqz v0, :cond_0

    .line 239
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 241
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 242
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 244
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 245
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    .line 246
    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 248
    :cond_2
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 249
    invoke-virtual {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 250
    invoke-static {v1, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->collect(Ljava/util/Collection;Ljava/util/Iterator;)V

    .line 251
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static copyOfUniqueOf(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 263
    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->uniqueOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->copyOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static count(ILjava/util/Iterator;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Iterator<",
            "*>;)I"
        }
    .end annotation

    if-gtz p0, :cond_0

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 137
    instance-of v1, p1, Lcom/reandroid/utils/collection/EmptyItem;

    if-nez v1, :cond_2

    .line 140
    instance-of v1, p1, Lcom/reandroid/utils/collection/SizedItem;

    if-eqz v1, :cond_1

    .line 141
    move-object v1, p1

    check-cast v1, Lcom/reandroid/utils/collection/SizedItem;

    invoke-interface {v1}, Lcom/reandroid/utils/collection/SizedItem;->size()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    :goto_0
    if-lez p0, :cond_2

    .line 146
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 147
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static count(Ljava/lang/Iterable;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 111
    instance-of v1, p0, Lcom/reandroid/utils/collection/EmptyItem;

    if-nez v1, :cond_2

    .line 114
    instance-of v1, p0, Ljava/util/Collection;

    if-eqz v1, :cond_0

    .line 115
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    return p0

    .line 117
    :cond_0
    instance-of v1, p0, Lcom/reandroid/utils/collection/SizedItem;

    if-eqz v1, :cond_1

    .line 118
    move-object v1, p0

    check-cast v1, Lcom/reandroid/utils/collection/SizedItem;

    invoke-interface {v1}, Lcom/reandroid/utils/collection/SizedItem;->size()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 122
    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 124
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 125
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static count(Ljava/util/Iterator;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)I"
        }
    .end annotation

    const v0, 0x7fffffff

    .line 131
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(ILjava/util/Iterator;)I

    move-result p0

    return p0
.end method

.method public static diffFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Predicate<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "TT;>;)",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    .line 347
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda5;-><init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public static equalFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Predicate<",
            "TT;>;",
            "Ljava/util/function/Predicate<",
            "TT;>;)",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    .line 350
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public static getAcceptAll()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    .line 318
    sget-object v0, Lcom/reandroid/utils/collection/CollectionUtil;->ACCEPT_ALL:Ljava/util/function/Predicate;

    return-object v0
.end method

.method public static getComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>()",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 355
    sget-object v0, Lcom/reandroid/utils/collection/CollectionUtil;->COMPARABLE_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method public static getFirst(Ljava/util/Iterator;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "TT;>;)TT;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 95
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getLast(Ljava/util/Iterator;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 78
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 79
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getRejectAll()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    .line 322
    sget-object v0, Lcom/reandroid/utils/collection/CollectionUtil;->REJECT_ALL:Ljava/util/function/Predicate;

    return-object v0
.end method

.method public static getSingle(Ljava/util/Iterator;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 102
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 103
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 104
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    return-object v1

    :cond_1
    return-object v0
.end method

.method public static isEmpty(Ljava/lang/Iterable;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    .line 164
    instance-of v1, p0, Lcom/reandroid/utils/collection/EmptyItem;

    if-nez v1, :cond_2

    .line 167
    instance-of v1, p0, Ljava/util/Collection;

    if-eqz v1, :cond_0

    .line 168
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    return p0

    .line 170
    :cond_0
    instance-of v1, p0, Lcom/reandroid/utils/collection/SizedItem;

    if-eqz v1, :cond_1

    .line 171
    move-object v1, p0

    check-cast v1, Lcom/reandroid/utils/collection/SizedItem;

    invoke-interface {v1}, Lcom/reandroid/utils/collection/SizedItem;->size()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 175
    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/2addr p0, v0

    return p0

    :cond_2
    return v0
.end method

.method public static isEmpty(Ljava/util/Iterator;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 178
    instance-of v1, p0, Lcom/reandroid/utils/collection/EmptyItem;

    if-nez v1, :cond_1

    .line 181
    instance-of v1, p0, Lcom/reandroid/utils/collection/SizedItem;

    if-eqz v1, :cond_0

    .line 182
    move-object v1, p0

    check-cast v1, Lcom/reandroid/utils/collection/SizedItem;

    invoke-interface {v1}, Lcom/reandroid/utils/collection/SizedItem;->size()I

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 186
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/2addr p0, v0

    return p0

    :cond_1
    return v0
.end method

.method static synthetic lambda$andFilter$1(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Ljava/lang/Object;)Z
    .locals 0

    .line 341
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$diffFilter$3(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Ljava/lang/Object;)Z
    .locals 0

    .line 347
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$equalFilter$4(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Ljava/lang/Object;)Z
    .locals 0

    .line 350
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$negateFilter$2(Ljava/util/function/Predicate;Ljava/lang/Object;)Z
    .locals 0

    .line 344
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$orFilter$0(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Ljava/lang/Object;)Z
    .locals 0

    .line 332
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$static$5(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$static$6(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static negateFilter(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Predicate<",
            "TT;>;)",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    .line 344
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda6;-><init>(Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public static varargs newHashSet([Ljava/lang/Object;)Ljava/util/HashSet;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Ljava/util/HashSet<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    if-eqz p0, :cond_1

    .line 47
    array-length v0, p0

    if-eqz v0, :cond_1

    .line 50
    array-length v0, p0

    .line 51
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 53
    aget-object v3, p0, v2

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1

    .line 48
    :cond_1
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method public static orFilter(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Predicate<",
            "-TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Ljava/util/function/Predicate<",
            "TT;>;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 326
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getRejectAll()Ljava/util/function/Predicate;

    move-result-object v0

    if-eq p0, v0, :cond_1

    if-eqz p1, :cond_0

    .line 329
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getRejectAll()Ljava/util/function/Predicate;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 332
    new-instance v0, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    return-object v0

    .line 330
    :cond_0
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/function/Predicate;

    return-object p0

    .line 327
    :cond_1
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/function/Predicate;

    return-object p0
.end method

.method public static reversedOf(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 266
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 268
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 270
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 271
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 273
    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 275
    :cond_1
    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection;

    const/16 v3, 0x8

    invoke-direct {v2, v3}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 276
    invoke-virtual {v2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    :goto_0
    if-eqz v1, :cond_2

    .line 278
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 279
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    goto :goto_0

    .line 281
    :cond_2
    invoke-virtual {v2}, Lcom/reandroid/utils/collection/ArrayCollection;->reversedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static select(Ljava/util/Iterator;Ljava/util/Comparator;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Comparator<",
            "-TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 155
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 156
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 157
    invoke-interface {p1, v1, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static shuffle(ILcom/reandroid/utils/collection/ArrayCollection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "*>;)V"
        }
    .end annotation

    .line 306
    invoke-virtual {p1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 308
    rem-int v2, p0, v0

    if-gez v2, :cond_0

    neg-int v2, v2

    .line 312
    :cond_0
    invoke-virtual {p1, v1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->swap(II)Z

    mul-int/lit8 p0, p0, 0x1f

    add-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static shuffle(ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 293
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 296
    :cond_0
    instance-of v0, p1, Lcom/reandroid/utils/collection/ArrayCollection;

    if-eqz v0, :cond_1

    .line 297
    check-cast p1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/CollectionUtil;->shuffle(ILcom/reandroid/utils/collection/ArrayCollection;)V

    return-void

    .line 299
    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    .line 300
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 301
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CollectionUtil;->shuffle(ILcom/reandroid/utils/collection/ArrayCollection;)V

    .line 302
    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static shuffle(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 285
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 288
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    .line 289
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CollectionUtil;->shuffle(ILjava/util/List;)V

    return-void
.end method

.method public static sort(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "TT;>;>(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 71
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method

.method public static toHashSet(Ljava/util/Iterator;)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/HashSet<",
            "TT;>;"
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 59
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 60
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 61
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static toList(Ljava/util/Iterator;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 193
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 195
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 197
    :cond_0
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    :goto_0
    if-eqz v0, :cond_1

    .line 199
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 200
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    goto :goto_0

    .line 202
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    const/16 v0, 0x3e8

    if-le p0, v0, :cond_2

    .line 203
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->trimToSize()V

    :cond_2
    return-object v1
.end method

.method public static toUniqueList(Ljava/util/Iterator;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 43
    invoke-static {p0}, Lcom/reandroid/utils/collection/UniqueIterator;->of(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static uniqueOf(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 254
    instance-of v0, p0, Lcom/reandroid/utils/collection/SingleIterator;

    if-eqz v0, :cond_0

    .line 255
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 257
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 258
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 260
    :cond_1
    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static walk(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)V"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 38
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method
