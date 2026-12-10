.class public Lorg/jf/util/collection/ArraySet;
.super Ljava/lang/Object;
.source "ArraySet.java"

# interfaces
.implements Ljava/util/Set;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Set<",
        "TT;>;",
        "Ljava/util/Comparator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mHashCode:I

.field private mHashCodeStamp:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 9
    iput v0, p0, Lorg/jf/util/collection/ArraySet;->mHashCodeStamp:I

    .line 11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 9
    iput v0, p0, Lorg/jf/util/collection/ArraySet;->mHashCodeStamp:I

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 9
    iput v0, p0, Lorg/jf/util/collection/ArraySet;->mHashCodeStamp:I

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    .line 18
    invoke-virtual {p0, p1}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static copyOf(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "+TE;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 268
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0

    .line 270
    :cond_0
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    invoke-direct {v0}, Lorg/jf/util/collection/ArraySet;-><init>()V

    .line 271
    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/lang/Iterable;)Z

    return-object v0
.end method

.method public static copyOf(Ljava/util/Collection;)Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+TE;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 276
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0

    .line 278
    :cond_0
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    invoke-direct {v0}, Lorg/jf/util/collection/ArraySet;-><init>()V

    .line 279
    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public static copyOf(Ljava/util/Iterator;)Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TE;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    .line 283
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 284
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0

    .line 286
    :cond_0
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    invoke-direct {v0}, Lorg/jf/util/collection/ArraySet;-><init>()V

    .line 287
    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Iterator;)Z

    return-object v0
.end method

.method public static varargs copyOfElements([Ljava/lang/Object;)Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 291
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 294
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    invoke-direct {v0}, Lorg/jf/util/collection/ArraySet;-><init>()V

    .line 295
    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll([Ljava/lang/Object;)Z

    return-object v0

    .line 292
    :cond_0
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0
.end method

.method private getByHash(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 115
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 116
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getHashCode(Ljava/util/Set;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "*>;)I"
        }
    .end annotation

    .line 236
    instance-of v0, p0, Lorg/jf/util/collection/ArraySet;

    if-eqz v0, :cond_0

    .line 237
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    .line 239
    :cond_0
    invoke-static {p0}, Lorg/jf/util/collection/ArraySet;->hashCode(Ljava/util/Set;)I

    move-result p0

    return p0
.end method

.method public static hashCode(Ljava/util/Set;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "*>;)I"
        }
    .end annotation

    .line 242
    invoke-static {p0}, Lorg/jf/util/collection/ArraySet;->sortedHashCode(Ljava/util/Set;)[I

    move-result-object p0

    .line 244
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p0, v2

    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public static of()Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">()",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    .line 299
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object v0

    return-object v0
.end method

.method public static varargs of([Ljava/lang/Object;)Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 302
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 305
    new-instance v0, Lorg/jf/util/collection/ArraySet;

    invoke-direct {v0}, Lorg/jf/util/collection/ArraySet;-><init>()V

    .line 306
    invoke-virtual {v0, p0}, Lorg/jf/util/collection/ArraySet;->addAll([Ljava/lang/Object;)Z

    return-object v0

    .line 303
    :cond_0
    invoke-static {}, Lorg/jf/util/collection/EmptySet;->of()Lorg/jf/util/collection/EmptySet;

    move-result-object p0

    return-object p0
.end method

.method public static sortedCopy(Ljava/util/Iterator;)Lorg/jf/util/collection/ArraySet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TE;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TE;>;"
        }
    .end annotation

    .line 262
    invoke-static {p0}, Lorg/jf/util/collection/ArraySet;->copyOf(Ljava/util/Iterator;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    .line 263
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->sort()Lorg/jf/util/collection/ArraySet;

    return-object p0
.end method

.method private static sortedHashCode(Ljava/util/Set;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "*>;)[I"
        }
    .end annotation

    .line 250
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 252
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 254
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    aput v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 258
    :cond_1
    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    return-object v0
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 103
    monitor-enter p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    .line 105
    :try_start_0
    monitor-exit p1

    return p0

    .line 107
    :cond_0
    iget-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 110
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 108
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v1

    monitor-exit p1

    return p0

    .line 110
    :cond_1
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    monitor-exit p1

    return v1

    .line 112
    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public addAll(Ljava/lang/Iterable;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TT;>;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 38
    :cond_0
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_1

    .line 39
    check-cast p1, Ljava/util/Collection;

    invoke-virtual {p0, p1}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0

    .line 41
    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/util/collection/ArraySet;->addAll(Ljava/util/Iterator;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 137
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    if-eqz v1, :cond_3

    if-eq p1, p0, :cond_3

    .line 140
    iget-object v1, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    monitor-enter v1

    .line 141
    :try_start_0
    iget-object v2, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    .line 142
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 144
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 148
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 151
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 155
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->trimToSize()V

    .line 157
    :cond_2
    monitor-exit v1

    return v0

    .line 158
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_3
    return v0
.end method

.method public addAll(Ljava/util/Iterator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;)Z"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 44
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 47
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/util/collection/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->trimToSize()V

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public varargs addAll([Ljava/lang/Object;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 54
    array-length v1, p1

    if-eqz v1, :cond_2

    .line 57
    iget-object v1, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    monitor-enter v1

    .line 58
    :try_start_0
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    .line 59
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    array-length v3, p1

    add-int/2addr v2, v3

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 61
    array-length v2, p1

    move v3, v0

    :goto_0
    if-ge v0, v2, :cond_1

    aget-object v4, p1, v0

    if-eqz v4, :cond_0

    .line 65
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 68
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 71
    :cond_1
    monitor-exit v1

    return v3

    .line 72
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_2
    return v0
.end method

.method public clear()V
    .locals 1

    .line 172
    iget-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 173
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->trimToSize()V

    return-void
.end method

.method public comparator()Ljava/util/Comparator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "-TT;>;"
        }
    .end annotation

    .line 22
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->comparator:Ljava/util/Comparator;

    return-object p0
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    const/4 p0, 0x0

    if-ne p1, p2, :cond_0

    return p0

    .line 180
    :cond_0
    instance-of v0, p1, Ljava/lang/Comparable;

    if-eqz v0, :cond_1

    instance-of v0, p2, Ljava/lang/Comparable;

    if-eqz v0, :cond_1

    .line 181
    check-cast p1, Ljava/lang/Comparable;

    .line 182
    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    :cond_1
    return p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 87
    :cond_0
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 133
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 201
    :cond_1
    instance-of v2, p1, Ljava/util/Set;

    if-nez v2, :cond_2

    return v0

    .line 204
    :cond_2
    check-cast p1, Ljava/util/Set;

    .line 205
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->size()I

    move-result v2

    .line 206
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v3

    if-eq v3, v2, :cond_3

    return v0

    :cond_3
    if-nez v2, :cond_4

    return v1

    .line 212
    :cond_4
    invoke-static {p1}, Lorg/jf/util/collection/ArraySet;->getHashCode(Ljava/util/Set;)I

    move-result v2

    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->hashCode()I

    move-result v3

    if-eq v2, v3, :cond_5

    return v0

    .line 215
    :cond_5
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 216
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 217
    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 218
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7

    return v0

    .line 221
    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v0

    :cond_8
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 229
    iget v0, p0, Lorg/jf/util/collection/ArraySet;->mHashCodeStamp:I

    iget-object v1, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 230
    invoke-static {p0}, Lorg/jf/util/collection/ArraySet;->hashCode(Ljava/util/Set;)I

    move-result v0

    iput v0, p0, Lorg/jf/util/collection/ArraySet;->mHashCode:I

    .line 231
    iget-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Lorg/jf/util/collection/ArraySet;->mHashCodeStamp:I

    .line 233
    :cond_0
    iget p0, p0, Lorg/jf/util/collection/ArraySet;->mHashCode:I

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 80
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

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

    .line 91
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 127
    :cond_0
    iget-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    monitor-enter v0

    .line 128
    :try_start_0
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 129
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    move-result p1

    .line 167
    invoke-virtual {p0}, Lorg/jf/util/collection/ArraySet;->trimToSize()V

    return p1
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 162
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->retainAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public setComparator(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)V"
        }
    .end annotation

    .line 25
    iput-object p1, p0, Lorg/jf/util/collection/ArraySet;->comparator:Ljava/util/Comparator;

    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p0, p1}, Lorg/jf/util/collection/ArraySet;->sort(Ljava/util/Comparator;)Lorg/jf/util/collection/ArraySet;

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 76
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public sort()Lorg/jf/util/collection/ArraySet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/jf/util/collection/ArraySet<",
            "TT;>;"
        }
    .end annotation

    .line 187
    invoke-virtual {p0, p0}, Lorg/jf/util/collection/ArraySet;->sort(Ljava/util/Comparator;)Lorg/jf/util/collection/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public sort(Ljava/util/Comparator;)Lorg/jf/util/collection/ArraySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Lorg/jf/util/collection/ArraySet<",
            "TT;>;"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 0

    .line 95
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([TT1;)[TT1;"
        }
    .end annotation

    .line 99
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public trimToSize()V
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/jf/util/collection/ArraySet;->items:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->trimToSize()V

    return-void
.end method
