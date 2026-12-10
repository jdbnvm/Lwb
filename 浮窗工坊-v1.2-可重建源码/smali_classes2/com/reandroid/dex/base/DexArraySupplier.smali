.class public interface abstract Lcom/reandroid/dex/base/DexArraySupplier;
.super Ljava/lang/Object;
.source "DexArraySupplier.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public abstract getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end method
