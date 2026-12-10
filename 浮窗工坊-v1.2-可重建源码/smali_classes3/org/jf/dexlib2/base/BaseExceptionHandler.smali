.class public abstract Lorg/jf/dexlib2/base/BaseExceptionHandler;
.super Ljava/lang/Object;
.source "BaseExceptionHandler.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/ExceptionHandler;


# static fields
.field public static final BY_EXCEPTION:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/jf/dexlib2/iface/ExceptionHandler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 97
    new-instance v0, Lorg/jf/dexlib2/base/BaseExceptionHandler$2;

    invoke-direct {v0}, Lorg/jf/dexlib2/base/BaseExceptionHandler$2;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/base/BaseExceptionHandler;->BY_EXCEPTION:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 43
    check-cast p1, Lorg/jf/dexlib2/iface/ExceptionHandler;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->compareTo(Lorg/jf/dexlib2/iface/ExceptionHandler;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lorg/jf/dexlib2/iface/ExceptionHandler;)I
    .locals 2

    .line 79
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 81
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 85
    :cond_0
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 89
    :cond_1
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 92
    :cond_2
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getHandlerCodeAddress()I

    move-result p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 68
    instance-of v0, p1, Lorg/jf/dexlib2/iface/ExceptionHandler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 69
    check-cast p1, Lorg/jf/dexlib2/iface/ExceptionHandler;

    .line 70
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getHandlerCodeAddress()I

    move-result p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public getExceptionTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;
    .locals 2

    .line 47
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_0
    new-instance v1, Lorg/jf/dexlib2/base/BaseExceptionHandler$1;

    invoke-direct {v1, p0, v0}, Lorg/jf/dexlib2/base/BaseExceptionHandler$1;-><init>(Lorg/jf/dexlib2/base/BaseExceptionHandler;Ljava/lang/String;)V

    return-object v1
.end method

.method public hashCode()I
    .locals 1

    .line 61
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    .line 63
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/BaseExceptionHandler;->getHandlerCodeAddress()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
