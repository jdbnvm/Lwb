.class Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler$1;
.super Lorg/jf/util/ImmutableConverter;
.source "ImmutableExceptionHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/util/ImmutableConverter<",
        "Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;",
        "Lorg/jf/dexlib2/iface/ExceptionHandler;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Lorg/jf/util/ImmutableConverter;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 74
    check-cast p1, Lorg/jf/dexlib2/iface/ExceptionHandler;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler$1;->isImmutable(Lorg/jf/dexlib2/iface/ExceptionHandler;)Z

    move-result p0

    return p0
.end method

.method protected isImmutable(Lorg/jf/dexlib2/iface/ExceptionHandler;)Z
    .locals 0

    .line 77
    instance-of p0, p1, Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;

    return p0
.end method

.method protected bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 74
    check-cast p1, Lorg/jf/dexlib2/iface/ExceptionHandler;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler$1;->makeImmutable(Lorg/jf/dexlib2/iface/ExceptionHandler;)Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;

    move-result-object p0

    return-object p0
.end method

.method protected makeImmutable(Lorg/jf/dexlib2/iface/ExceptionHandler;)Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;
    .locals 0

    .line 83
    invoke-static {p1}, Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;->of(Lorg/jf/dexlib2/iface/ExceptionHandler;)Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;

    move-result-object p0

    return-object p0
.end method
