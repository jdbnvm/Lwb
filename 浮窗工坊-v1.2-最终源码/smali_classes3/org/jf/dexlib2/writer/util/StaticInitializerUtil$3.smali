.class Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$3;
.super Ljava/lang/Object;
.source "StaticInitializerUtil.java"

# interfaces
.implements Ljava/util/function/Function;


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
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/iface/Field;",
        "Lorg/jf/dexlib2/iface/value/EncodedValue;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 75
    check-cast p1, Lorg/jf/dexlib2/iface/Field;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$3;->apply(Lorg/jf/dexlib2/iface/Field;)Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lorg/jf/dexlib2/iface/Field;)Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 0

    .line 78
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    if-nez p0, :cond_0

    .line 80
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->defaultValueForType(Ljava/lang/String;)Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    :cond_0
    return-object p0
.end method
