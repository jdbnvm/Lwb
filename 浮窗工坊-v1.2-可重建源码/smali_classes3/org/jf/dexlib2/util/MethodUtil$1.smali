.class Lorg/jf/dexlib2/util/MethodUtil$1;
.super Ljava/lang/Object;
.source "MethodUtil.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/util/MethodUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lorg/jf/dexlib2/iface/Method;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 48
    check-cast p1, Lorg/jf/dexlib2/iface/Method;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/util/MethodUtil$1;->test(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method public test(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 51
    invoke-static {p1}, Lorg/jf/dexlib2/util/MethodUtil;->isDirect(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
