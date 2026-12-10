.class public final synthetic Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/utils/collection/ArrayCollection;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/utils/collection/ArrayCollection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/pool/DexSectionPool$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/utils/collection/ArrayCollection;

    check-cast p1, Ljava/util/List;

    invoke-static {p0, p1}, Lcom/reandroid/dex/pool/DexSectionPool;->lambda$clearDuplicates$1(Lcom/reandroid/utils/collection/ArrayCollection;Ljava/util/List;)V

    return-void
.end method
