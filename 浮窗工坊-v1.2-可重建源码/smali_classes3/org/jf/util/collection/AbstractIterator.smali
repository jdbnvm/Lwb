.class public abstract Lorg/jf/util/collection/AbstractIterator;
.super Ljava/lang/Object;
.source "AbstractIterator.java"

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
.field private mFinished:Z

.field private mNext:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getNext()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lorg/jf/util/collection/AbstractIterator;->mNext:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 33
    iget-boolean v1, p0, Lorg/jf/util/collection/AbstractIterator;->mFinished:Z

    if-nez v1, :cond_0

    .line 36
    invoke-virtual {p0}, Lorg/jf/util/collection/AbstractIterator;->computeNext()Ljava/lang/Object;

    move-result-object v0

    .line 37
    iput-object v0, p0, Lorg/jf/util/collection/AbstractIterator;->mNext:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public abstract computeNext()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public final endOfData()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lorg/jf/util/collection/AbstractIterator;->mFinished:Z

    const/4 p0, 0x0

    return-object p0
.end method

.method public hasNext()Z
    .locals 0

    .line 19
    invoke-direct {p0}, Lorg/jf/util/collection/AbstractIterator;->getNext()Ljava/lang/Object;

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

    .line 24
    invoke-direct {p0}, Lorg/jf/util/collection/AbstractIterator;->getNext()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 28
    iput-object v1, p0, Lorg/jf/util/collection/AbstractIterator;->mNext:Ljava/lang/Object;

    return-object v0

    .line 26
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
