.class public Lcom/reandroid/utils/collection/IndexIterator;
.super Ljava/lang/Object;
.source "IndexIterator.java"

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
.field private final mFilter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private mIndex:I

.field private mNext:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final mSupplier:Lcom/reandroid/utils/collection/SizedSupplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/SizedSupplier<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/utils/collection/SizedSupplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/utils/collection/SizedSupplier<",
            "+TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/utils/collection/SizedSupplier;Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/utils/collection/SizedSupplier<",
            "+TT;>;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/reandroid/utils/collection/IndexIterator;->mSupplier:Lcom/reandroid/utils/collection/SizedSupplier;

    .line 29
    iput-object p2, p0, Lcom/reandroid/utils/collection/IndexIterator;->mFilter:Ljava/util/function/Predicate;

    return-void
.end method

.method private getNext()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/reandroid/utils/collection/IndexIterator;->mNext:Ljava/lang/Object;

    if-nez v0, :cond_1

    .line 50
    :cond_0
    iget v0, p0, Lcom/reandroid/utils/collection/IndexIterator;->mIndex:I

    iget-object v1, p0, Lcom/reandroid/utils/collection/IndexIterator;->mSupplier:Lcom/reandroid/utils/collection/SizedSupplier;

    invoke-interface {v1}, Lcom/reandroid/utils/collection/SizedSupplier;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 51
    iget-object v0, p0, Lcom/reandroid/utils/collection/IndexIterator;->mSupplier:Lcom/reandroid/utils/collection/SizedSupplier;

    iget v1, p0, Lcom/reandroid/utils/collection/IndexIterator;->mIndex:I

    invoke-interface {v0, v1}, Lcom/reandroid/utils/collection/SizedSupplier;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 52
    iget v1, p0, Lcom/reandroid/utils/collection/IndexIterator;->mIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/utils/collection/IndexIterator;->mIndex:I

    .line 53
    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/IndexIterator;->testAll(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 54
    iput-object v0, p0, Lcom/reandroid/utils/collection/IndexIterator;->mNext:Ljava/lang/Object;

    .line 59
    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/IndexIterator;->mNext:Ljava/lang/Object;

    return-object p0
.end method

.method public static of(Lcom/reandroid/utils/collection/SizedSupplier;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/reandroid/utils/collection/SizedSupplier<",
            "TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 70
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/IndexIterator;->of(Lcom/reandroid/utils/collection/SizedSupplier;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/utils/collection/SizedSupplier;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/reandroid/utils/collection/SizedSupplier<",
            "TT1;>;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 73
    invoke-interface {p0}, Lcom/reandroid/utils/collection/SizedSupplier;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    new-instance v0, Lcom/reandroid/utils/collection/IndexIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;Ljava/util/function/Predicate;)V

    return-object v0

    .line 74
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method private testAll(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 65
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/IndexIterator;->mFilter:Ljava/util/function/Predicate;

    if-eqz p0, :cond_1

    .line 66
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/reandroid/utils/collection/IndexIterator;->getNext()Ljava/lang/Object;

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

    .line 40
    invoke-direct {p0}, Lcom/reandroid/utils/collection/IndexIterator;->getNext()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 44
    iput-object v1, p0, Lcom/reandroid/utils/collection/IndexIterator;->mNext:Ljava/lang/Object;

    return-object v0

    .line 42
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
