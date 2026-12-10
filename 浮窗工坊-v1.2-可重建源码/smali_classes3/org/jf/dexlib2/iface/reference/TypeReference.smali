.class public interface abstract Lorg/jf/dexlib2/iface/reference/TypeReference;
.super Ljava/lang/Object;
.source "TypeReference.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/reference/Reference;
.implements Ljava/lang/CharSequence;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/iface/reference/Reference;",
        "Ljava/lang/CharSequence;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract compareTo(Ljava/lang/CharSequence;)I
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 50
    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/iface/reference/TypeReference;->compareTo(Ljava/lang/CharSequence;)I

    move-result p0

    return p0
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public abstract hashCode()I
.end method
