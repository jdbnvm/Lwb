.class public Lcom/reandroid/utils/collection/UniqueIterator;
.super Lcom/reandroid/utils/collection/FilterIterator;
.source "UniqueIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/reandroid/utils/collection/FilterIterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private excludeSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TT;>;"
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
            "+TT;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-void
.end method

.method private addExclude(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/reandroid/utils/collection/UniqueIterator;->excludeSet:Ljava/util/Set;

    if-nez v0, :cond_1

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 47
    iput-object v0, p0, Lcom/reandroid/utils/collection/UniqueIterator;->excludeSet:Ljava/util/Set;

    .line 49
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public static of(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 76
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 79
    instance-of v0, p0, Lcom/reandroid/utils/collection/UniqueIterator;

    if-eqz v0, :cond_0

    .line 80
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 82
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0

    .line 77
    :cond_1
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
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

    if-eqz p0, :cond_1

    .line 85
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    .line 89
    instance-of v0, p0, Lcom/reandroid/utils/collection/UniqueIterator;

    if-eqz v0, :cond_0

    .line 90
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0

    .line 93
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/UniqueIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/UniqueIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    return-object v0

    .line 86
    :cond_1
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public exclude(Ljava/lang/Object;)Lcom/reandroid/utils/collection/UniqueIterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/reandroid/utils/collection/UniqueIterator<",
            "TT;>;"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/UniqueIterator;->addExclude(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 55
    invoke-super {p0}, Lcom/reandroid/utils/collection/FilterIterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/UniqueIterator;->addExclude(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public onFinished()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/reandroid/utils/collection/UniqueIterator;->excludeSet:Ljava/util/Set;

    if-eqz v0, :cond_0

    .line 71
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/reandroid/utils/collection/UniqueIterator;->excludeSet:Ljava/util/Set;

    :cond_0
    return-void
.end method

.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 63
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/UniqueIterator;->excludeSet:Ljava/util/Set;

    if-eqz p0, :cond_1

    .line 64
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
