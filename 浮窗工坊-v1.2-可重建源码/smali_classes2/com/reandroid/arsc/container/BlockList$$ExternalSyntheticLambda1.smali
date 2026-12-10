.class public final synthetic Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/utils/collection/ArrayCollection$Initializer;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/container/BlockList;

.field public final synthetic f$1:Lcom/reandroid/arsc/base/Creator;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/container/BlockList;Lcom/reandroid/arsc/base/Creator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/container/BlockList;

    iput-object p2, p0, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method


# virtual methods
.method public final createNewItem(I)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/container/BlockList;

    iget-object p0, p0, Lcom/reandroid/arsc/container/BlockList$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/arsc/base/Creator;

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/container/BlockList;->lambda$updateCreator$1$com-reandroid-arsc-container-BlockList(Lcom/reandroid/arsc/base/Creator;I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method
