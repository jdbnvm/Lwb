.class public final synthetic Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexLayout;

.field public final synthetic f$1:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexLayout;Ljava/util/function/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/model/DexLayout;

    iput-object p2, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;->f$1:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/model/DexLayout;

    iget-object p0, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda2;->f$1:Ljava/util/function/Predicate;

    check-cast p1, Lcom/reandroid/dex/id/ClassId;

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/model/DexLayout;->lambda$removeClasses$0$com-reandroid-dex-model-DexLayout(Ljava/util/function/Predicate;Lcom/reandroid/dex/id/ClassId;)Z

    move-result p0

    return p0
.end method
