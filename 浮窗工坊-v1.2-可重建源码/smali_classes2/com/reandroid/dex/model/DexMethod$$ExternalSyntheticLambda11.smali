.class public final synthetic Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexMethod;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexMethod;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda11;->f$0:Lcom/reandroid/dex/model/DexMethod;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda11;->f$0:Lcom/reandroid/dex/model/DexMethod;

    check-cast p1, Lcom/reandroid/dex/data/MethodParameterDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->lambda$getParameters$15$com-reandroid-dex-model-DexMethod(Lcom/reandroid/dex/data/MethodParameterDef;)Lcom/reandroid/dex/model/DexMethodParameter;

    move-result-object p0

    return-object p0
.end method
