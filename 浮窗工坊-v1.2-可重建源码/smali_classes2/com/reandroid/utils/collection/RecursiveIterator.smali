.class public Lcom/reandroid/utils/collection/RecursiveIterator;
.super Ljava/lang/Object;
.source "RecursiveIterator.java"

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
.field private current:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private currentIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private currentRecursiveIterator:Lcom/reandroid/utils/collection/RecursiveIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/RecursiveIterator<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final filter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private firstProcessed:Z

.field private final function:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "TT;",
            "Ljava/util/Iterator<",
            "+TT;>;>;"
        }
    .end annotation
.end field

.field private item:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/util/function/Function;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/util/function/Function<",
            "TT;",
            "Ljava/util/Iterator<",
            "+TT;>;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/RecursiveIterator;-><init>(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/util/function/Function<",
            "TT;",
            "Ljava/util/Iterator<",
            "+TT;>;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->item:Ljava/lang/Object;

    .line 36
    iput-object p2, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->function:Ljava/util/function/Function;

    .line 37
    iput-object p3, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->filter:Ljava/util/function/Predicate;

    return-void
.end method

.method public static compute(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            "E:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/function/Function<",
            "TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;>;",
            "Ljava/util/function/Function<",
            "TT1;",
            "Ljava/util/Iterator<",
            "+TE;>;>;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    invoke-static {p0, p1, v0, p2}, Lcom/reandroid/utils/collection/RecursiveIterator;->compute(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static compute(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;Ljava/util/function/Function;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            "E:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/function/Function<",
            "TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;",
            "Ljava/util/function/Function<",
            "TT1;",
            "Ljava/util/Iterator<",
            "+TE;>;>;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 137
    new-instance v0, Lcom/reandroid/utils/collection/RecursiveIterator$1;

    new-instance v1, Lcom/reandroid/utils/collection/RecursiveIterator;

    invoke-direct {v1, p0, p1, p2}, Lcom/reandroid/utils/collection/RecursiveIterator;-><init>(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;)V

    invoke-direct {v0, v1, p3}, Lcom/reandroid/utils/collection/RecursiveIterator$1;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.method private computeCurrent()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 66
    iget-boolean v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->firstProcessed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->firstProcessed:Z

    .line 68
    iget-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->item:Ljava/lang/Object;

    .line 69
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/RecursiveIterator;->matches(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 72
    :cond_0
    iput-object v1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->item:Ljava/lang/Object;

    return-object v1

    .line 75
    :cond_1
    iget-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->item:Ljava/lang/Object;

    if-eqz v0, :cond_2

    .line 76
    invoke-direct {p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->initCurrentIterator()V

    .line 78
    :cond_2
    invoke-direct {p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->getCurrentIterator()Ljava/util/Iterator;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 79
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 80
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v1
.end method

.method private getCurrent()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->current:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 60
    invoke-direct {p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->computeCurrent()Ljava/lang/Object;

    move-result-object v0

    .line 61
    iput-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->current:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private getCurrentIterator()Ljava/util/Iterator;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->currentRecursiveIterator:Lcom/reandroid/utils/collection/RecursiveIterator;

    if-eqz v0, :cond_0

    .line 87
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->currentRecursiveIterator:Lcom/reandroid/utils/collection/RecursiveIterator;

    .line 92
    iget-object v1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->currentIterator:Ljava/util/Iterator;

    if-eqz v1, :cond_1

    .line 93
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 94
    new-instance v0, Lcom/reandroid/utils/collection/RecursiveIterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->function:Ljava/util/function/Function;

    iget-object v3, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->filter:Ljava/util/function/Predicate;

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/utils/collection/RecursiveIterator;-><init>(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;)V

    iput-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->currentRecursiveIterator:Lcom/reandroid/utils/collection/RecursiveIterator;

    goto :goto_0

    .line 98
    :cond_1
    iput-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->currentIterator:Ljava/util/Iterator;

    :goto_0
    if-eqz v0, :cond_2

    .line 100
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    .line 101
    invoke-direct {p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->getCurrentIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method private initCurrentIterator()V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->item:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 107
    iput-object v1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->item:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 112
    iget-object v1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->function:Ljava/util/function/Function;

    invoke-interface {v1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Iterator;

    .line 114
    :cond_0
    iput-object v1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->currentIterator:Ljava/util/Iterator;

    return-void
.end method

.method private matches(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 121
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->filter:Ljava/util/function/Predicate;

    if-eqz p0, :cond_1

    .line 122
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static of(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/function/Function<",
            "TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 129
    new-instance v0, Lcom/reandroid/utils/collection/RecursiveIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/RecursiveIterator;-><init>(Ljava/lang/Object;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public static of(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(TT1;",
            "Ljava/util/function/Function<",
            "TT1;",
            "Ljava/util/Iterator<",
            "+TT1;>;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 126
    new-instance v0, Lcom/reandroid/utils/collection/RecursiveIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/RecursiveIterator;-><init>(Ljava/lang/Object;Ljava/util/function/Function;Ljava/util/function/Predicate;)V

    return-object v0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->getCurrent()Ljava/lang/Object;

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

    .line 49
    invoke-direct {p0}, Lcom/reandroid/utils/collection/RecursiveIterator;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 53
    iput-object v1, p0, Lcom/reandroid/utils/collection/RecursiveIterator;->current:Ljava/lang/Object;

    return-object v0

    .line 51
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
