.class Lorg/jf/dexlib2/base/BaseExceptionHandler$2;
.super Ljava/lang/Object;
.source "BaseExceptionHandler.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/base/BaseExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/jf/dexlib2/iface/ExceptionHandler;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 97
    check-cast p1, Lorg/jf/dexlib2/iface/ExceptionHandler;

    check-cast p2, Lorg/jf/dexlib2/iface/ExceptionHandler;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/base/BaseExceptionHandler$2;->compare(Lorg/jf/dexlib2/iface/ExceptionHandler;Lorg/jf/dexlib2/iface/ExceptionHandler;)I

    move-result p0

    return p0
.end method

.method public compare(Lorg/jf/dexlib2/iface/ExceptionHandler;Lorg/jf/dexlib2/iface/ExceptionHandler;)I
    .locals 0

    .line 99
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    .line 101
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 106
    :cond_1
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    const/4 p0, -0x1

    return p0

    .line 110
    :cond_2
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
