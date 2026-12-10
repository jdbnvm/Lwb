.class public Lorg/jf/util/collection/ArrayListIterator;
.super Lorg/jf/util/collection/ArrayIterator;
.source "ArrayListIterator.java"

# interfaces
.implements Ljava/util/ListIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/jf/util/collection/ArrayIterator<",
        "TT;>;",
        "Ljava/util/ListIterator<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1}, Lorg/jf/util/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;I)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1}, Lorg/jf/util/collection/ArrayListIterator;-><init>([Ljava/lang/Object;)V

    .line 11
    invoke-virtual {p0, p2}, Lorg/jf/util/collection/ArrayListIterator;->setIndex(I)I

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method public hasPrevious()Z
    .locals 0

    .line 15
    invoke-virtual {p0}, Lorg/jf/util/collection/ArrayListIterator;->getIndex()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public nextIndex()I
    .locals 1

    .line 26
    invoke-virtual {p0}, Lorg/jf/util/collection/ArrayListIterator;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lorg/jf/util/collection/ArrayListIterator;->setIndex(I)I

    move-result p0

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Lorg/jf/util/collection/ArrayListIterator;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 20
    invoke-virtual {p0, v0}, Lorg/jf/util/collection/ArrayListIterator;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 21
    invoke-virtual {p0, v0}, Lorg/jf/util/collection/ArrayListIterator;->setIndex(I)I

    return-object v1
.end method

.method public previousIndex()I
    .locals 1

    .line 31
    invoke-virtual {p0}, Lorg/jf/util/collection/ArrayListIterator;->getIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/jf/util/collection/ArrayListIterator;->setIndex(I)I

    move-result p0

    return p0
.end method

.method public remove()V
    .locals 0

    return-void
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method
