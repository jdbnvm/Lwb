.class public Lcom/reandroid/utils/collection/ArrayIterator;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Lcom/reandroid/utils/collection/SizedItem;
.implements Lcom/reandroid/utils/collection/SizedIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;",
        "Lcom/reandroid/utils/collection/SizedItem;",
        "Lcom/reandroid/utils/collection/SizedIterator;"
    }
.end annotation


# instance fields
.field private final elements:[Ljava/lang/Object;

.field private index:I

.field private final mFilter:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "-TT;>;"
        }
    .end annotation
.end field

.field private final mLength:I

.field private mNext:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final mStart:I


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;Ljava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;IILjava/util/function/Predicate;)V

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;IILjava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "II",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/utils/collection/ArrayIterator;->elements:[Ljava/lang/Object;

    iput p2, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mStart:I

    iput p3, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mLength:I

    iput-object p4, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mFilter:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;Ljava/util/function/Predicate;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/util/function/Predicate<",
            "-TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;IILjava/util/function/Predicate;)V

    return-void
.end method

.method private getNext()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/reandroid/utils/collection/ArrayIterator;->elements:[Ljava/lang/Object;

    iget-object v1, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mNext:Ljava/lang/Object;

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    :cond_0
    iget v1, p0, Lcom/reandroid/utils/collection/ArrayIterator;->index:I

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mLength:I

    if-ge v1, v2, :cond_1

    iget v2, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mStart:I

    add-int/2addr v2, v1

    aget-object v2, v0, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/utils/collection/ArrayIterator;->index:I

    invoke-direct {p0, v2}, Lcom/reandroid/utils/collection/ArrayIterator;->testAll(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iput-object v2, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mNext:Ljava/lang/Object;

    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mNext:Ljava/lang/Object;

    return-object p0
.end method

.method private static isEmpty([Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    array-length v1, p0

    if-eqz v1, :cond_1

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    if-eqz v4, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static of([Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static of([Ljava/lang/Object;II)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            "II)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;II)V

    return-object v0
.end method

.method public static of([Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            "Ljava/util/function/Predicate<",
            "-TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;Ljava/util/function/Predicate;)V

    return-object v0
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

    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mFilter:Ljava/util/function/Predicate;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getRemainingSize()I
    .locals 1

    iget v0, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mLength:I

    iget p0, p0, Lcom/reandroid/utils/collection/ArrayIterator;->index:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public hasNext()Z
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->getNext()Ljava/lang/Object;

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

    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayIterator;->getNext()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mNext:Ljava/lang/Object;

    return-object v0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public size()I
    .locals 0

    iget p0, p0, Lcom/reandroid/utils/collection/ArrayIterator;->mLength:I

    return p0
.end method
