.class public abstract Lcom/reandroid/utils/collection/IterableIterator;
.super Ljava/lang/Object;
.source "IterableIterator.java"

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
.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TE;>;"
        }
    .end annotation
.end field

.field private mCount:I

.field private mCurrent:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private mStop:Z


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TE;>;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/reandroid/utils/collection/IterableIterator;->iterator:Ljava/util/Iterator;

    return-void
.end method

.method private getCurrent()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCurrent:Ljava/util/Iterator;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    const/4 v0, 0x0

    .line 56
    iput-object v0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCurrent:Ljava/util/Iterator;

    .line 57
    :cond_1
    iget-object v0, p0, Lcom/reandroid/utils/collection/IterableIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 58
    iget-object v0, p0, Lcom/reandroid/utils/collection/IterableIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/IterableIterator;->iterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 59
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 60
    iput-object v0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCurrent:Ljava/util/Iterator;

    .line 65
    :cond_2
    iget-object p0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCurrent:Ljava/util/Iterator;

    return-object p0
.end method


# virtual methods
.method public getCountValue()I
    .locals 0

    .line 30
    iget p0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCount:I

    return p0
.end method

.method public hasNext()Z
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/reandroid/utils/collection/IterableIterator;->getCurrent()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 40
    iget-boolean p0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mStop:Z

    if-nez p0, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Lcom/reandroid/utils/collection/IterableIterator;->getCurrent()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 49
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 50
    iget v1, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/utils/collection/IterableIterator;->mCount:I

    return-object v0

    .line 47
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcom/reandroid/utils/collection/IterableIterator;->mStop:Z

    return-void
.end method
