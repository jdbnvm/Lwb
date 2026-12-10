.class public interface abstract Lcom/reandroid/dex/base/IntegerPair;
.super Ljava/lang/Object;
.source "IntegerPair.java"


# direct methods
.method public static of(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/base/IntegerPair;
    .locals 1

    .line 25
    new-instance v0, Lcom/reandroid/dex/base/IntegerPair$1;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/base/IntegerPair$1;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    return-object v0
.end method


# virtual methods
.method public abstract getFirst()Lcom/reandroid/arsc/item/IntegerReference;
.end method

.method public abstract getSecond()Lcom/reandroid/arsc/item/IntegerReference;
.end method
