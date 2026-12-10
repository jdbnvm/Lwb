.class public interface abstract Lcom/reandroid/dex/reference/DataReference;
.super Ljava/lang/Object;
.source "DataReference.java"

# interfaces
.implements Lcom/reandroid/dex/reference/DexReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/reference/DexReference<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public abstract getOrCreate()Lcom/reandroid/dex/data/DataItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract unlink()V
.end method
