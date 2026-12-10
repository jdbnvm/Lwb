.class public abstract Lorg/jf/baksmali/Adaptors/MethodItem;
.super Ljava/lang/Object;
.source "MethodItem.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/jf/baksmali/Adaptors/MethodItem;",
        ">;"
    }
.end annotation


# instance fields
.field protected final codeAddress:I


# direct methods
.method protected constructor <init>(I)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lorg/jf/baksmali/Adaptors/MethodItem;->codeAddress:I

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 35
    check-cast p1, Lorg/jf/baksmali/Adaptors/MethodItem;

    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->compareTo(Lorg/jf/baksmali/Adaptors/MethodItem;)I

    move-result p0

    return p0
.end method

.method public compareTo(Lorg/jf/baksmali/Adaptors/MethodItem;)I
    .locals 2

    .line 50
    iget v0, p0, Lorg/jf/baksmali/Adaptors/MethodItem;->codeAddress:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p1, Lorg/jf/baksmali/Adaptors/MethodItem;->codeAddress:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result v0

    if-nez v0, :cond_0

    .line 53
    invoke-virtual {p0}, Lorg/jf/baksmali/Adaptors/MethodItem;->getSortOrder()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {p1}, Lorg/jf/baksmali/Adaptors/MethodItem;->getSortOrder()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Double;->compareTo(Ljava/lang/Double;)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method public getCodeAddress()I
    .locals 0

    .line 43
    iget p0, p0, Lorg/jf/baksmali/Adaptors/MethodItem;->codeAddress:I

    return p0
.end method

.method public abstract getSortOrder()D
.end method

.method public abstract writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
