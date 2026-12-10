.class public final synthetic Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/utils/collection/SwapListener;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/container/BlockList;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/container/BlockList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/container/BlockList;

    return-void
.end method


# virtual methods
.method public final onSwap(II)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList;->lambda$sort$0$com-reandroid-arsc-container-BlockList(II)V

    return-void
.end method
