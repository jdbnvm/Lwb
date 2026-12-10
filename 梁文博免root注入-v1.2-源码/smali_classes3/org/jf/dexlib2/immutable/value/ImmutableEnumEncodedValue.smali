.class public Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;
.super Lorg/jf/dexlib2/base/value/BaseEnumEncodedValue;

# interfaces
.implements Lorg/jf/dexlib2/immutable/value/ImmutableEncodedValue;


# instance fields
.field protected final value:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V
    .locals 0

    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseEnumEncodedValue;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;->value:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    return-void
.end method

.method public static of(Lorg/jf/dexlib2/iface/value/EnumEncodedValue;)Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;
    .locals 1

    instance-of v0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    return-object p0

    :cond_0
    new-instance v0, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/EnumEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;

    move-result-object p0

    invoke-static {p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;->of(Lorg/jf/dexlib2/iface/reference/FieldReference;)Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;-><init>(Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic getValue()Lorg/jf/dexlib2/iface/reference/FieldReference;
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;->getValue()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/value/ImmutableEnumEncodedValue;->value:Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    return-object p0
.end method
