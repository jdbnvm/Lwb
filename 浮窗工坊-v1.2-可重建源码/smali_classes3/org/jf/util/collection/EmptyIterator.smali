.class public Lorg/jf/util/collection/EmptyIterator;
.super Ljava/lang/Object;
.source "EmptyIterator.java"

# interfaces
.implements Ljava/util/ListIterator;
.implements Lorg/jf/util/collection/Empty;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "TT;>;",
        "Lorg/jf/util/collection/Empty;"
    }
.end annotation


# static fields
.field public static final INS:Lorg/jf/util/collection/EmptyIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/collection/EmptyIterator<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Lorg/jf/util/collection/EmptyIterator;

    invoke-direct {v0}, Lorg/jf/util/collection/EmptyIterator;-><init>()V

    sput-object v0, Lorg/jf/util/collection/EmptyIterator;->INS:Lorg/jf/util/collection/EmptyIterator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static of()Lorg/jf/util/collection/EmptyIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">()",
            "Lorg/jf/util/collection/EmptyIterator<",
            "TT1;>;"
        }
    .end annotation

    .line 48
    sget-object v0, Lorg/jf/util/collection/EmptyIterator;->INS:Lorg/jf/util/collection/EmptyIterator;

    return-object v0
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 44
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public hasNext()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public hasPrevious()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Empty iterator"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public nextIndex()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public previous()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 22
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Empty iterator"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public previousIndex()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public remove()V
    .locals 1

    .line 34
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Empty iterator"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 39
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
