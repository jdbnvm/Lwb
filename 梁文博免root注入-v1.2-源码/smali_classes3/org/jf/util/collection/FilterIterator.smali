.class public Lorg/jf/util/collection/FilterIterator;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        "T:TE;>",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final filter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private mNext:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mNextComputed:Z


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/function/Predicate<",
            "TE;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/util/collection/FilterIterator;->iterator:Ljava/util/Iterator;

    iput-object p2, p0, Lorg/jf/util/collection/FilterIterator;->filter:Ljava/util/function/Predicate;

    return-void
.end method

.method private getNext()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jf/util/collection/FilterIterator;->mNextComputed:Z

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lorg/jf/util/collection/FilterIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jf/util/collection/FilterIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jf/util/collection/FilterIterator;->testAll(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iput-object v0, p0, Lorg/jf/util/collection/FilterIterator;->mNext:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jf/util/collection/FilterIterator;->mNextComputed:Z

    :cond_1
    iget-object p0, p0, Lorg/jf/util/collection/FilterIterator;->mNext:Ljava/lang/Object;

    return-object p0
.end method

.method private testAll(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/util/collection/FilterIterator;->filter:Ljava/util/function/Predicate;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    invoke-direct {p0}, Lorg/jf/util/collection/FilterIterator;->getNext()Ljava/lang/Object;

    iget-boolean p0, p0, Lorg/jf/util/collection/FilterIterator;->mNextComputed:Z

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/util/collection/FilterIterator;->getNext()Ljava/lang/Object;

    move-result-object v0

    iget-boolean v1, p0, Lorg/jf/util/collection/FilterIterator;->mNextComputed:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/jf/util/collection/FilterIterator;->mNextComputed:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/jf/util/collection/FilterIterator;->mNext:Ljava/lang/Object;

    return-object v0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
