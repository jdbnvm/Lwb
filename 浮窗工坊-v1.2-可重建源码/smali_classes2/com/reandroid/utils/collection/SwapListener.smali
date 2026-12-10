.class public interface abstract Lcom/reandroid/utils/collection/SwapListener;
.super Ljava/lang/Object;
.source "SwapListener.java"


# direct methods
.method public static redirectTo(Lcom/reandroid/utils/collection/Swappable;)Lcom/reandroid/utils/collection/SwapListener;
    .locals 1

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/reandroid/utils/collection/SwapListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/SwapListener$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/utils/collection/Swappable;)V

    return-object v0
.end method


# virtual methods
.method public abstract onSwap(II)V
.end method
