.class Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;
.super Lorg/jf/util/ImmutableConverter;
.source "ImmutableEncodedValueFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/util/ImmutableConverter<",
        "Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;",
        "Lorg/jf/dexlib2/iface/value/EncodedValue;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 130
    invoke-direct {p0}, Lorg/jf/util/ImmutableConverter;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 130
    check-cast p1, Lorg/jf/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;->isImmutable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Z

    move-result p0

    return p0
.end method

.method protected isImmutable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Z
    .locals 0

    .line 133
    instance-of p0, p1, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    return p0
.end method

.method protected bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 130
    check-cast p1, Lorg/jf/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;->makeImmutable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method protected makeImmutable(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;
    .locals 0

    .line 139
    invoke-static {p1}, Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValueFactory;->of(Lorg/jf/dexlib2/iface/value/EncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p0

    return-object p0
.end method
