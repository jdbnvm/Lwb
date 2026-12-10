.class public abstract Lcom/reandroid/utils/collection/ReversedIterator;
.super Ljava/lang/Object;
.source "ReversedIterator.java"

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
.field private index:I

.field private final mEndIndex:I

.field private mNext:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sub-int p2, p1, p2

    if-gez p2, :cond_0

    const/4 p2, 0x0

    .line 32
    :cond_0
    iput p2, p0, Lcom/reandroid/utils/collection/ReversedIterator;->mEndIndex:I

    .line 33
    iput p1, p0, Lcom/reandroid/utils/collection/ReversedIterator;->index:I

    return-void
.end method

.method private computeNext()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/reandroid/utils/collection/ReversedIterator;->mNext:Ljava/lang/Object;

    :goto_0
    if-nez v0, :cond_0

    .line 51
    iget v1, p0, Lcom/reandroid/utils/collection/ReversedIterator;->index:I

    iget v2, p0, Lcom/reandroid/utils/collection/ReversedIterator;->mEndIndex:I

    if-lt v1, v2, :cond_0

    .line 52
    invoke-virtual {p0, v1}, Lcom/reandroid/utils/collection/ReversedIterator;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/utils/collection/ReversedIterator;->testAll(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 53
    iget v1, p0, Lcom/reandroid/utils/collection/ReversedIterator;->index:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/reandroid/utils/collection/ReversedIterator;->index:I

    goto :goto_0

    .line 55
    :cond_0
    iput-object v0, p0, Lcom/reandroid/utils/collection/ReversedIterator;->mNext:Ljava/lang/Object;

    return-object v0
.end method

.method public static of(Ljava/util/List;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "+TT1;>;)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 63
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 65
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v0, -0x1

    .line 67
    invoke-static {p0, v1, v0}, Lcom/reandroid/utils/collection/ReversedIterator;->of(Ljava/util/List;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/util/List;I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "+TT1;>;I)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    .line 70
    invoke-static {p0, p1, v0}, Lcom/reandroid/utils/collection/ReversedIterator;->of(Ljava/util/List;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/util/List;II)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "+TT1;>;II)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    .line 73
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 76
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ReversedIterator$1;

    invoke-direct {v0, p1, p2, p0}, Lcom/reandroid/utils/collection/ReversedIterator$1;-><init>(IILjava/util/List;)V

    return-object v0
.end method

.method public static of([Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 2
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

    if-eqz p0, :cond_0

    .line 86
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 89
    array-length v0, p0

    add-int/lit8 v1, v0, -0x1

    .line 90
    invoke-static {p0, v1, v0}, Lcom/reandroid/utils/collection/ReversedIterator;->of([Ljava/lang/Object;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 87
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public static of([Ljava/lang/Object;I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            "I)",
            "Ljava/util/Iterator<",
            "TT1;>;"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    .line 93
    invoke-static {p0, p1, v0}, Lcom/reandroid/utils/collection/ReversedIterator;->of([Ljava/lang/Object;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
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

    if-eqz p0, :cond_0

    .line 96
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 99
    new-instance v0, Lcom/reandroid/utils/collection/ReversedIterator$2;

    invoke-direct {v0, p1, p2, p0}, Lcom/reandroid/utils/collection/ReversedIterator$2;-><init>(II[Ljava/lang/Object;)V

    return-object v0

    .line 97
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method private testAll(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    return-object p1
.end method


# virtual methods
.method public abstract get(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public hasNext()Z
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ReversedIterator;->computeNext()Ljava/lang/Object;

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

    .line 45
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ReversedIterator;->computeNext()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 46
    iput-object v1, p0, Lcom/reandroid/utils/collection/ReversedIterator;->mNext:Ljava/lang/Object;

    return-object v0
.end method
