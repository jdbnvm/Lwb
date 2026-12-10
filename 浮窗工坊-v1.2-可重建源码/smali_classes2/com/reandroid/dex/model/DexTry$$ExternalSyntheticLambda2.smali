.class public final synthetic Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexMethod;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexMethod;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/model/DexMethod;

    iput p2, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/model/DexMethod;

    iget p0, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda2;->f$1:I

    check-cast p1, Lcom/reandroid/dex/ins/TryItem;

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/model/DexTry;->lambda$create$1(Lcom/reandroid/dex/model/DexMethod;ILcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/model/DexTry;

    move-result-object p0

    return-object p0
.end method
