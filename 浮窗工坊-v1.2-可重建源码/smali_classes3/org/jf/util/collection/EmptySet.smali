.class public Lorg/jf/util/collection/EmptySet;
.super Lorg/jf/util/collection/ArraySet;
.source "EmptySet.java"

# interfaces
.implements Lorg/jf/util/collection/Empty;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/jf/util/collection/ArraySet<",
        "TT;>;",
        "Lorg/jf/util/collection/Empty;"
    }
.end annotation


# static fields
.field public static final INS:Lorg/jf/util/collection/EmptySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/collection/EmptySet<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    new-instance v0, Lorg/jf/util/collection/EmptySet;

    invoke-direct {v0}, Lorg/jf/util/collection/EmptySet;-><init>()V

    sput-object v0, Lorg/jf/util/collection/EmptySet;->INS:Lorg/jf/util/collection/EmptySet;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Lorg/jf/util/collection/ArraySet;-><init>()V

    return-void
.end method

.method public static of()Lorg/jf/util/collection/EmptySet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">()",
            "Lorg/jf/util/collection/EmptySet<",
            "TT1;>;"
        }
    .end annotation

    .line 62
    sget-object v0, Lorg/jf/util/collection/EmptySet;->INS:Lorg/jf/util/collection/EmptySet;

    return-object v0
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 35
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty set"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    .line 47
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty set"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clear()V
    .locals 0

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 23
    invoke-static {}, Lorg/jf/util/collection/EmptyIterator;->of()Lorg/jf/util/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 51
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty set"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public size()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    .line 27
    new-array p0, p0, [Ljava/lang/Object;

    return-object p0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([TT1;)[TT1;"
        }
    .end annotation

    return-object p1
.end method
