.class Lcom/reandroid/arsc/container/BlockList$1;
.super Ljava/lang/Object;
.source "BlockList.java"

# interfaces
.implements Lcom/reandroid/utils/collection/ArrayCollection$Monitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/container/BlockList;->getMonitor()Lcom/reandroid/utils/collection/ArrayCollection$Monitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/utils/collection/ArrayCollection$Monitor<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/container/BlockList;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/container/BlockList;)V
    .locals 0

    .line 556
    iput-object p1, p0, Lcom/reandroid/arsc/container/BlockList$1;->this$0:Lcom/reandroid/arsc/container/BlockList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdd(ILcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic onAdd(ILjava/lang/Object;)V
    .locals 0

    .line 556
    check-cast p2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList$1;->onAdd(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public onRemoved(ILcom/reandroid/arsc/base/Block;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 562
    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList$1;->this$0:Lcom/reandroid/arsc/container/BlockList;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/container/BlockList;->notifyPreRemove(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public bridge synthetic onRemoved(ILjava/lang/Object;)V
    .locals 0

    .line 556
    check-cast p2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/container/BlockList$1;->onRemoved(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method
