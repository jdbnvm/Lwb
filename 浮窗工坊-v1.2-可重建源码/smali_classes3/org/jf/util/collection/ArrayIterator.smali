.class public Lorg/jf/util/collection/ArrayIterator;
.super Ljava/lang/Object;
.source "ArrayIterator.java"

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
.field private final elements:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field private index:I


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lorg/jf/util/collection/ArrayIterator;->elements:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 15
    iget-object p0, p0, Lorg/jf/util/collection/ArrayIterator;->elements:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0
.end method

.method getIndex()I
    .locals 0

    .line 18
    iget p0, p0, Lorg/jf/util/collection/ArrayIterator;->index:I

    return p0
.end method

.method public hasNext()Z
    .locals 1

    .line 33
    iget v0, p0, Lorg/jf/util/collection/ArrayIterator;->index:I

    invoke-virtual {p0}, Lorg/jf/util/collection/ArrayIterator;->length()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public length()I
    .locals 0

    .line 26
    iget-object p0, p0, Lorg/jf/util/collection/ArrayIterator;->elements:[Ljava/lang/Object;

    if-eqz p0, :cond_0

    .line 27
    array-length p0, p0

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

    .line 37
    iget-object v0, p0, Lorg/jf/util/collection/ArrayIterator;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/jf/util/collection/ArrayIterator;->index:I

    aget-object v0, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 38
    iput v1, p0, Lorg/jf/util/collection/ArrayIterator;->index:I

    return-object v0
.end method

.method setIndex(I)I
    .locals 0

    .line 21
    iput p1, p0, Lorg/jf/util/collection/ArrayIterator;->index:I

    return p1
.end method
