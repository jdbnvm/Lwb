.class public Lcom/reandroid/utils/collection/ComputeIterator;
.super Ljava/lang/Object;
.source "ComputeIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        "T:",
        "Ljava/lang/Object;",
        ">",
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
            "TT;>;"
        }
    .end annotation
.end field

.field private final function:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "-TE;TT;>;"
        }
    .end annotation
.end field

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TE;>;"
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


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ljava/util/function/Function;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TE;>;",
            "Ljava/util/function/Function<",
            "-TE;TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/function/Function;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TE;>;",
            "Ljava/util/function/Function<",
            "-TE;TT;>;",
            "Ljava/util/function/Predicate<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/utils/collection/ComputeIterator;->iterator:Ljava/util/Iterator;

    .line 30
    iput-object p2, p0, Lcom/reandroid/utils/collection/ComputeIterator;->function:Ljava/util/function/Function;

    .line 31
    iput-object p3, p0, Lcom/reandroid/utils/collection/ComputeIterator;->filter:Ljava/util/function/Predicate;

    return-void
.end method

.method private getNext()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/reandroid/utils/collection/ComputeIterator;->mNext:Ljava/lang/Object;

    if-nez v0, :cond_2

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/reandroid/utils/collection/ComputeIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 52
    iget-object v0, p0, Lcom/reandroid/utils/collection/ComputeIterator;->function:Ljava/util/function/Function;

    iget-object v1, p0, Lcom/reandroid/utils/collection/ComputeIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    iget-object v1, p0, Lcom/reandroid/utils/collection/ComputeIterator;->filter:Ljava/util/function/Predicate;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 55
    :cond_1
    iput-object v0, p0, Lcom/reandroid/utils/collection/ComputeIterator;->mNext:Ljava/lang/Object;

    .line 61
    :cond_2
    iget-object p0, p0, Lcom/reandroid/utils/collection/ComputeIterator;->mNext:Ljava/lang/Object;

    return-object p0
.end method

.method public static of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E1:",
            "Ljava/lang/Object;",
            "T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TE1;>;",
            "Ljava/util/function/Function<",
            "-TE1;TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 64
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 65
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 67
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ComputeIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/ComputeIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ComputeIterator;->getNext()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ComputeIterator;->getNext()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 46
    iput-object v1, p0, Lcom/reandroid/utils/collection/ComputeIterator;->mNext:Ljava/lang/Object;

    return-object v0

    .line 44
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
