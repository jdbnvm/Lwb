.class public Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;
.super Lorg/jf/dexlib2/base/value/BaseMethodTypeEncodedValue;

# interfaces
.implements Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;


# instance fields
.field protected final methodProtoReference:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;)V
    .locals 0

    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseMethodTypeEncodedValue;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;->methodProtoReference:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;
    .locals 1

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;->of(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableMethodTypeEncodedValue;->methodProtoReference:Lorg/jf/dexlib2/immutable/reference/ImmutableMethodProtoReference;

    return-object p0
.end method
