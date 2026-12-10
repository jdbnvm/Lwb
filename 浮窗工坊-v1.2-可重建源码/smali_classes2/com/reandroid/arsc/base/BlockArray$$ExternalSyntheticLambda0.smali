.class public final synthetic Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/base/BlockArray;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/base/BlockArray;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/base/BlockArray;

    iput-boolean p2, p0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/base/BlockArray;

    iget-boolean p0, p0, Lcom/reandroid/arsc/base/BlockArray$$ExternalSyntheticLambda0;->f$1:Z

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/base/BlockArray;->lambda$listItems$0$com-reandroid-arsc-base-BlockArray(Z)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
