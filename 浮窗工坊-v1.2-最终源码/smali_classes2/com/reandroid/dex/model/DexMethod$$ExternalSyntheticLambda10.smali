.class public final synthetic Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/key/MethodKey;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/key/MethodKey;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda10;->f$0:Lcom/reandroid/dex/key/MethodKey;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda10;->f$0:Lcom/reandroid/dex/key/MethodKey;

    check-cast p1, Lcom/reandroid/dex/model/DexMethod;

    invoke-static {p0, p1}, Lcom/reandroid/dex/model/DexMethod;->lambda$getBridgeMethod$2(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/model/DexMethod;)Z

    move-result p0

    return p0
.end method
