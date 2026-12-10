.class public abstract Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;
.super Ljava/lang/Object;
.source "BaseArrayEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 44
    check-cast p1, Lorg/jf/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;->compareTo(Lorg/jf/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lorg/jf/dexlib2/iface/value/EncodedValue;)I
    .locals 2

    .line 60
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;->getValueType()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 62
    :cond_0
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p0

    check-cast p1, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/jf/util/CollectionUtils;->compareAsList(Ljava/util/Collection;Ljava/util/Collection;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 52
    instance-of v0, p1, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p0

    check-cast p1, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getValueType()I
    .locals 0

    const/16 p0, 0x1c

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 47
    invoke-virtual {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 69
    sget-object v0, Lorg/jf/dexlib2/formatter/DexFormatter;->INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
