.class public Lorg/jf/util/collection/ConcatIterables;
.super Ljava/lang/Object;
.source "ConcatIterables.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final iterables:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/Iterable<",
            "+TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Ljava/lang/Iterable<",
            "+TT;>;>;)V"
        }
    .end annotation

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lorg/jf/util/collection/ConcatIterables;->iterables:Ljava/lang/Iterable;

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 12
    iget-object p0, p0, Lorg/jf/util/collection/ConcatIterables;->iterables:Ljava/lang/Iterable;

    if-nez p0, :cond_0

    .line 14
    invoke-static {}, Lorg/jf/util/collection/EmptyIterator;->of()Lorg/jf/util/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 16
    :cond_0
    new-instance v0, Lorg/jf/util/collection/ConcatIterators;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/jf/util/collection/ConcatIterators;-><init>(Ljava/util/Iterator;Z)V

    return-object v0
.end method
