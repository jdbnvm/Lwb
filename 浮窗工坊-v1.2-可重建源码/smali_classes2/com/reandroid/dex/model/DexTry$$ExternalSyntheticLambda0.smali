.class public final synthetic Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexTry;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexTry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/model/DexTry;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/model/DexTry;

    check-cast p1, Lcom/reandroid/dex/ins/Ins;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexTry;->lambda$getInstructions$0$com-reandroid-dex-model-DexTry(Lcom/reandroid/dex/ins/Ins;)Z

    move-result p0

    return p0
.end method
