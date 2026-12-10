.class public Lcom/reandroid/utils/collection/ListItr;
.super Ljava/lang/Object;
.source "ListItr.java"

# interfaces
.implements Ljava/util/ListIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static empty_itr:Lcom/reandroid/utils/collection/ListItr;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ListItr<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private cursor:I

.field private lastRet:I

.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/reandroid/utils/collection/ListItr;-><init>(Ljava/util/List;I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;I)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    .line 28
    iput p2, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    const/4 p1, -0x1

    .line 29
    iput p1, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    return-void
.end method

.method public static empty()Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/ListIterator<",
            "TT1;>;"
        }
    .end annotation

    .line 89
    sget-object v0, Lcom/reandroid/utils/collection/ListItr;->empty_itr:Lcom/reandroid/utils/collection/ListItr;

    if-nez v0, :cond_0

    .line 91
    new-instance v0, Lcom/reandroid/utils/collection/ListItr;

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyList;->of()Lcom/reandroid/utils/collection/EmptyList;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ListItr;-><init>(Ljava/util/List;)V

    .line 92
    sput-object v0, Lcom/reandroid/utils/collection/ListItr;->empty_itr:Lcom/reandroid/utils/collection/ListItr;

    :cond_0
    return-object v0
.end method

.method public static of(Ljava/util/List;)Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT1;>;)",
            "Ljava/util/ListIterator<",
            "TT1;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 98
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ListItr;->of(Ljava/util/List;I)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/util/List;I)Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT1;>;I)",
            "Ljava/util/ListIterator<",
            "TT1;>;"
        }
    .end annotation

    .line 101
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p1

    if-gtz v0, :cond_0

    .line 102
    invoke-static {}, Lcom/reandroid/utils/collection/ListItr;->empty()Ljava/util/ListIterator;

    move-result-object p0

    return-object p0

    .line 104
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ListItr;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/utils/collection/ListItr;-><init>(Ljava/util/List;I)V

    return-object v0
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 81
    iget v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    .line 82
    iget-object v1, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    .line 83
    iput v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    const/4 p1, -0x1

    .line 84
    iput p1, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    return-void
.end method

.method public hasNext()Z
    .locals 1

    .line 37
    iget v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    iget-object p0, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasPrevious()Z
    .locals 0

    .line 48
    iget p0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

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

    .line 41
    iget v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    .line 42
    iput v0, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    add-int/lit8 v1, v0, 0x1

    .line 43
    iput v1, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    .line 44
    iget-object p0, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public nextIndex()I
    .locals 0

    .line 52
    iget p0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 67
    iget v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    .line 71
    iput v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    .line 72
    iput v0, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    .line 73
    iget-object p0, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 69
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public previousIndex()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public remove()V
    .locals 2

    .line 60
    iget v0, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    .line 61
    iget-object v1, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 62
    iput v0, p0, Lcom/reandroid/utils/collection/ListItr;->cursor:I

    const/4 v0, -0x1

    .line 63
    iput v0, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    return-void
.end method

.method public set(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/reandroid/utils/collection/ListItr;->list:Ljava/util/List;

    iget p0, p0, Lcom/reandroid/utils/collection/ListItr;->lastRet:I

    invoke-interface {v0, p0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
