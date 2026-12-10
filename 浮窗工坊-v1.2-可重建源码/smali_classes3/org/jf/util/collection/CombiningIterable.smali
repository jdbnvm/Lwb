.class public Lorg/jf/util/collection/CombiningIterable;
.super Ljava/lang/Object;
.source "CombiningIterable.java"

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
.field private final iterable1:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private final iterable2:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TT;>;",
            "Ljava/lang/Iterable<",
            "+TT;>;)V"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lorg/jf/util/collection/CombiningIterable;->iterable1:Ljava/lang/Iterable;

    .line 11
    iput-object p2, p0, Lorg/jf/util/collection/CombiningIterable;->iterable2:Ljava/lang/Iterable;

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

    .line 16
    iget-object v0, p0, Lorg/jf/util/collection/CombiningIterable;->iterable1:Ljava/lang/Iterable;

    if-eqz v0, :cond_0

    .line 17
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 21
    :goto_0
    new-instance v1, Lorg/jf/util/collection/CombiningIterator;

    iget-object p0, p0, Lorg/jf/util/collection/CombiningIterable;->iterable2:Ljava/lang/Iterable;

    invoke-direct {v1, v0, p0}, Lorg/jf/util/collection/CombiningIterator;-><init>(Ljava/util/Iterator;Ljava/lang/Iterable;)V

    return-object v1
.end method
