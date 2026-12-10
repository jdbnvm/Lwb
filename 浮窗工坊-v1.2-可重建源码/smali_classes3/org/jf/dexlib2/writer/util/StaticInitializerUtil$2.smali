.class Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$2;
.super Ljava/lang/Object;
.source "StaticInitializerUtil.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/writer/util/StaticInitializerUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lorg/jf/dexlib2/iface/Field;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 67
    check-cast p1, Lorg/jf/dexlib2/iface/Field;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$2;->test(Lorg/jf/dexlib2/iface/Field;)Z

    move-result p0

    return p0
.end method

.method public test(Lorg/jf/dexlib2/iface/Field;)Z
    .locals 0

    .line 70
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 71
    invoke-static {p0}, Lorg/jf/dexlib2/util/EncodedValueUtils;->isDefaultValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
