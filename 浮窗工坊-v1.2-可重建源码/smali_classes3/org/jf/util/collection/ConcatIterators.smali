.class public Lorg/jf/util/collection/ConcatIterators;
.super Ljava/lang/Object;
.source "ConcatIterators.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final iterables:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+",
            "Ljava/lang/Iterable<",
            "+TT;>;>;"
        }
    .end annotation
.end field

.field private final iterators:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+",
            "Ljava/util/Iterator<",
            "+TT;>;>;"
        }
    .end annotation
.end field

.field private mCurrentIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Ljava/util/Iterator<",
            "+TT;>;>;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lorg/jf/util/collection/ConcatIterators;->iterators:Ljava/util/Iterator;

    const/4 p1, 0x0

    .line 15
    iput-object p1, p0, Lorg/jf/util/collection/ConcatIterators;->iterables:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Ljava/lang/Iterable<",
            "+TT;>;>;Z)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x0

    .line 18
    iput-object p2, p0, Lorg/jf/util/collection/ConcatIterators;->iterators:Ljava/util/Iterator;

    .line 19
    iput-object p1, p0, Lorg/jf/util/collection/ConcatIterators;->iterables:Ljava/util/Iterator;

    return-void
.end method

.method private getCurrent()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lorg/jf/util/collection/ConcatIterators;->iterators:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    .line 33
    invoke-direct {p0}, Lorg/jf/util/collection/ConcatIterators;->getCurrentIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 35
    :cond_0
    invoke-direct {p0}, Lorg/jf/util/collection/ConcatIterators;->getCurrentIterables()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private getCurrentIterables()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lorg/jf/util/collection/ConcatIterators;->mCurrentIterator:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    .line 58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lorg/jf/util/collection/ConcatIterators;->mCurrentIterator:Ljava/util/Iterator;

    .line 62
    iget-object v1, p0, Lorg/jf/util/collection/ConcatIterators;->iterables:Ljava/util/Iterator;

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_1
    :goto_0
    if-nez v1, :cond_4

    .line 66
    iget-object v2, p0, Lorg/jf/util/collection/ConcatIterators;->iterables:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 67
    iget-object v2, p0, Lorg/jf/util/collection/ConcatIterators;->iterables:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    if-eqz v2, :cond_2

    .line 69
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_1

    .line 71
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_3
    move-object v1, v0

    goto :goto_0

    .line 75
    :cond_4
    iput-object v1, p0, Lorg/jf/util/collection/ConcatIterators;->mCurrentIterator:Ljava/util/Iterator;

    return-object v1

    :cond_5
    :goto_1
    return-object v0
.end method

.method private getCurrentIterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lorg/jf/util/collection/ConcatIterators;->mCurrentIterator:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    .line 39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lorg/jf/util/collection/ConcatIterators;->mCurrentIterator:Ljava/util/Iterator;

    .line 43
    iget-object v1, p0, Lorg/jf/util/collection/ConcatIterators;->iterators:Ljava/util/Iterator;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_1
    :goto_0
    if-nez v1, :cond_3

    .line 47
    iget-object v2, p0, Lorg/jf/util/collection/ConcatIterators;->iterators:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 48
    iget-object v1, p0, Lorg/jf/util/collection/ConcatIterators;->iterators:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Iterator;

    if-eqz v1, :cond_1

    .line 49
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_2
    move-object v1, v0

    goto :goto_0

    .line 53
    :cond_3
    iput-object v1, p0, Lorg/jf/util/collection/ConcatIterators;->mCurrentIterator:Ljava/util/Iterator;

    return-object v1

    :cond_4
    :goto_1
    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 23
    invoke-direct {p0}, Lorg/jf/util/collection/ConcatIterators;->getCurrent()Ljava/util/Iterator;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 24
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Lorg/jf/util/collection/ConcatIterators;->getCurrent()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
