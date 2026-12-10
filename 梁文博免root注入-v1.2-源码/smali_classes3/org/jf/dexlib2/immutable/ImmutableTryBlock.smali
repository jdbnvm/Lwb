.class public Lorg/jf/dexlib2/immutable/ImmutableTryBlock;
.super Lorg/jf/dexlib2/base/BaseTryBlock;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/base/BaseTryBlock<",
        "Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;",
        ">;"
    }
.end annotation


# static fields
.field private static final CONVERTER:Lorg/jf/util/ImmutableConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/util/ImmutableConverter<",
            "Lorg/jf/dexlib2/immutable/ImmutableTryBlock;",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field protected final codeUnitCount:I

.field protected final exceptionHandlers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;",
            ">;"
        }
    .end annotation
.end field

.field protected final startCodeAddress:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock$1;

    invoke-direct {v0}, Lorg/jf/dexlib2/immutable/ImmutableTryBlock$1;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    return-void
.end method

.method public constructor <init>(IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseTryBlock;-><init>()V

    iput p1, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->startCodeAddress:I

    iput p2, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->codeUnitCount:I

    invoke-static {p3}, Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;->immutableListOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->exceptionHandlers:Ljava/util/List;

    return-void
.end method

.method public static immutableListOf(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;>;)",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/immutable/ImmutableTryBlock;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->CONVERTER:Lorg/jf/util/ImmutableConverter;

    invoke-virtual {v0, p0}, Lorg/jf/util/ImmutableConverter;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/jf/dexlib2/iface/TryBlock;)Lorg/jf/dexlib2/immutable/ImmutableTryBlock;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/TryBlock<",
            "+",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;)",
            "Lorg/jf/dexlib2/immutable/ImmutableTryBlock;"
        }
    .end annotation

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;-><init>(IILjava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public getCodeUnitCount()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->codeUnitCount:I

    return p0
.end method

.method public getExceptionHandlers()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/immutable/ImmutableExceptionHandler;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->exceptionHandlers:Ljava/util/List;

    return-object p0
.end method

.method public getStartCodeAddress()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/immutable/ImmutableTryBlock;->startCodeAddress:I

    return p0
.end method
