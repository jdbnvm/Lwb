.class public final synthetic Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/key/MethodKey;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/key/MethodKey;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda5;->f$0:Lcom/reandroid/dex/key/MethodKey;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda5;->f$0:Lcom/reandroid/dex/key/MethodKey;

    check-cast p1, Lcom/reandroid/dex/model/DexClass;

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexClass;->lambda$getImplementations$2(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexClass;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
