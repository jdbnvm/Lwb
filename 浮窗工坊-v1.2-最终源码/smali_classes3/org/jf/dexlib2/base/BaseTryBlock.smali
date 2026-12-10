.class public abstract Lorg/jf/dexlib2/base/BaseTryBlock;
.super Ljava/lang/Object;
.source "BaseTryBlock.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/TryBlock;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<EH::",
        "Lorg/jf/dexlib2/iface/ExceptionHandler;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/iface/TryBlock<",
        "TEH;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 40
    instance-of v0, p1, Lorg/jf/dexlib2/iface/TryBlock;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 41
    check-cast p1, Lorg/jf/dexlib2/iface/TryBlock;

    .line 42
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;->getStartCodeAddress()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 43
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;->getCodeUnitCount()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 44
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method
