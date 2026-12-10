.class public Lorg/jf/util/base/Suppliers;
.super Ljava/lang/Object;
.source "Suppliers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/util/base/Suppliers$MemoizingSupplier;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static memoize(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TT;>;)",
            "Ljava/util/function/Supplier<",
            "TT;>;"
        }
    .end annotation

    .line 9
    instance-of v0, p0, Lorg/jf/util/base/Suppliers$MemoizingSupplier;

    if-eqz v0, :cond_0

    return-object p0

    .line 12
    :cond_0
    new-instance v0, Lorg/jf/util/base/Suppliers$MemoizingSupplier;

    invoke-direct {v0, p0}, Lorg/jf/util/base/Suppliers$MemoizingSupplier;-><init>(Ljava/util/function/Supplier;)V

    return-object v0
.end method
