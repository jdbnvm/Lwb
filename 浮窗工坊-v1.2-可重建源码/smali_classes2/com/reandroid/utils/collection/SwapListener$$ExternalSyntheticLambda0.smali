.class public final synthetic Lcom/reandroid/utils/collection/SwapListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/utils/collection/SwapListener;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/utils/collection/Swappable;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/utils/collection/Swappable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/utils/collection/SwapListener$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/utils/collection/Swappable;

    return-void
.end method


# virtual methods
.method public final onSwap(II)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/utils/collection/SwapListener$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/utils/collection/Swappable;

    invoke-interface {p0, p1, p2}, Lcom/reandroid/utils/collection/Swappable;->swap(II)Z

    return-void
.end method
