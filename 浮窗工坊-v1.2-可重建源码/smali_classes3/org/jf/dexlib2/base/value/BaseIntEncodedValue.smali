.class public abstract Lorg/jf/dexlib2/base/value/BaseIntEncodedValue;
.super Ljava/lang/Object;
.source "BaseIntEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/value/IntEncodedValue;


# direct methods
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
    check-cast p1, Lorg/jf/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/base/value/BaseIntEncodedValue;->compareTo(Lorg/jf/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lorg/jf/dexlib2/iface/value/EncodedValue;)I
    .locals 2

    .line 59
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseIntEncodedValue;->getValueType()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 61
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseIntEncodedValue;->getValue()I

    move-result p0

    check-cast p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 51
    instance-of v0, p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseIntEncodedValue;->getValue()I

    move-result p0

    check-cast p1, Lorg/jf/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public getValueType()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 46
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseIntEncodedValue;->getValue()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lorg/jf/dexlib2/formatter/DexFormatter;->INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
