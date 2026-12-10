.class public interface abstract Lorg/jf/dexlib2/iface/reference/MethodHandleReference;
.super Ljava/lang/Object;
.source "MethodHandleReference.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/reference/Reference;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/iface/reference/Reference;",
        "Ljava/lang/Comparable<",
        "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
        ">;"
    }
.end annotation


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 40
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/iface/reference/MethodHandleReference;->compareTo(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public abstract compareTo(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)I
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getMemberReference()Lorg/jf/dexlib2/iface/reference/Reference;
.end method

.method public abstract getMethodHandleType()I
.end method

.method public abstract hashCode()I
.end method
