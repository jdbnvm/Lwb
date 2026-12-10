.class public interface abstract Lorg/jf/dexlib2/iface/reference/MethodProtoReference;
.super Ljava/lang/Object;
.source "MethodProtoReference.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/reference/Reference;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/iface/reference/Reference;",
        "Ljava/lang/Comparable<",
        "Lorg/jf/dexlib2/iface/reference/MethodProtoReference;",
        ">;"
    }
.end annotation


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 41
    check-cast p1, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/iface/reference/MethodProtoReference;->compareTo(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)I

    move-result p0

    return p0
.end method

.method public abstract compareTo(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)I
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getParameterTypes()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getReturnType()Ljava/lang/String;
.end method

.method public abstract hashCode()I
.end method
