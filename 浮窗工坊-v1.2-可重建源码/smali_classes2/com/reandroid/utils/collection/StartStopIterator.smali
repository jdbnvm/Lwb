.class public Lcom/reandroid/utils/collection/StartStopIterator;
.super Ljava/lang/Object;
.source "StartStopIterator.java"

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
.field private final excludeStop:Z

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

.field private mStarted:Z

.field private mStopped:Z

.field private final startPredicate:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private final stopPredicate:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-boolean p1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->excludeStop:Z

    .line 41
    iput-object p2, p0, Lcom/reandroid/utils/collection/StartStopIterator;->iterator:Ljava/util/Iterator;

    .line 42
    iput-object p3, p0, Lcom/reandroid/utils/collection/StartStopIterator;->startPredicate:Ljava/util/function/Predicate;

    .line 43
    iput-object p4, p0, Lcom/reandroid/utils/collection/StartStopIterator;->stopPredicate:Ljava/util/function/Predicate;

    if-nez p3, :cond_0

    const/4 p1, 0x1

    .line 46
    iput-boolean p1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mStarted:Z

    :cond_0
    return-void
.end method

.method private getNext()Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mNext:Ljava/lang/Object;

    if-nez v0, :cond_4

    .line 66
    iget-boolean v1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mStopped:Z

    if-nez v1, :cond_4

    .line 69
    iget-object v1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->iterator:Ljava/util/Iterator;

    .line 70
    iget-object v2, p0, Lcom/reandroid/utils/collection/StartStopIterator;->startPredicate:Ljava/util/function/Predicate;

    .line 71
    iget-boolean v3, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mStarted:Z

    .line 72
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    .line 73
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    if-nez v3, :cond_1

    .line 78
    invoke-interface {v2, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 79
    iput-boolean v5, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mStarted:Z

    .line 86
    :cond_1
    iget-object v1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->stopPredicate:Ljava/util/function/Predicate;

    if-eqz v0, :cond_2

    if-eqz v1, :cond_3

    .line 87
    invoke-interface {v1, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 88
    :cond_2
    iput-boolean v5, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mStopped:Z

    .line 89
    iget-boolean v1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->excludeStop:Z

    if-eqz v1, :cond_3

    const/4 v0, 0x0

    .line 93
    :cond_3
    iput-object v0, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mNext:Ljava/lang/Object;

    :cond_4
    return-object v0
.end method

.method public static of(Ljava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 112
    invoke-static {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/StartStopIterator;->of(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(Z",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 101
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    .line 105
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 107
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/StartStopIterator;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/reandroid/utils/collection/StartStopIterator;-><init>(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    return-object v0

    .line 102
    :cond_1
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public static start(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 116
    invoke-static {v0, p0, p1, v1}, Lcom/reandroid/utils/collection/StartStopIterator;->of(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static stop(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 120
    invoke-static {v0, p0, v1, p1}, Lcom/reandroid/utils/collection/StartStopIterator;->of(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static stop(Ljava/util/Iterator;Ljava/util/function/Predicate;Z)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;Z)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 125
    invoke-static {p2, p0, v0, p1}, Lcom/reandroid/utils/collection/StartStopIterator;->of(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static stopExclude(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 128
    invoke-static {v0, p0, v1, p1}, Lcom/reandroid/utils/collection/StartStopIterator;->of(ZLjava/util/Iterator;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/reandroid/utils/collection/StartStopIterator;->getNext()Ljava/lang/Object;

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

    .line 56
    invoke-direct {p0}, Lcom/reandroid/utils/collection/StartStopIterator;->getNext()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 60
    iput-object v1, p0, Lcom/reandroid/utils/collection/StartStopIterator;->mNext:Ljava/lang/Object;

    return-object v0

    .line 58
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
