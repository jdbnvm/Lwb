.class public interface abstract Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;
.super Ljava/lang/Object;
.source "MethodHandleEncodedValue.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/value/EncodedValue;


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 42
    check-cast p1, Lorg/jf/dexlib2/iface/value/EncodedValue;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;->compareTo(Lorg/jf/dexlib2/iface/value/EncodedValue;)I

    move-result p0

    return p0
.end method

.method public abstract compareTo(Lorg/jf/dexlib2/iface/value/EncodedValue;)I
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getValue()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;
.end method

.method public abstract hashCode()I
.end method
