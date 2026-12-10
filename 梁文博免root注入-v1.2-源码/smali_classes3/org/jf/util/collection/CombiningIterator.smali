.class public Lorg/jf/util/collection/CombiningIterator;
.super Ljava/lang/Object;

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
.field private final iterable2:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private final iterator1:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private final iterator2:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private mFirstFinished:Z

.field private mSecond:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/lang/Iterable<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/util/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/jf/util/collection/CombiningIterator;->iterator2:Ljava/util/Iterator;

    iput-object p2, p0, Lorg/jf/util/collection/CombiningIterator;->iterable2:Ljava/lang/Iterable;

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/util/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    iput-object p2, p0, Lorg/jf/util/collection/CombiningIterator;->iterator2:Ljava/util/Iterator;

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/jf/util/collection/CombiningIterator;->iterable2:Ljava/lang/Iterable;

    return-void
.end method

.method private getSecond()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jf/util/collection/CombiningIterator;->mSecond:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/jf/util/collection/CombiningIterator;->iterator2:Ljava/util/Iterator;

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/jf/util/collection/CombiningIterator;->iterable2:Ljava/lang/Iterable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {}, Lorg/jf/util/collection/EmptyIterator;->of()Lorg/jf/util/collection/EmptyIterator;

    move-result-object v0

    :cond_2
    :goto_0
    iput-object v0, p0, Lorg/jf/util/collection/CombiningIterator;->mSecond:Ljava/util/Iterator;

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    iget-boolean v0, p0, Lorg/jf/util/collection/CombiningIterator;->mFirstFinished:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/jf/util/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iput-boolean v1, p0, Lorg/jf/util/collection/CombiningIterator;->mFirstFinished:Z

    :cond_1
    invoke-direct {p0}, Lorg/jf/util/collection/CombiningIterator;->getSecond()Ljava/util/Iterator;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jf/util/collection/CombiningIterator;->mFirstFinished:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lorg/jf/util/collection/CombiningIterator;->getSecond()Ljava/util/Iterator;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lorg/jf/util/collection/CombiningIterator;->iterator1:Ljava/util/Iterator;

    :goto_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
